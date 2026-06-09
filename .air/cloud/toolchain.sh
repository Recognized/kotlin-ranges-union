#!/bin/bash
set -euo pipefail

JAVA17_HOME="${HOME}/.local/share/java17"

if [ ! -d "$JAVA17_HOME/bin/java" ] && [ ! -f "$JAVA17_HOME/bin/java" ]; then
    echo "Installing JDK 17 from Eclipse Adoptium..."
    JDK_URL=$(curl -fsSL "https://api.adoptium.net/v3/assets/latest/17/hotspot?architecture=x64&image_type=jdk&os=linux&vendor=eclipse" \
        | python3 -c "import sys, json; data=json.load(sys.stdin); print(data[0]['binary']['package']['link'])")
    echo "Downloading: $JDK_URL"
    mkdir -p /tmp/jdk17-install
    curl -fsSL -o /tmp/jdk17-install/jdk17.tar.gz "$JDK_URL"
    mkdir -p "$JAVA17_HOME"
    tar -xzf /tmp/jdk17-install/jdk17.tar.gz -C "$JAVA17_HOME" --strip-components=1
    rm -rf /tmp/jdk17-install
    echo "JDK 17 installed at $JAVA17_HOME"
fi

"$JAVA17_HOME/bin/java" -version
