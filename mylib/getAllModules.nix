lib: { baseDir, namespace }:

let
	inherit (import ../lib) getImportableRecursive;
	inherit (builtins) filter toString;
	inherit (lib)
		attrByPath
		functionArgs
		join
		optional
		optionalAttrs
		pathIsRegularFile
		setAttrByPath
		setFunctionArgs
		splitString
		toFunction
		removePrefix
		removeSuffix;

	# Modules are a special case where we want the default.nix in the root, which getImportable ignores
	baseDefault = optional (pathIsRegularFile (baseDir + "/default.nix")) baseDir;
	mkWrappedModule = path:
		let
			configSegments = filter (x: x != "")
				([namespace] ++
					(splitString "/"
						(removePrefix "${toString baseDir}"
							(removeSuffix ".nix" (toString path))
						)
					)
				);
			baseModule = toFunction (import path);
			wrappedModule = args:
			let
				cfg = attrByPath configSegments {} args.config;
				mod = baseModule (args // { inherit cfg; });
			in
			mod // optionalAttrs (mod ? options) {
				options = setAttrByPath configSegments mod.options;
			};
		in
		{
			_file = path;
			key = toString path;
			imports = [
				(setFunctionArgs wrappedModule (functionArgs baseModule))
			];
		};
in
{
	imports = map mkWrappedModule ((getImportableRecursive baseDir) ++ baseDefault);
}
