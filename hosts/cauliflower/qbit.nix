{ config, pkgs, ... }:
{

	services.qbittorrent = {
		enable = true;
		user = "spielberg";
	};

}
