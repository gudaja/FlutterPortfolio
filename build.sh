#!/bin/bash
set -euo pipefail

REGISTRY="docker.ukasz.eu"
IMAGE="portfolio"
VERSION=${1:-}

if [ -z "$VERSION" ]; then
    echo "Błąd: Nie podałeś wersji!"
    echo "Użycie: ./build.sh 1.0.2"
    exit 1
fi

FULL_NAME="$REGISTRY/$IMAGE:v$VERSION"

echo "Budowanie obrazu: $FULL_NAME..."
docker build --pull -t "$FULL_NAME" .

echo "Wypychanie obrazu do rejestru..."
docker push "$FULL_NAME"

echo "Gotowe!"
