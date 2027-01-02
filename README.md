# Dotfiles

Packages, services, system files and links for my Arch machines, managed by [mise](https://mise.jdx.dev/bootstrap.html).

## New machine

The repo has to be in `~/git/dotfiles`, else you have to update `[settings.dotfiles.root]` in [mise.toml](./mise.toml).

```sh
./bootstrap.sh   # Everything except AUR packages
./install-aur.sh # AUR packages, with PKGBUILDs to review
```

A new host needs a list in [.miserc.toml](./.miserc.toml) first.

## Layout

- `mise.toml` is for every host, and `mise.<name>.toml` is for a role, such as `docker`, or a single host.
- `.miserc.toml` lists what each host uses. `.miserc.local.toml` says which host this is, it isn't committed and instead written by `bootstrap.sh`.
- The other files and folders mostly mirror `~/.config`. The `[dotfiles]` sections say where each one is linked.

## How to use

```sh
mise bootstrap status      # Show what differs from the config
mise bootstrap [--dry-run] # Apply everything
mise dot apply [--dry-run] # Only link the dotfiles
```
