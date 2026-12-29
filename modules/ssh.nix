{ myLib, ... }:
let
	inherit (myLib) myDefault;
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
