{
  description = "P2MR EC public key recovery slides";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: {
        default = pkgs.stdenvNoCC.mkDerivation {
          pname = "p2mr-ec-recovery-slides";
          version = "0.1.0";
          src = self;
          nativeBuildInputs = [ pkgs.typst pkgs.dejavu_fonts ];
          TYPST_FONT_PATHS = "${pkgs.dejavu_fonts}/share/fonts/truetype";

          buildPhase = ''
            runHook preBuild
            typst compile slides.typ p2mr-ec-recovery.pdf
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            mkdir -p "$out"
            cp p2mr-ec-recovery.pdf "$out/"
            runHook postInstall
          '';
        };
      });
    };
}
