path:

let
	inherit (builtins) attrNames readDir;
	inherit (import ./.lib.nix) filterAttrs;

	isImportable = import ./isImportable.nix;
in

map
	(folder: path + "/${folder}")
	(attrNames (filterAttrs (isImportable path) (readDir path)))
