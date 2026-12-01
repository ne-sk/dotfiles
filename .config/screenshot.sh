#!/usr/bin/env bash

grim -g "$(slurp -b '#2E2A1E55' -c '#fb751bff')" - | satty --copy-command 'wl-copy' -f -
