nixlib:

let
	inherit (builtins) baseNameOf listToAttrs;
	inherit (nixlib) removeSuffix;
	inherit (purelib) importableToAttrs;

	purelib = import ../lib;
	mylib = importableToAttrs ./. (file: import file nixlib);
in

purelib // mylib
