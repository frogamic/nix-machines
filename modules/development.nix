{ config, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption optional optionals;
	cfg = config.mine.development;
in

{
	options.mine.development = {
		enable = mkEnableOption "Standard devtool installation";
	};

	config = mkIf cfg.enable {
		programs.git = {
			package = pkgs.gitFull;
			lfs.enable = true;
		};

		environment.systemPackages = with pkgs; [
			git-crypt

			python3
			perl
			powershell

			nodejs
			nodenv
			yarn

			go
			gopls

			rustc
			rustfmt
			cargo
			clippy

			gcc
			gnumake
		];
	};
}
