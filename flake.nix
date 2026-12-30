{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";
		nixpkgs-master.url = "github:NixOS/nixpkgs/master";
		# nixpkgs-frogamic.url = "github:frogamic/nixpkgs/main";
		flake-utils.url = "github:numtide/flake-utils";
		darwin = {
			url = "github:lnl7/nix-darwin/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.2.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		disko = {
			url = "github:nix-community/disko/v1.13.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		impermanence = {
			url = "github:nix-community/impermanence";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				home-manager.follows = "";
			};
		};
		nix-index-database = {
			url = "github:nix-community/nix-index-database";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		jovian = {
			url = "github:Jovian-Experiments/Jovian-NixOS";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				nix-github-actions.follows = "";
			};
		};
		dotfiles = {
			url = "github:frogamic/dotfiles";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-utils.follows = "flake-utils";
			};
		};
	};

	outputs = { self, nixpkgs, ... } @ inputs: let
		machineFolder = ./machines;
	in {
		nixosModules = {
			default = {
				imports = with self.nixosModules; [
					withImports
					withInputs
					noImports
					extraChannels
				];
			};
			withInputs = {
				imports = with inputs; [
					lanzaboote.nixosModules.lanzaboote
					disko.nixosModules.disko
					impermanence.nixosModules.impermanence
					nix-index-database.nixosModules.nix-index
					dotfiles.nixosModules.default
					jovian.nixosModules.default
				];
			};
			withImports = {
				imports = [ (self.lib.getAllModules { baseDir = ./modules; namespace = "mine"; }) ];
			};
			extraChannels = { config, ... }: {
				nixpkgs.overlays = [ (
					final: prev: let
							args = {
								inherit (prev.stdenv.hostPlatform) system;
								inherit (config.nixpkgs) config;
							};
						in with inputs; {
							stable = import nixpkgs-stable args;
							master = import nixpkgs-master args;
							frogamic = import nixpkgs-frogamic args;
						}
				) ];
			};
			noImports = {
				nixpkgs.overlays = [
					self.overlays.default
				];
				nix = {
					nixPath = [ "nixpkgs=${nixpkgs}" ];
					registry = {
						master.flake = inputs.nixpkgs-master;
						stable.flake = inputs.nixpkgs-stable;
						nixpkgs.flake = nixpkgs;
						n.flake = nixpkgs;
					};
				};
				system.configurationRevision = toString (
					self.shortRev or self.dirtyShortRev or self.lastModified or "unknown"
				);
			};
		};

		overlays.default = final: prev: {
			myPkgs = self.packages."${prev.stdenv.hostPlatform.system}";
		};

		lib = import ./mylib nixpkgs.lib;

		nixosConfigurations = nixpkgs.lib.genAttrs
			(self.lib.getMachines machineFolder "linux")
			(name:
				let
					config = (import (machineFolder + "/${name}"));
				in
				nixpkgs.lib.nixosSystem (config // {
					specialArgs.myLib = self.lib;
					modules = config.modules ++ [
						self.nixosModules.default
						{ networking.hostName = self.lib.myDefault name; }
					];
				})
			);

		darwinConfigurations = nixpkgs.lib.genAttrs
			(self.lib.getMachines machineFolder "darwin")
			(name:
				let
					config = (import (machineFolder + "/${name}"));
				in
				inputs.darwin.lib.darwinSystem (config // {
					specialArgs.myLib = self.lib;
					inputs = {
						inherit (inputs) darwin nixpkgs;
					};
					modules = config.modules ++ [
						inputs.nix-index-database.darwinModules.nix-index
						self.nixosModules.noImports
						self.nixosModules.extraChannels
					];
				})
			);

	} // (inputs.flake-utils.lib.eachSystem inputs.flake-utils.lib.defaultSystems (system: {
		packages = import ./pkgs nixpkgs.legacyPackages.${system};
	}));
}
