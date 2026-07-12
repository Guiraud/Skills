#!/bin/sh

# shellcheck disable=SC1112

set -u

ROOT=$(CDPATH='' cd -- "$(dirname "$0")/.." && pwd)
SCRIPT="$ROOT/bin/skills-manager"
PASS=0
FAIL=0

ok() {
  PASS=$((PASS + 1))
  printf 'ok %s - %s\n' "$PASS" "$1"
}

not_ok() {
  FAIL=$((FAIL + 1))
  printf 'not ok %s - %s\n' "$((PASS + FAIL))" "$1" >&2
}

run_capture() {
  OUTPUT_FILE=$TMP/output
  STATUS_FILE=$TMP/status
  "$@" >"$OUTPUT_FILE" 2>&1
  printf '%s\n' "$?" >"$STATUS_FILE"
}

run_with_input() {
  input=$1
  shift
  OUTPUT_FILE=$TMP/output
  STATUS_FILE=$TMP/status
  printf '%b' "$input" | "$@" >"$OUTPUT_FILE" 2>&1
  printf '%s\n' "$?" >"$STATUS_FILE"
}

assert_status() {
  expected=$1
  actual=$(cat "$STATUS_FILE")
  name=$2
  if [ "$actual" = "$expected" ]; then ok "$name"; else
    not_ok "$name (statut attendu $expected, obtenu $actual)"
  fi
}

assert_contains() {
  needle=$1
  name=$2
  if grep -F -- "$needle" "$OUTPUT_FILE" >/dev/null 2>&1; then ok "$name"; else
    not_ok "$name (texte absent : $needle)"
  fi
}

assert_count() {
  expected=$1
  needle=$2
  name=$3
  actual=$(grep -F -c -- "$needle" "$OUTPUT_FILE" 2>/dev/null || true)
  if [ "$actual" = "$expected" ]; then ok "$name"; else
    not_ok "$name (occurrences attendues $expected, obtenues $actual : $needle)"
  fi
}

TMP=$(mktemp -d "${TMPDIR:-/tmp}/skills-manager-test.XXXXXX") || exit 1
trap 'rm -rf "$TMP"' EXIT HUP INT TERM

printf '1..30\n'

run_capture "$SCRIPT" --help
assert_status 0 '--help réussit'
assert_contains 'Usage:' '--help affiche l’usage'

run_capture "$SCRIPT"
assert_status 2 '--dir est obligatoire'
assert_contains '--dir est obligatoire' 'message pour --dir absent'

run_capture "$SCRIPT" --dir "$TMP/inexistant"
assert_status 2 'un dossier inexistant est refusé'
assert_contains 'n’existe pas' 'message pour dossier inexistant'

run_capture "$SCRIPT" --inconnue
assert_status 2 'une option inconnue est refusée'
assert_contains 'Option inconnue' 'message pour option inconnue'

mkdir -p "$TMP/source/repository-main/skill-a" "$TMP/project" "$TMP/home"
printf '%s\n' '---' 'name: skill-a' 'description: fixture' '---' >"$TMP/source/repository-main/skill-a/SKILL.md"
mkdir -p "$TMP/source/repository-main/skill-b"
printf '%s\n' '---' 'name: skill-b' 'description: fixture' '---' >"$TMP/source/repository-main/skill-b/SKILL.md"
tar -czf "$TMP/skills.tar.gz" -C "$TMP/source" repository-main
printf 'test-agent\tTest Agent\t.test/skills\t.test-global/skills\thttps://example.test/docs\n' >"$TMP/agents.conf"

run_capture env \
  HOME="$TMP/home" \
  SKILLS_MANAGER_ARCHIVE_URL="file://$TMP/skills.tar.gz" \
  SKILLS_MANAGER_AGENTS_URL="file://$TMP/agents.conf" \
  "$SCRIPT" --dir "$TMP/project"
assert_status 0 'le registre distant valide est chargé'
assert_contains 'Test Agent' 'le registre distant alimente l’inventaire'

run_capture env \
  HOME="$TMP/home" \
  SKILLS_MANAGER_ARCHIVE_URL="file://$TMP/skills.tar.gz" \
  SKILLS_MANAGER_AGENTS_URL="file://$TMP/introuvable.conf" \
  "$SCRIPT" --dir "$TMP/project"
assert_status 0 'le fallback embarqué fonctionne hors ligne'
assert_contains 'registre embarqué' 'le fallback hors ligne est signalé'

mkdir -p "$TMP/project/.test/skills/skill-a" "$TMP/project/.test/skills/external-x"
mkdir -p "$TMP/home/.test-global/skills/skill-a" "$TMP/project/.link"
cp "$TMP/source/repository-main/skill-a/SKILL.md" "$TMP/project/.test/skills/skill-a/SKILL.md"
printf '%s\n' '---' 'name: external-x' 'description: externe' '---' >"$TMP/project/.test/skills/external-x/SKILL.md"
cp "$TMP/source/repository-main/skill-a/SKILL.md" "$TMP/home/.test-global/skills/skill-a/SKILL.md"
printf 'supplément local\n' >"$TMP/home/.test-global/skills/skill-a/local.txt"
ln -s ../.test/skills "$TMP/project/.link/skills"
printf 'test-agent\tTest Agent\t.test/skills\t.test-global/skills\thttps://example.test/docs\nlinked-agent\tLinked Agent\t.link/skills\t.link-global/skills\thttps://example.test/docs\n' >"$TMP/agents-audit.conf"

run_capture env \
  HOME="$TMP/home" \
  SKILLS_MANAGER_ARCHIVE_URL="file://$TMP/skills.tar.gz" \
  SKILLS_MANAGER_AGENTS_URL="file://$TMP/agents-audit.conf" \
  "$SCRIPT" --dir "$TMP/project"
assert_status 0 'l’audit complet réussit'
assert_contains '[à jour] skill-a' 'un skill identique est à jour'
assert_contains '[modifié] skill-a' 'un fichier supplémentaire marque le skill modifié'
assert_contains '[absent] skill-b' 'un skill GitHub non installé est absent'
assert_contains '[externe / non géré] external-x' 'un skill inconnu est externe'
assert_count 1 '[à jour] skill-a' 'un emplacement lié est analysé une seule fois'

mkdir -p "$TMP/install-project/.agents/skills/skill-a" "$TMP/install-project/.agents/skills/external-x" "$TMP/install-home"
printf 'ancienne version\n' >"$TMP/install-project/.agents/skills/skill-a/SKILL.md"
printf 'à supprimer\n' >"$TMP/install-project/.agents/skills/skill-a/local.txt"
printf 'externe intact\n' >"$TMP/install-project/.agents/skills/external-x/SKILL.md"
printf 'agents-standard\tStandard multi-agent (.agents)\t.agents/skills\t.agents/skills\thttps://agentskills.io/\ncline\tCline\t.cline/skills\t.cline/skills\thttps://docs.cline.bot/customization/skills\n' >"$TMP/agents-install.conf"

run_with_input '1\n\nO\n' env \
  HOME="$TMP/install-home" \
  SKILLS_MANAGER_NO_FZF=1 \
  SKILLS_MANAGER_ARCHIVE_URL="file://$TMP/skills.tar.gz" \
  SKILLS_MANAGER_AGENTS_URL="file://$TMP/agents-install.conf" \
  "$SCRIPT" --dir "$TMP/install-project" --install
assert_status 0 'l’installation interactive réussit'
assert_contains 'fzf est absent' 'le fallback explique comment installer fzf'
if diff -qr "$TMP/source/repository-main/skill-a" "$TMP/install-project/.agents/skills/skill-a" >/dev/null 2>&1; then
  ok 'la version locale est remplacée intégralement'
else
  not_ok 'la version locale est remplacée intégralement'
fi
if [ ! -e "$TMP/install-project/.agents/skills/skill-a/local.txt" ]; then
  ok 'les fichiers locaux supplémentaires sont supprimés au remplacement'
else
  not_ok 'les fichiers locaux supplémentaires sont supprimés au remplacement'
fi
if grep -F 'externe intact' "$TMP/install-project/.agents/skills/external-x/SKILL.md" >/dev/null 2>&1; then
  ok 'un skill externe reste intact'
else
  not_ok 'un skill externe reste intact'
fi
if diff -qr "$TMP/source/repository-main/skill-a" "$TMP/install-home/.agents/skills/skill-a" >/dev/null 2>&1; then
  ok 'l’installation personnelle proposée est effectuée'
else
  not_ok 'l’installation personnelle proposée est effectuée'
fi
assert_contains '[à jour] skill-a' 'un audit est affiché après installation'
install_project_canon=$(CDPATH='' cd -- "$TMP/install-project" && pwd -P)
assert_count 1 "Installation de skill-a dans $install_project_canon/.agents/skills" 'le chemin projet .agents est installé une seule fois'

mkdir -p "$TMP/system-home"
run_capture env \
  HOME="$TMP/system-home" \
  PATH=/usr/bin:/bin \
  SKILLS_MANAGER_SCRIPT_URL="file://$SCRIPT" \
  sh "$ROOT/install.sh"
assert_status 0 'install.sh réussit dans un HOME vierge'
if [ -x "$TMP/system-home/.local/bin/skills-manager" ]; then
  ok 'skills-manager est installé et exécutable'
else
  not_ok 'skills-manager est installé et exécutable'
fi
if cmp -s "$SCRIPT" "$TMP/system-home/.local/bin/skills-manager"; then
  ok 'install.sh télécharge le script sans altération'
else
  not_ok 'install.sh télécharge le script sans altération'
fi
assert_contains '.local/bin' 'install.sh avertit lorsque la destination manque au PATH'

if [ "$FAIL" -ne 0 ]; then
  printf '# %s réussite(s), %s échec(s)\n' "$PASS" "$FAIL" >&2
  exit 1
fi

printf '# %s tests réussis\n' "$PASS"
