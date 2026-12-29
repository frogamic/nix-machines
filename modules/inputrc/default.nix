{ config, lib, pkgs, ... }:
	let
		inherit (lib) mkIf mkOption types;
		inherit (pkgs.mylib) myDefault;
		cfg = config.environment.inputrc;
	in
	{
		options.environment.inputrc.extraConfig = mkOption {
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
