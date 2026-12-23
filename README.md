# nix-caching-testing

Compares ways to cache a Nix dev shell in GitHub Actions on Blacksmith runners:

- `magic`: `DeterminateSystems/magic-nix-cache-action`
- `single`: `nix-community/cache-nix-action`, one entry per OS and lockfile, saved from `main` only
- `public`: no cache, everything comes from cache.nixos.org
Results are in the workflow logs.
