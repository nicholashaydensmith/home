# home

Dotfiles and user packages for prism and the M1, with
[Home Manager](https://github.com/nix-community/home-manager) as a standalone flake. The
machines' own configs (NixOS for prism) live elsewhere; this is only what's in `~`.

- `home.nix`: everything shared: packages, shells, git, tmux, Neovim, scripts.
- `flake.nix`: one configuration per machine, named `user@hostname`.
- `files/`: config files used as they are. tmux's config, Neovim's `init.vim` and `bin/` are
  linked to this checkout, so edits apply at once; the rest needs a switch.

The checkout must be at `~/src/home` (the live links point there).

## Apply

First time on a machine (no install needed; `-b backup` moves files already in the way, like an
old `~/.bashrc`, to `*.backup`):

```sh
nix run home-manager/release-26.05 -- switch -b backup --flake ~/src/home
```

After that:

```sh
home-manager switch --flake ~/src/home
```

Use `build` instead of `switch` to check a change first.

## Update packages

```sh
nix flake update && home-manager switch --flake ~/src/home
```

## Notes

- The login shell is the machine's choice, not Home Manager's: prism uses bash (NixOS's
  default; set `users.users.nicholassmith.shell` in prism's config to change it), macOS zsh.
- On the Mac the configuration is named for its hostname: if `scutil --get LocalHostName` isn't
  `m1`, rename it in `flake.nix` or pass `--flake ~/src/home#nicholassmith@m1`.
