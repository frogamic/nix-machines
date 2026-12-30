path: name: type:
let
	inherit (builtins) pathExists;
	inherit (import ./.lib.nix) hasPrefix hasSuffix;
in
(! (hasPrefix "." name))
&& (
	(type == "directory" && pathExists (path + "/${name}/default.nix"))
	||
	(type == "regular" && (hasSuffix ".nix" name) && name != "default.nix")
)
