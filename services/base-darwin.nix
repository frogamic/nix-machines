{ pkgs, lib, config, ... }:
let
	inherit (lib) mkDefault mkAfter;
	upgradeScript = ''
		${config.nix.package.out}/bin/nix-env --profile /nix/var/nix/profiles/system --delete-generations +5
		${config.nix.package.out}/bin/nix-collect-garbage --quiet
		${config.system.build.darwin-rebuild}/bin/darwin-rebuild switch --flake .
	'';
in

{
	imports = [
		../modules/customCa.nix
	];

	environment = {
		systemPath = lib.mkAfter [
			"${config.homebrew.prefix}/bin"
		];
		systemPackages = with pkgs; [
			gitFull
			git-lfs
			yq-go
			jq
			yj
			ripgrep
			fzf
			bat
			tree
			pstree
			pv
			ffmpeg
			ntfs3g
			dos2unix
			coreutils
			rsync
			openssh
			p7zip
			gettext

			gnupg
			pinentry_mac

			obsidian

			(pkgs.writeShellScriptBin "darwin-upgrade" upgradeScript)
		];
	};

	# Required for Obsidian
	nixpkgs.config.allowUnfree = true;

	homebrew = {
		enable = mkDefault true;
		onActivation = {
			cleanup = mkDefault "uninstall";
			upgrade = mkDefault true;
			autoUpdate = mkDefault true;
		};
		global.autoUpdate = mkDefault false;
		casks = [ "bluesnooze" ];
	};

	programs = {
		gnupg.agent.enable = mkDefault true;
		vim.enable = mkDefault true;

		zsh = {
			interactiveShellInit = mkAfter ''
				source ${pkgs.fzf}/share/fzf/completion.zsh
				source ${pkgs.fzf}/share/fzf/key-bindings.zsh
			'';
		};
		bash.interactiveShellInit = mkAfter ''
			source ${pkgs.fzf}/share/fzf/completion.bash
			source ${pkgs.fzf}/share/fzf/key-bindings.bash
		'';
		nix-index-database.comma.enable = true;
	};

	nix = {
		enable = true;
		settings = {
			trusted-users = mkDefault [
				"@admin"
			];
			experimental-features = mkDefault ["nix-command" "flakes"];
		};
		gc = {
			automatic = mkDefault true;
		};
	};

	system = {
		keyboard = {
			enableKeyMapping = mkDefault true;
			remapCapsLockToEscape = mkDefault true;
		};
		defaults.CustomUserPreferences.NSGlobalDomain = {
			# Tighten up the menubar icon spacing
			NSStatusItemSpacing = 1;
			NSStatusItemSelectionPadding = 1;

			# Autoswitch light/dark mode
			AppleInterfaceStyleSwitchesAutomatically = 1;

			# Disable autocorrect
			NSAutomaticCapitalizationEnabled = 0;
			NSAutomaticDashSubstitutionEnabled = 0;
			NSAutomaticInlinePredictionEnabled = 0;
			NSAutomaticPeriodSubstitutionEnabled = 0;
			NSAutomaticQuoteSubstitutionEnabled = 0;
			NSAutomaticSpellingCorrectionEnabled = 0;
			WebAutomaticSpellingCorrectionEnabled = 0;
			# NSSpellCheckerContainerTransitionComplete = 1;
			# NSSpellCheckerDictionaryContainerTransitionComplete = 1;
		};
	};

	security.pam.services.sudo_local.touchIdAuth = mkDefault true;
}
