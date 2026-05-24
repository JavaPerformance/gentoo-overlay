# JavaPerformance Gentoo overlay

Ebuilds for tools published under [github.com/JavaPerformance](https://github.com/JavaPerformance/).
Currently:

| Package                    | Upstream                                              | Description                                              |
|----------------------------|-------------------------------------------------------|----------------------------------------------------------|
| `app-text/md2any`          | [md2any](https://github.com/JavaPerformance/md2any)   | Markdown → 5 document formats. Source build (cargo).     |
| `app-text/md2any-bin`      | [md2any release](https://github.com/JavaPerformance/md2any/releases) | Same tool, prebuilt binary. No Rust toolchain needed.   |

## Enable the overlay

```bash
# Modern (eselect-repo) — recommended:
sudo eselect repo add javaperformance git https://github.com/JavaPerformance/gentoo-overlay.git
sudo emerge --sync javaperformance
```

```bash
# Or with layman:
sudo layman -o https://raw.githubusercontent.com/JavaPerformance/gentoo-overlay/main/repositories.xml -f -a javaperformance
```

## Install

```bash
# Source build (compiles ~73 crates, ~30-60 s on a modern laptop):
sudo emerge --autounmask --autounmask-write app-text/md2any
sudo dispatch-conf
sudo emerge app-text/md2any

# Or prebuilt binary (instant, no Rust):
sudo emerge --autounmask --autounmask-write app-text/md2any-bin
sudo dispatch-conf
sudo emerge app-text/md2any-bin
```

Then:

```bash
md2any --help
md2any doctor       # probe optional CLIs + bundled fonts
md2any --help-pdf   # build the embedded user manual as PDF
```

## Status & roadmap

This overlay is the first step. The longer-term plan is to submit
`md2any` to the [GURU community repository](https://wiki.gentoo.org/wiki/Project:GURU)
so it ships with Gentoo by default.

## Issues

Per-package bugs go to the upstream repos. Overlay packaging issues
(ebuild syntax, dependency resolution, USE flags) go to this repo's
[issue tracker](https://github.com/JavaPerformance/gentoo-overlay/issues).

## License

Each ebuild's LICENSE field declares the relevant upstream + dependency
licences. The ebuilds themselves are GPL-2 per Gentoo convention.
