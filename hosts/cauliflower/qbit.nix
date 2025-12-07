{ config, pkgs, ... }:

					# ${pkgs.nixos-firewall-tool}/bin/nixos-firewall-tool open tcp $NEW_PORT 
let
	portScript = pkgs.writeShellScriptBin "portScript" ''
	OLD_PORT=0
	while true 
		do 
				NEW_PORT=$(${pkgs.libnatpmp}/bin/natpmpc -a 1 0 tcp 60 -g 10.2.0.1 | grep -oP "public port\s+\K\w+")
				if [[ "$NEW_PORT" != "$OLD_PORT" ]]; then
					OLD_PORT=$NEW_PORT
					${pkgs.iptables}/bin/iptables -A INPUT -p tcp --dport $NEW_PORT -j ACCEPT
					systemctl stop qbittorrent.service
					echo $NEW_PORT
					sed -i "s|^Session\\\\Port=.*|Session\\\\Port=$NEW_PORT|" /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
					systemctl start qbittorrent.service
				fi
			sleep 45
		done
	'';
in {
	environment.systemPackages = [ portScript ];
	systemd.services.portScript = {
		description = "Open a random TCP port and then the firewall for the port";
		after = [ "network.target" ];
		wantedBy = [ "multi-user.target" ];

		serviceConfig = {
			Type = "simple";
			ExecStart = "${portScript}/bin/portScript";
			User = "root";   # optional, default is root
			Restart = "on-failure";
		};
  };

	services.qbittorrent = {
		enable = true;
		user = "spielberg";
		openFirewall = true;
	};
}
