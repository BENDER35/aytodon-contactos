#!/usr/bin/env bash
# Compila las dos implementaciones y deja los artefactos en dist/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "==> 1/3 Compilando versión Java (Linux)"
./java/build.sh
mkdir -p dist/linux
cp java/build/aytodonContactos.jar dist/linux/aytodonContactos.jar
cp linux/aytodon dist/linux/aytodon
chmod +x dist/linux/aytodon

echo "==> 2/3 Publicando versión .NET (Windows win-x64, autocontenida)"
mkdir -p dist/windows
dotnet publish dotnet/aytodonContactos.csproj -c Release -r win-x64 \
  --self-contained true -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true \
  -o dist/windows
rm -f dist/windows/aytodonContactos.pdb

echo "==> 3/3 Compilando .NET para pruebas locales (Linux)"
dotnet build dotnet/aytodonContactos.csproj -c Release -o dist/dotnet-local >/dev/null

echo ""
echo "Artefactos generados:"
ls -lh dist/windows/aytodonContactos.exe dist/linux/aytodonContactos.jar
