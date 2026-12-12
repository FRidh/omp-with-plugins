# omp-with-plugins

Wrap `omp` to install the marketplace plugins selected by the current Git worktree's `.claude/settings.json`. Claude Code is not required.

## Install with Nix

Add `github:FRidh/omp-with-plugins` to your flake inputs. Pass the wrapper a normal `omp` derivation from whichever source you use:

```nix
inputs.omp-with-plugins.url = "github:FRidh/omp-with-plugins";

# In your package or system configuration, with `pkgs` and `omp` in scope:
inputs.omp-with-plugins.lib.wrapOmp pkgs omp
```

Without flakes, `import ./default.nix { inherit pkgs omp; }` returns the same package. Install it **instead of** the base package. It provides one executable, `bin/omp`, and uses the supplied `omp` for both setup and launch. In Orca, point the OMP command at that executable once, or put it first on Orca's `PATH`. No worktree setup hook is needed.

Your Nix configuration pins the wrapper and base OMP. Catalogs and plugins are installed at runtime, not by Nix.

## Run without Nix

With Python 3.9+, Git, and OMP installed on a Unix system, run `./omp-with-plugins` in place of `omp`. It uses `omp` from `PATH` by default. To expose the script as `omp`, point it explicitly at the original executable, e.g. `OMP_BASE=/absolute/path/to/base/omp`.

## Project settings

```json
{
  "enabledPlugins": {
    "my-plugin@my-catalog": true
  },
  "extraKnownMarketplaces": {
    "my-catalog": {
      "source": { "source": "github", "repo": "owner/catalog" }
    }
  }
}
```

Use a GitHub `repo`, a `git`/`url` source with `url` understood by OMP, or a `directory` source with `path` (relative paths are resolved from the worktree root). A catalog already registered in OMP need not be declared. If it is declared, its source must match the registration exactly. The catalog's own name must match the key in `extraKnownMarketplaces`. Refs and alternate catalog paths are not supported.


No settings or no enabled plugins means normal OMP. The wrapper installs only missing project-scope entries. It does not update or replace catalogs, upgrade plugins, re-enable disabled plugins, or remove entries when a selection changes. Concurrent wrapper launches serialize setup; avoid running native registry-changing commands at the same time. Setup logs to stderr and an error stops launch. Run `omp plugin …` to manage registrations and installations without startup setup.
