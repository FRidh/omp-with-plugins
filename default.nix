{ pkgs, omp }:

pkgs.writeTextFile {
  name = "omp-with-plugins";
  destination = "/bin/omp";
  executable = true;
  text = builtins.replaceStrings
    [ "#!/usr/bin/env python3" "PACKAGED_OMP = None" ''GIT = "git"'' ]
    [
      "#!${pkgs.lib.getExe pkgs.python3}"
      ''PACKAGED_OMP = "${omp}/bin/omp"''
      ''GIT = "${pkgs.lib.getExe pkgs.git}"''
    ]
    (builtins.readFile ./omp-with-plugins);
  meta.mainProgram = "omp";
}
