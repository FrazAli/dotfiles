# WezTerm

Each platform has a standalone configuration. The Linux configuration uses
Catppuccin Mocha, a hidden tab bar, Ctrl-click to open links, and F11 to toggle
fullscreen. It uses the account's default shell.

## Linux remote desktop

With an approved WezTerm build already installed on the Linux desktop, preview
the configuration from this directory:

```sh
wezterm --config-file "$PWD/wezterm.linux.lua" start --always-new-process
```

To use it by default, copy it to `~/.wezterm.lua` after backing up any existing
configuration:

```sh
cp wezterm.linux.lua "$HOME/.wezterm.lua"
```

The config targets an X11 VNC/Citrix session. It uses software rendering, a
30 FPS redraw limit, minimal animation, and an opaque background. Software
rendering can increase CPU use; if the session provides working GPU acceleration,
compare with `front_end = "OpenGL"` before changing the default.

The config uses WezTerm's bundled JetBrains Mono and Nerd Font Symbols. To match
the macOS font, install an approved Hack Nerd Font Mono and change `font` to
`wezterm.font("Hack Nerd Font Mono")`. To check font selection and configuration
loading:

```sh
wezterm --config-file "$PWD/wezterm.linux.lua" ls-fonts
```

Install optional approved font files on the Linux desktop where WezTerm runs,
rather than only inside the development container. Container shells and editors
can be launched from this terminal with the team's existing Podman workflow.

This configuration does not resolve executable or glibc compatibility: the
WezTerm build itself must support the host. The legacy `wez-install.sh` downloads
an old Ubuntu `.deb` and uses `apt`; do not use it on RHEL. Apply the configuration
with the copy command above instead.
