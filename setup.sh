set -euo pipefail

cd "$(dirname "$0")"

for dir in */; do
  stow --dotfiles --restow --verbose --target "$HOME" "${dir%/}"
done
