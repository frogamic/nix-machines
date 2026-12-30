{ cfg, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
in

{
	options = {
		enable = mkEnableOption "Standard infrastructure devtool installation";
	};

	config = mkIf cfg.enable {
		environment.systemPackages = (with pkgs; [
			morph
			deploy-rs

			tenv
			terraform-ls
			tofu-ls
			terraform-docs

			python3Packages.cfn-lint
			stable.aws-sam-cli
			awscli2
			ssm-session-manager-plugin
		]);

		mine.impermanence.persistence.user.directories = [
			".aws"
			".tenv"
		];
	};
}
