# artcraft-launcher

Keeps the AUR package [`artcraft-launcher-bin`](https://aur.archlinux.org/packages/artcraft-launcher-bin)
current through the shared [aur-ci](https://github.com/0cool-f/aur-ci) workflow. The package itself
lives only on the AUR and repackages the prebuilt
[ArtCraft Launcher](https://github.com/storytold/craft-launcher) tarballs for `x86_64` and `aarch64`.

- `ci/latest.sh` prints the latest stable upstream release once its Linux tarballs and
  `SHA256SUMS.txt` are published.
- `ci/update.sh` takes the checksums from `SHA256SUMS.txt` and compares `depends` and `optdepends`
  with upstream's own Arch package; when they differ, the update stops with an issue for review.
- The build runs with `strict: true`: the depends are installed, and namcap errors or missing
  libraries fail it.

The `update` workflow runs on `workflow_dispatch` from
[aur-scheduler](https://github.com/0cool-f/aur-scheduler); a push to `main` runs it as a dry run.

Released under the AGPL-3.0-or-later license.
