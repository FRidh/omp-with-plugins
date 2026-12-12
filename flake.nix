{
  description = "Compose omp with project marketplace plugin installation";

  outputs = _: {
    lib.wrapOmp = pkgs: omp: import ./default.nix { inherit pkgs omp; };
  };
}
