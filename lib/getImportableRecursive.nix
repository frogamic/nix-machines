rootDir:

let
	inherit (builtins) attrNames foldl' readDir;
	inherit (import ./.lib.nix) filterAttrs hasSuffix;

	isImportable = import ./isImportable.nix;

	optionals = check: content: if check then content else [];
	readDirList = dir:
		let
			dirEntries = readDir dir;
		in
		map (name: { inherit name; type = dirEntries."${name}"; }) (attrNames dirEntries);

	getImportableRecursive = dir: foldl'
		(acc: { name, type }:
			acc ++ (optionals (isImportable dir name type) [ (dir + "/${name}") ])
			++ (optionals (type == "directory") (getImportableRecursive (dir + "/${name}")))
		)
		[]
		(readDirList dir);
in

getImportableRecursive rootDir
