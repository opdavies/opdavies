{ nushell, writeShellApplication }:

writeShellApplication {
  name = "update-readme";

  runtimeInputs = [ nushell ];

  text = ''
    exec nu ${./update-readme.nu} "$@"
  '';
}
