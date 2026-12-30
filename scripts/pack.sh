#!/usr/bin/env bash
# Build the release zip from this checkout + the ai-citation-patterns research.
#
# Writes dist/midnight-geo-pro.zip. The file name never changes, so
# https://github.com/abouchard11/midnight-seo-skills/releases/latest/download/midnight-geo-pro.zip
# always serves the newest release. The folder inside the zip carries the version.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER="${GEO_PRO_VERSION:-$(sed -n 's/^const VERSION = "\(.*\)";$/\1/p' "${ROOT}/scripts/generate-staff.mjs")}"
test -n "${VER}" || { echo "could not read VERSION from scripts/generate-staff.mjs" >&2; exit 1; }
NAME="midnight-geo-pro-v${VER}"
DIST="${ROOT}/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "${STAGE}"' EXIT

node "${ROOT}/scripts/generate-staff.mjs"

mkdir -p "${STAGE}/${NAME}/research/ai-citation-patterns" "${DIST}"

cp "${ROOT}/LICENSE" "${ROOT}/CITATION.cff" "${ROOT}/README.md" "${ROOT}/INSTALL.md" \
  "${ROOT}/SUPPORT.md" "${ROOT}/MANIFEST.md" "${STAGE}/${NAME}/"
for dir in skills operator-evidence chatgpt-probe-harness staff-bundles; do
  cp -R "${ROOT}/${dir}" "${STAGE}/${NAME}/${dir}"
done

CITE_SRC="${AI_CITATION_PATTERNS_ROOT:-${HOME}/projects/ai-citation-patterns}"
if [[ ! -f "${CITE_SRC}/README.md" ]]; then
  echo "missing ai-citation-patterns README at ${CITE_SRC}" >&2
  exit 1
fi
cp "${CITE_SRC}/README.md" "${CITE_SRC}/LICENSE" "${CITE_SRC}/CITATION.cff" \
  "${STAGE}/${NAME}/research/ai-citation-patterns/"

# Drop junk that should never ship
find "${STAGE}/${NAME}" -name '.DS_Store' -delete
find "${STAGE}/${NAME}" -name '__pycache__' -type d -prune -exec rm -rf {} +

# The pack is free. Nothing in the zip may still describe the old paid offer.
if grep -rnIE '\$99|LICENSE-COMMERCIAL|license key|commercial license|Stripe|NO LICENSE GRANTED' "${STAGE}/${NAME}"; then
  echo "the old paid offer is still described in the files above" >&2
  exit 1
fi
head -3 "${STAGE}/${NAME}/LICENSE" | grep -q 'Apache License'
head -1 "${STAGE}/${NAME}/research/ai-citation-patterns/LICENSE" | grep -q 'Attribution 4.0'

ZIP="${DIST}/midnight-geo-pro.zip"
rm -f "${ZIP}"
(cd "${STAGE}" && zip -qry "${ZIP}" "${NAME}")

echo "wrote ${ZIP} (${NAME})"
echo "--- counts ---"
count() { unzip -Z1 "${ZIP}" | grep -cE "$1" || true; }
skill_md=$(count "^${NAME}/skills/[^/]+/SKILL\.md$")
cite=$(count 'ai-citation-patterns/README\.md$')
license=$(count "^${NAME}/LICENSE$")
install=$(count "^${NAME}/INSTALL\.md$")
support=$(count "^${NAME}/SUPPORT\.md$")
evidence=$(count 'operator-evidence/README\.md$')
harness=$(count 'chatgpt-probe-harness/PROTOCOL\.md$')
staff=$(count 'staff-bundles/roster\.json$')
hermes_dist=$(count 'staff-bundles/hermes/.*/distribution\.yaml$')
grok=$(count 'staff-bundles/grok/bot-cards\.md$')
total=$(count '.')
echo "skill_md=${skill_md} cite_readme=${cite} license=${license} install=${install} support=${support} evidence=${evidence} harness=${harness} staff_roster=${staff} hermes_dist=${hermes_dist} grok_cards=${grok} total_entries=${total}"
test "${skill_md}" -eq 16
test "${cite}" -eq 1
test "${license}" -eq 1
test "${install}" -eq 1
test "${support}" -eq 1
test "${evidence}" -eq 1
test "${harness}" -eq 1
test "${staff}" -eq 1
test "${hermes_dist}" -eq 9
test "${grok}" -eq 1
shasum -a 256 "${ZIP}"
