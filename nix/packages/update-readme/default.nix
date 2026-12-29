{ lib, ... }:

{
  perSystem =
    { pkgs, ... }:
    let
      pkg = pkgs.callPackage ./_package.nix { };
    in
    {
      apps.update-readme = {
        meta.description = "Update the generated sections of README.md from the Sculpin-rendered README";
        program = lib.getExe pkg;
      };

      packages.update-readme = pkg;
    };
}
