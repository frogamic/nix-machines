{ lib, config, pkgs, ... }:

let
	inherit (pkgs.mylib) myDefault;
in

{
	services.getty = {
		extraArgs = [
			"--nohostname"
			"-n"
		];
		loginOptions = myDefault config.users.users.me.name;
	};

	environment.etc.issue = lib.mkForce {
		# hostname:tty
		text = ''

\e{red}\n\e{darkgray}\l\e{reset}

'';
	};
}
