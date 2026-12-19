#!/bin/sh
# Sets up non-Nix machine with the most this environment allows.
#
#   ./bootstrap.sh                uses nix if present, else link dotfiles
#   ./bootstrap.sh --install-nix  installs nix (sudo), then bootstraps
#   ./bootstrap.sh --link-only    same as ./link.sh
set -eu

REPO=$(cd "$(dirname "$0")" && pwd)
NIX_FLAGS="--extra-experimental-features nix-command --extra-experimental-features flakes"

install_nix=
link_only=
for arg in "$@"; do
	case $arg in
	--install-nix) install_nix=1 ;;
	--link-only) link_only=1 ;;
	-h | --help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//' && exit 0 ;;
	*) echo "unknown argument: $arg" >&2 && exit 2 ;;
	esac
done

case $(uname -m) in
x86_64 | amd64) arch=x86_64 ;;
arm64 | aarch64) arch=aarch64 ;;
*) arch=$(uname -m) ;;
esac
case $(uname -s) in
Linux) os=linux ;;
Darwin) os=darwin ;;
*) echo "unsupported OS: $(uname -s) - linking dotfiles only" >&2 && link_only=1 ;;
esac
system=$arch-${os:-unknown}

if [ -z "$link_only" ]; then
	if [ -e /etc/NIXOS ]; then
		echo "NixOS: use 'sudo nixos-rebuild switch --flake $REPO#<host>'" >&2
		exit 1
	fi
	if command -v darwin-rebuild >/dev/null 2>&1; then
		echo "nix-darwin: use 'sudo darwin-rebuild switch --flake $REPO#<host>'" >&2
		exit 1
	fi

	if ! command -v nix >/dev/null 2>&1 && [ -n "$install_nix" ]; then
		curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix |
			sh -s -- install
		# shellcheck disable=SC1091
		. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
	fi

	if command -v nix >/dev/null 2>&1; then
		echo "nix found: home-manager switch for $system"
		# shellcheck disable=SC2086
		exec nix $NIX_FLAGS run "$REPO#home-manager" -- switch --impure -b backup --flake "$REPO#$system"
	fi

	echo "nix not found: linking dotfiles only (rerun with --install-nix to install it)"
fi

exec "$REPO/link.sh"
