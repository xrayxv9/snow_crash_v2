#!/bin/bash

if [ $# -eq 0 ]; then
	echo "please give me a file name" >&2
	exit 1
fi

mkdir -p "$1/ressources" || exit 1
touch "$1/flag"

cat <<'EOF' > "$1/ressources/README.md"
# <ex name>

## Env Discovery 


## Research


## Results
EOF
