{ ... }:

{
	documentation.doc.enable = false;

	nixpkgs.overlays = [
		(final: prev: {
			openttd-nml = prev.openttd-nml.overrideAttrs (_: {
				dontCheckPythonMetadata = true;
			});
		unar = (builtins.getFlake "github:NixOS/nixpkgs/4b62218817f765e2df429936bfb870c226d7184d")
				.legacyPackages.${prev.stdenv.hostPlatform.system}.unar;})
	];

}
