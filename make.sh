upgrade() {
  cp "Base12 Sans-Serif.otf" "$HOME/.local/share/fonts/Base12 Sans-Serif.otf"
  fc-cache
}

open() {
  fontforge ../../base12-sans.svg
}

if [[ "$1" = "upgrade" || "$1" = "open" ]]; then
  "$1"
else
  echo "No subcommand specified"
  exit 1
fi
