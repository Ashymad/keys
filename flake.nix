{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (name: f name);
  in {
    packages = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      authorizedKeys = pkgs.fetchurl {
        url = "https://meta.sr.ht/~ashymad.keys";

        downloadToTemp = true;
        postFetch = ''sort < "$downloadedFile" > "$out"'';

        hash = "sha256-oI/L6o7IurnwmCGNfpO+eOr9hE6Ml3jMwsOmgkBW0aM=";
      };
      default = self.packages.${system}.authorizedKeys;
    });
  };
}
