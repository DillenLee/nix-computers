{ config, pkgs, ... }:
let
	start_ftb = pkgs.writeShellScriptBin "start_ftb" ''
	/home/dillen/ftb_server/run.sh
	'';
in {
	environment.systemPackages = [ start_ftb ];
	systemd.services.portScript = {
		description = "Open a random TCP port and then the firewall for the port";
		after = [ "network.target" ];
		wantedBy = [ "multi-user.target" ];

		serviceConfig = {
			Type = "simple";
			ExecStart = "${portScript}/bin/ftb_server";
			User = "root";   # optional, default is root
			Restart = "on-failure";
		};
  };
}
