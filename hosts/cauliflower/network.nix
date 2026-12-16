{lib, pkgs, ... }:
{
	networking = {
		interfaces.enp2s0= {
			ipv4.addresses = [{
				address = "192.168.1.175";
				prefixLength = 24;
			}];
		};
		defaultGateway = {
			address = "192.168.1.1";
			interface = "enp2s0";
		};
	};

	networking.wg-quick.interfaces = {
		wg0 = {
			address = [ "10.2.0.2/32" ];
			dns = [ "10.2.0.1" ];
			listenPort = 3390;
			privateKeyFile = "/home/dillen/wg-proton.key";

			peers = [{
				publicKey = "4H0WxTs+esuKZMAo9Mshe1Z2fCnqDbvL6gsISC4nCHM=";
				allowedIPs = ["0.0.0.0/0" "::/0"];
				endpoint = "89.222.96.216:51820";
				}];
		};
	};

	# systemd.services.natpmp-refresh = {
	# 	description = "Refresh NAT-PMP port mapping";
	# 	serviceConfig.ExecStart = ''
	# 		natpmpc -a 1 0 udp 60 -g 10.2.0.1
	# 		natpmpc -a 1 0 tcp 60 -g 10.2.0.1
	# 		'';
	# };
	#
	# systemd.timers.natpmp-refresh = {
	# 	wantedBy = [ "timers.target" ];
	# 	timerConfig = {
	# 		OnUnitActiveSec = "45s";
	# 		AccuracySec = "1s";
	# 	};
	# };


}
