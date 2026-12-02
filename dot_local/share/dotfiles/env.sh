# Environment for every shell, sourced from the top of ~/.bashrc by the
# chezmoi-managed block, ahead of the "not interactive, return" guard, so
# `ssh host cmd` gets it too. Keep this to exports: no output, nothing that
# needs a terminal.

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

# exe.dev's SSH does not open a logind session, so nothing sets this, and
# without it `systemctl --user` cannot find the user manager's bus.
if [ -z "${XDG_RUNTIME_DIR:-}" ] && [ -d "/run/user/$(id -u)" ]; then
  export XDG_RUNTIME_DIR="/run/user/$(id -u)"
fi
