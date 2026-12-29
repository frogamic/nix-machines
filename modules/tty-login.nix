{ config, lib, myLib, pkgs, ... }:

let
	inherit (myLib) mkDisableOption myDefault;
	inherit (lib) mkIf mkOption optionals types;
	cfg = config.mine.tty-login;
in

{
	options.mine.tty-login = {
		enable = mkDisableOption "customised tty login";
		autouser = {
			enable = mkDisableOption "automatically initiate login";
			user = mkOption {
				default = config.users.users.me.name;
				example = "mikew";
				description = "Username to autoinitiate login as";
				type = types.str;
			};
		};
	};

	config = mkIf cfg.enable {
		services.getty = {
			extraArgs = [
				"--nohostname"
				"-N"
			] ++ optionals cfg.autouser.enable [
				"-n"
			];
			loginOptions = mkIf cfg.autouser.enable "-- ${cfg.autouser.user}";
			greetingLine = myDefault "\\e{red}\\n\\e{darkgray}\\l";
		};
		environment.etc.issue = myDefault {
			source = pkgs.writeText "issue" ''

${config.services.getty.greetingLine}\e{reset}
			'';
		};
	};
}
