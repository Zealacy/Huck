#!/bin/sh
# Builds index.html, the page people play (GitHub Pages), from src/pacific-huck.html, the game itself (also
# published as a claude.ai artifact). The wrapper adds the page head, including the tags that let phones put
# the game on their Home Screen. Run it after every change to src/pacific-huck.html.
set -e
cd "$(dirname "$0")"
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '<link rel="manifest" href="manifest.webmanifest">\n'
  printf '<link rel="icon" type="image/png" sizes="32x32" href="icons/icon-32.png">\n'
  printf '<link rel="apple-touch-icon" href="icons/icon-180.png">\n'
  printf '<meta name="theme-color" content="#14202e">\n'
  printf '<meta name="mobile-web-app-capable" content="yes">\n'
  printf '<meta name="apple-mobile-web-app-capable" content="yes">\n'
  printf '<meta name="apple-mobile-web-app-title" content="Pacific Huck">\n'
  printf '<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">\n'
  sed -n '1,/<\/style>/p' src/pacific-huck.html
  printf '</head>\n<body>\n'
  sed -n '/<\/style>/,$p' src/pacific-huck.html | tail -n +2
  printf '</body>\n</html>\n'
} > index.html
echo "built index.html"
