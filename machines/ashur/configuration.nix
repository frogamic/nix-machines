{ config, lib, pkgs, ... }:

{
	imports = [ ../../services/base-darwin.nix ];

	mine.forceCustomCa = true;

	security.pki.certificateFiles = [
		./cloudflare-gateway-ca.pem
	];

	environment.systemPackages = with pkgs; [
		kubectl
		kubectx
		stern
		kind
		kubernetes-helm
		# kubescape
		kustomize

		python3Packages.cfn-lint
		stable.aws-sam-cli
		awscli2
		ssm-session-manager-plugin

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

		morph
		deploy-rs

		terraform
		tenv
		terraform-ls
		tofu-ls
		terraform-docs
	];

	homebrew.casks = [
		"visual-studio-code"
		"kiro-cli"
		"kiro"
	];

	nix.settings.max-jobs = 12;

	system = {
		primaryUser = "dominic";
		stateVersion = 4;
	};
}
