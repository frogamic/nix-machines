{ config, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
	cfg = config.mine.development.infra;
in

{
	options.mine.development.infra = {
		enable = mkEnableOption "Standard infrastructure devtool installation";
	};

	config = mkIf cfg.enable {
		environment.systemPackages = (with pkgs; [
			morph
			deploy-rs

			terraform
			tenv
			terraform-ls
			tofu-ls
			terraform-docs

			python3Packages.cfn-lint
			stable.aws-sam-cli
			awscli2
			ssm-session-manager-plugin
		]);

		impermanence.persistence.user.directories = [
			".aws"
			".tenv"
		];
	};
}
