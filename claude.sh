#!/usr/bin/env bash

# Verzeichnis dieses Skripts
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Aktuelles Projekt: das Verzeichnis, aus dem du das Skript aufrufst
PROJECT_DIR="$PWD"
PROJECT_NAME="$(basename "$PROJECT_DIR")"

# Eigener Config-Ordner je Projekt, aber außerhalb des Kunderepos
CONFIG_ROOT="$SCRIPT_DIR/configs"
CLAUDE_CONFIG_DIR="$CONFIG_ROOT/$PROJECT_NAME"

export CLAUDE_CONFIG_DIR
mkdir -p "$CLAUDE_CONFIG_DIR/skills"

# Claude mit allen übergebenen Argumenten starten
exec claude "$@"
