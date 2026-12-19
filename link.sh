#!/bin/sh
# Links dotfiles into $HOME on non-Nix hosts (no sudo, POSIX sh, idempotent).
#
#   ./link.sh                    link every package for this OS
#   ./link.sh tmux vim nvim      link only these
#   ./link.sh --copy ...         copy instead of symlink
#   ./link.sh --dry-run ...      print what would happen
#   ./link.sh --list             list packages
#
# Each directory in dotfiles/ is a package laid out like $HOME.
# A package <name>-<os> is only linked on that OS unless named explicitly.
set -eu

DOTFILES=$(cd "$(dirname "$0")/dotfiles" && pwd)

case $(uname -s) in
Darwin) os=darwin ;;
Linux) os=linux ;;
*) os=other ;;
esac

mode="link"
dry=
while [ $# -gt 0 ]; do
	case $1 in
	--copy) mode="copy" ;;
	--dry-run | -n) dry=1 ;;
	--list) ls "$DOTFILES" && exit 0 ;;
	-h | --help) sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//' && exit 0 ;;
	--) shift && break ;;
	-*) echo "unknown flag: $1" >&2 && exit 2 ;;
	*) break ;;
	esac
	shift
done

run() {
	if [ -n "$dry" ]; then echo "  $*"; else "$@"; fi
}

install_one() {
	src=$1
	dest=$2

	if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
		echo "ok      $dest"
		return
	fi
	if [ ! -L "$dest" ] && [ "$dest" -ef "$src" ]; then
		echo "skip    $dest: is the repo file itself" >&2
		return
	fi

	echo "$mode    $dest"
	run mkdir -p "$(dirname "$dest")"
	if [ -e "$dest" ] || [ -L "$dest" ]; then
		run rm -rf "$dest.bak"
		run mv "$dest" "$dest.bak"
	fi
	if [ "$mode" = copy ]; then
		run cp "$src" "$dest"
	else
		run ln -s "$src" "$dest"
	fi
}

install_pkg() {
	pkg=$1
	# Files and symlinks
	(cd "$DOTFILES/$pkg" && find . \( -type f -o -type l \) | sed 's|^\./||') |
		while IFS= read -r rel; do
			install_one "$DOTFILES/$pkg/$rel" "$HOME/$rel"
		done
}

if [ $# -eq 0 ]; then
	for dir in "$DOTFILES"/*/; do
		pkg=$(basename "$dir")
		case $pkg in
		*-darwin) [ "$os" = darwin ] || continue ;;
		*-linux) [ "$os" = linux ] || continue ;;
		esac
		set -- "$@" "$pkg"
	done
fi

for pkg in "$@"; do
	[ -d "$DOTFILES/$pkg" ] || {
		echo "unknown package: $pkg (see --list)" >&2
		exit 2
	}
done

for pkg in "$@"; do
	install_pkg "$pkg"
done
