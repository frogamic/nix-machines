{ cfg, config, lib, myLib, pkgs, ... }:
let
	inherit (lib) mkIf mkOption types;
	inherit (myLib) myDefault mkDisableOption;
in
{
	options = {
		configDir = mkOption {
			type = types.path;
			default = ../config;
			description = "Base path used with mkConfig";
		};
		baseline = mkDisableOption "baseline system configuration";
	};

	imports = [
		../users/me.nix
	];

	config = mkIf cfg.baseline {
		networking = {
			useDHCP = myDefault true;
			useNetworkd = myDefault true;
		};

		boot = {
			supportedFilesystems = [ "ntfs" ];
			kernelPackages = myDefault pkgs.linuxPackages_latest;
		};

		programs = {
			git.enable = myDefault true;
			vim = {
				enable = myDefault true;
				defaultEditor = myDefault true;
			};
			gnupg.agent.enable = myDefault true;
			fzf = {
				fuzzyCompletion = myDefault true;
				keybindings = myDefault true;
			};
			nix-index-database.comma.enable = myDefault true;
		};

		boot.binfmt.emulatedSystems = myDefault [
			"aarch64-linux"
		];

		environment.systemPackages = with pkgs; [
			openssl
			curl
			zip
			unzip
			unar
			p7zip
			stow
			lsof
			bind
			parted
			ripgrep
			file
			python3Packages.yq
			jq
			yj
			bat
			tree
			killall
			pstree
			pv
			pciutils
			usbutils
			ffmpeg
			nix-index
			exfat
			usbtree
			tcpdump
			nfs-utils
			sysstat
			nvme-cli
		];

		mine = {
			programs = {
				desktop.enable = myDefault true;
				graphics.enable = myDefault true;
			};
			wm.sway.enable = myDefault true;
			android.enable = myDefault true;
			containers.enable = myDefault true;
			development = {
				enable = myDefault true;
				infra.enable = myDefault true;
				hardware.enable = myDefault true;
			};
			hardware.udev-hidraw-rules = [
				{ vendor = "2dc8"; } # 8bitdo
				{ vendor = "3837"; } # mchose
				{ vendor = "3434"; } # keychron
			];
			fonts.enable = myDefault true;
			inputrc.extraConfig = myDefault ''
				set editing-mode vi
			'';
		};

		services = {
			fwupd.enable = myDefault true;
			btrfs.autoScrub.enable = myDefault (
				lib.lists.any
					(x: x.fsType == "btrfs")
					(lib.attrsets.attrValues config.fileSystems)
			);
		};

		nix.settings = {
			auto-optimise-store = myDefault true;
			extra-substituters = [ "https://nix-community.cachix.org" ];
			extra-trusted-public-keys = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
		};

		system.stateVersion = myDefault "26.05"; # Did you read the comment?

		users.users.root.openssh.authorizedKeys.keys = [
			"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL8rVaDV6tjSjVTrigsVnanK7rPf4FHl4qMpHSeO2j9b dominic@enlil"
			"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE5rpMMLWs8oQXYtg9wXuvsb70O0vtPX+KEK1KiJAZVO dominic@ninhursag"
		];

		mine.impermanence.persistence = {
			files = [
				"/etc/machine-id"
			];
			directories = [
				"/var/lib/nixos"
				"/var/lib/systemd"
				"/var/lib/btrfs"
				"/var/lib/fwupd"
				"/var/cache/fwupd"
			];
			user = {
				files = [
					".config/nix/nix.conf"
				];
				directories = [
					"Desktop"
					"Documents"
					"Downloads"
					"Music"
					"Pictures"
					"Videos"
					"repos"
					".ssh"
					".gnupg"
					# ".wine"
					".config/dconf"
					".config/gtk-2.0"
					".config/gtk-3.0"
					# ".config/gh"
					".config/xfce4"
					# ".cache/wine"
					# ".cache/winetricks"
					".cache/nix"
				];
			};
		};
	};
}
