{ myLib, ... }:
let
	inherit (myLib) myDefault;
in
{
	nix.settings = {
		experimental-features = myDefault ["nix-command" "flakes"];
		keep-outputs = myDefault true;
		show-trace = myDefault true;
	};
}
