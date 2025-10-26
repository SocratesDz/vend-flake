{
  description = "A simple flake to build fosskers/vend";
  
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
      {
        packages = rec {
          vend = pkgs.callPackage ./vend.nix { };
          default = vend;
        };
      }
  );
}
