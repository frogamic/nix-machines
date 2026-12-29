{ pkgs, ... }:
let
	inherit (pkgs.mylib) myDefault;
in
{
	services.openssh = {
		enable = myDefault true;
		startWhenNeeded = myDefault true;
		settings = {
			PasswordAuthentication = myDefault false;
			KbdInteractiveAuthentication = myDefault false;
		};
	};
}
