{ cfg, lib, myLib, ... }:
	let
		inherit (lib) mkIf mkOption types;
		inherit (myLib) myDefault;
	in
	{
		options.extraConfig = mkOption {
			default = "";
			description = ''
				Extra config to be appended to the /etc/inputrc file
			'';
			type = types.lines;
		};

		config = mkIf (cfg.extraConfig != "") {
			environment.etc.inputrc.text = myDefault ((builtins.readFile ./inputrc) + cfg.extraConfig);
		};
	}
