self: super: with super; {
	testlib = runCommandLocal "testlib" {
		version = "0.9.52";
		headerFile = fetchurl {
			url = "https://github.com/MikeMirzayanov/testlib/raw/e92ed23af9cae7a480733dbeaa12556aac4de633/testlib.h";
			sha256 = "sha256-4A7LDCHAYHMtzSL94u2SvrnNxcIEuIdTSw68W5I6bF0=";
		};
	} ''
		set -e
		mkdir -p $out/include
		cp -v $headerFile $out/include/testlib.h
	'';
}
