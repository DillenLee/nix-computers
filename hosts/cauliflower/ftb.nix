{ config, pkgs, ... }:
let
	ftb_dir = "/home/dillen/ftb_server/";

	start_ftb = pkgs.writeShellScriptBin "start_ftb" ''
	cd "${ftb_dir}" && exec ${pkgs.steam-run}/bin/steam-run ./run.sh
	'';
in {
	environment.systemPackages = [ start_ftb ];
	systemd.services.start_ftb= {
		description = "Start the Feed the Beast server";
		wantedBy = ["multi-user.target"];
		startLimitIntervalSec = 300;

		serviceConfig = {
			Type = "simple";
			ExecStart = "${start_ftb}/bin/start_ftb";
			User = "dillen";   # optional, default is root
			Restart = "on-failure";
		};
  };
}
