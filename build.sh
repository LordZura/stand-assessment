#!/bin/sh
# Builds from stand-assessment.html (the source) and sounds/:
#   index.html  one standalone file with all audio inside, opens straight from disk
#   docs/       the hosted site (GitHub Pages), audio loaded separately
cd "$(dirname "$0")" || exit 1
head_='<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><meta name="robots" content="noindex,nofollow,noarchive"><link rel="icon" href="data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%270 0 100 100%27%3E%3Cpath d=%27M50 4L64 36L97 39L71 61L80 95L50 76L20 95L29 61L3 39L36 36Z%27 fill=%27%23ffc21a%27/%3E%3Cpath d=%27M50 4L64 36L97 39L71 61L80 95L50 76Z%27 fill=%27%23ff3d94%27/%3E%3Cpath d=%27M50 4L64 36L97 39L71 61L80 95L50 76L20 95L29 61L3 39L36 36Z%27 fill=%27none%27 stroke=%27%23140a1f%27 stroke-width=%277%27 stroke-linejoin=%27round%27/%3E%3C/svg%3E"><style>body{margin:0}[hidden]{display:none!important}</style></head><body>'
{
printf '%s\n<script>window.SND={' "$head_"
for f in sounds/*.mp3; do n=${f##*/}; printf '"%s":"' "${n%.mp3}"; base64 -w0 "$f"; printf '",'; done
printf '}</script>\n'; cat stand-assessment.html; printf '</body></html>\n'; } > index.html
rm -rf docs/sounds; mkdir -p docs; cp -r sounds docs/; touch docs/.nojekyll
{ printf '%s\n' "$head_"; cat stand-assessment.html; printf '</body></html>\n'; } > docs/index.html
