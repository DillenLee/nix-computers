{ lib, config, pkgs, nixvim, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should manage.
  home.username = "dillen";
	home.homeDirectory = "/home/dillen";

  # This value determines the Home Manager release that your configuration is compatible with. This helps avoid 
  # breakage when a new Home Manager release introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do want to update the value, then make 
  # sure to first check the Home Manager release notes.
  home.stateVersion = "24.05"; # Please read the comment before changing.

  imports = [ ../../nixvim ./sway ../../zed ];

  nixpkgs.config.allowUnfreePredicate = (_: true); home.packages = [
		pkgs.cachix
    pkgs.obsidian
    pkgs.zotero
    pkgs.fastfetch
	  pkgs.inkscape
	  pkgs.nerd-fonts.hack
	  pkgs.nerd-fonts.iosevka
	  pkgs.libertine
	  pkgs.wl-clipboard
	  pkgs.thunar
	  pkgs.thunar-volman
	  pkgs.xarchiver
		pkgs.papirus-icon-theme
		pkgs.gnome-tweaks
		pkgs.acpi
		pkgs.texliveFull
		pkgs.inkscape
		pkgs.eog
		pkgs.libreoffice
		pkgs.brillo
		pkgs.krita
		pkgs.wxmaxima
  ];
	
  # This dirty hack is required for zotero to compile, it uses an out of date version of firefox so we need to override it.
  # Hopefully they will fix this soon
	nixpkgs.config.permittedInsecurePackages = [
		"firefox-esr-140-bin-unwrapped-140.17.0esr"
	];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage plain files is through 'home.file'.
  home.file = {
  };


  programs = {
		firefox = {
			enable = true;
			configPath = "${config.xdg.configHome}/mozilla/firefox";
			package = pkgs.firefox;
			};

		btop.enable = true;
		zoxide = {
			enable = true;
			enableFishIntegration = true;
		};
		ripgrep.enable = true;
		zathura.enable = true;
		ranger = {
			enable = true;
			settings = {
				preview_images = true;
				preview_images_method = "kitty";
			};
		};
		
		wofi.enable = true;
		swayimg.enable = true;
		direnv = {
				enable = true;
				nix-direnv.enable = true;
			};
		vscode = {
			enable = true;
			profiles.default.extensions = with pkgs.vscode-extensions; [
					platformio.platformio-vscode-ide
					ms-vscode-remote.remote-ssh
					ms-vscode.cpptools-extension-pack
					vscodevim.vim
				];
		};
		kitty = {
			enable = true;
			font.name = "Hack Nerd Font";
			font.size = 15;
			themeFile = "Doom_One";
			shellIntegration.enableFishIntegration = true;
		};

		claude-code = {
			enable = true;
			};

		gnome-terminal = {
			enable = true;
			themeVariant = "dark";
			profile."32e8afb7-ea20-4a8c-ae3e-1c20165c8601" = {
				font = "Hack Nerd Font Mono 15";
				visibleName = "dillen";
				default = true;
				};
			};

		git = {
			enable = true;
			lfs.enable = true;
			signing.format = "openpgp";
			settings = 
				{
					user = {
						email = "dillen.lee20@imperial.ac.uk";
						name = "Dillen Lee";
					};
				};
		};
		fuzzel = {
			enable = true;
			settings = {
				main = {
					prompt="λ: ";
					icon-theme = "Papirus-Dark";
					lines = 5;
					width = 40;
					tabs = 4;
					layer = "overlay";
				};
				colors = {
					background = "212121ff";
					text = "ffffffff";
					match = "ff5722ff";
					selection = "37474fff";
					selection-text = "ffffffff";
					selection-match = "ff5722ff";
					border = "263238ff";
				};
				border = {
					width=0;
					radius=10;
				};
			};
		};
		poetry.enable = true;
		starship.enable = true;
  };

	wayland.windowManager.sway = {
		enable = true;
	};

	services = {
		dunst = {
			enable = true;
			settings = {
				global = {
					font = "Hack Nerd Font 12";
				};
			};
		};
		nextcloud-client = {
			enable = false;
			startInBackground = true;
		};
	};

  home.sessionVariables = { 
		QT_QPA_PLATFORM = "wayland";
  };


	gtk = {
		gtk4 = {
			enable = true;
			theme = "Arc-Dark";
			cursorTheme = {
				name = "Arc-Dark";  	
			};
		};
		gtk3 = {
			enable = true;
			theme = "Arc-Dark";
		};
		gtk2 = {
			enable = true;
			theme = "Arc-Dark";
		};
		theme.package = pkgs.arc-theme;

	};
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
