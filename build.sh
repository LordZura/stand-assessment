#!/bin/sh
# Builds from stand-assessment.html (the source) and sounds/:
#   index.html  one standalone file with all audio inside, opens straight from disk
#   docs/       the hosted site (GitHub Pages), audio loaded separately
cd "$(dirname "$0")" || exit 1
head_='<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><meta name="robots" content="noindex,nofollow,noarchive"><link rel="icon" href="data:,"><style>body{margin:0}[hidden]{display:none!important}</style></head><body>'
{
printf '%s\n<script>window.SND={' "$head_"
for f in sounds/*.mp3; do n=${f##*/}; printf '"%s":"' "${n%.mp3}"; base64 -w0 "$f"; printf '",'; done
printf '}</script>\n'; cat stand-assessment.html; printf '</body></html>\n'; } > index.html
rm -rf docs/sounds; mkdir -p docs; cp -r sounds docs/; touch docs/.nojekyll
{ printf '%s\n' "$head_"; cat stand-assessment.html; printf '</body></html>\n'; } > docs/index.html
