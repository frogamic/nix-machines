{ config, pkgs, lib, ... } : {
	imports = [
		./disko.nix

		../../services/hardware/efi.nix
		../../services/hardware/ssd.nix
		../../services/hardware/bluetooth.nix
		../../services/hardware/sound.nix
		../../services/hardware/secureboot.nix
	];

	mine = {
		hardware = {
			amdgpu = {
				enable = true;
				enableOverdrive  = false;
			};
			amdcpu = {
				enable = true;
				voltageOffset = -30;
			};
		};
		autoUpgrade.enable = true;
		gaming.enable = true;
	};

	system.autoUpgrade.operation = "boot";

	boot = {
		extraModulePackages = [
			config.boot.kernelPackages.nct6687d
		];
	};

	mine.programs.lm_sensors = {
		enable = true;
		package = pkgs.myPkgs.lm_sensors;
		kernelModules = [
			"jc42"
			"nct6687"
		];
		config = builtins.readFile ./sensors3.conf;
	};

	boot = {
		initrd.availableKernelModules = [
			"nvme"
			"ehci_pci"
			"xhci_pci"
			"usb_storage"
			"usbhid"
		];

		loader = {
			timeout = 2;
			systemd-boot = {
				enable = true;
				configurationLimit = 10;
			};
		};
	};

	mine.impermanence = {
		enable = false;
		rootFileSystem = {
			btrfsSubvolume = "impermanent_root";
			device = "/dev/lvm_pool/nixos";
		};
		persistentFilesystem = {
			btrfsSubvolume = "persist";
			mountPoint = "/mnt/persist";
		};
		users = [ "me" ];
		persistence.directories = [
			"/var/lib/passwords/"
		];
	};

	users = {
		mutableUsers = false;
		users.me.hashedPasswordFile = "/var/lib/passwords/me";
	};
}
