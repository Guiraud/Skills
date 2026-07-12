#!/bin/sh

set -eu

REPOSITORY=${SKILLS_MANAGER_REPOSITORY:-Guiraud/Skills}
SCRIPT_URL=${SKILLS_MANAGER_SCRIPT_URL:-https://raw.githubusercontent.com/$REPOSITORY/main/bin/skills-manager}
DEST_DIR=${SKILLS_MANAGER_BIN_DIR:-$HOME/.local/bin}
DEST_FILE=$DEST_DIR/skills-manager
TMP_FILE=

cleanup() {
  [ -z "$TMP_FILE" ] || rm -f "$TMP_FILE"
}

trap cleanup EXIT HUP INT TERM

command -v curl >/dev/null 2>&1 || {
  printf 'install.sh: curl est requis\n' >&2
  exit 1
}

mkdir -p "$DEST_DIR"
TMP_FILE=$(mktemp "$DEST_DIR/.skills-manager.XXXXXX")

printf 'Téléchargement de skills-manager…\n'
curl -fsSL "$SCRIPT_URL" -o "$TMP_FILE"
chmod 755 "$TMP_FILE"
mv "$TMP_FILE" "$DEST_FILE"
TMP_FILE=

printf 'skills-manager installé dans %s\n' "$DEST_FILE"

case :${PATH:-}: in
  *:"$DEST_DIR":*) ;;
  *)
    cat >&2 <<EOF
Avertissement : $DEST_DIR n’est pas dans votre PATH.
Ajoutez cette ligne à ~/.profile, ~/.zprofile ou au fichier de configuration de votre shell :
  export PATH="\$HOME/.local/bin:\$PATH"
Puis ouvrez un nouveau terminal.
EOF
    ;;
esac

printf "Essayez : skills-manager --help\n"
