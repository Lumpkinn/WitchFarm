#!/bin/sh
printf '\033c\033]0;%s\a' IdleFarm
base_path="$(dirname "$(realpath "$0")")"
"$base_path/IdleFarm.x86_64" "$@"
