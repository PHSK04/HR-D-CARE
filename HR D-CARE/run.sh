#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
JDK_HOME="/Users/phsk/.vscode/extensions/redhat.java-1.54.0-darwin-arm64/jre/21.0.10-macosx-aarch64"

if [ -x "$JDK_HOME/bin/javac" ]; then
  JAVAC="$JDK_HOME/bin/javac"
  JAVA="$JDK_HOME/bin/java"
else
  JAVAC="javac"
  JAVA="java"
fi

cd "$PROJECT_DIR"
mkdir -p out
"$JAVAC" -d out src/main/java/com/hrdcare/Main.java
cp -R src/main/resources/public out/
"$JAVA" -cp out com.hrdcare.Main
