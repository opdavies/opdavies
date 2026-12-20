{ lib, ... }:

{
  perSystem =
    { pkgs, ... }:
    let
      pkg = pkgs.buildGoModule {
        meta = {
          description = "Update the generated sections of README.md from oliverdavies.uk";
          mainProgram = "update-readme";
        };

        pname = "update-readme";
        src = ./.;
        vendorHash = null;
        version = "1.0.0";
      };
    in
    {
      apps.update-readme = {
        meta.description = "Update the generated sections of README.md from oliverdavies.uk";
        program = lib.getExe pkg;
      };

      packages.update-readme = pkg;
    };
}
