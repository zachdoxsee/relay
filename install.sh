#!/bin/bash
# Relay installer: sets up Akimbo, Pass and ETA on this Mac.
#
#   ./install.sh               all three
#   ./install.sh akimbo eta    just the ones you name
#
# Each one is its own project and can also be installed alone from its folder.
set -euo pipefail
cd "$(dirname "$0")"
HERE="$(pwd -P)"
PICK=("${@:-akimbo pass eta}"); PICK=(${PICK[*]})

bold() { printf '\n\033[1m%s\033[0m\n' "$*"; }
want() { [[ " ${PICK[*]} " == *" $1 "* ]]; }

# Fetch the three projects if this was cloned without them.
if [[ ! -e akimbo/install.sh || ! -e pass/install.sh || ! -e eta/README.md ]]; then
  bold "Fetching Akimbo, Pass and ETA"
  git submodule update --init
fi

if want akimbo; then bold "Akimbo"; ./akimbo/install.sh; fi
if want pass; then bold "Pass"; ./pass/install.sh; fi
if want eta; then
  bold "ETA"
  if command -v claude >/dev/null 2>&1; then
    claude plugin marketplace add "$HERE/eta" >/dev/null 2>&1 || claude plugin marketplace update zach-tools >/dev/null 2>&1 || true
    claude plugin install build-estimates@zach-tools --scope user
    echo "Ask any session how long something will take."
  else
    echo "The claude command isn't on this Mac. In the app: Plugins, Add marketplace, $HERE/eta, then add build-estimates."
  fi
fi

bold "Relay is set up. Restart any open Claude sessions."
