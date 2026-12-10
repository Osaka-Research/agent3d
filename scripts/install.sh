#!/usr/bin/env sh
# One-line installer for Agent3D CLI & MCP server from Osaka-Research/agent3d GitHub Releases.
# Usage: curl -fsSL https://raw.githubusercontent.com/Osaka-Research/agent3d/main/scripts/install.sh | sh
set -eu

REPO="Osaka-Research/agent3d"
INSTALL_DIR="${AGENT3D_INSTALL_DIR:-$HOME/.local/bin}"

OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Linux)  OS_TAG="linux" ;;
  Darwin) OS_TAG="macos" ;;
  *)
    echo "Unsupported OS: $OS (build from source with 'cargo install --git https://github.com/$REPO agent3d-cli agent3d-mcp')" >&2
    exit 1
    ;;
esac

case "$ARCH" in
  x86_64|amd64)  ARCH_TAG="x86_64" ;;
  aarch64|arm64) ARCH_TAG="aarch64" ;;
  *)
    echo "Unsupported architecture: $ARCH" >&2
    exit 1
    ;;
esac

ASSET="agent3d-${OS_TAG}-${ARCH_TAG}.tar.gz"
URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "Downloading ${ASSET} from ${REPO}..."
if ! curl -fsSL "$URL" -o "$TMPDIR/$ASSET"; then
  echo "Failed to download $URL." >&2
  echo "Fallback: npx -y agent3d  OR  cargo install --git https://github.com/$REPO agent3d-cli agent3d-mcp" >&2
  exit 1
fi

mkdir -p "$INSTALL_DIR"
tar -xzf "$TMPDIR/$ASSET" -C "$INSTALL_DIR"
chmod +x "$INSTALL_DIR/agent3d" "$INSTALL_DIR/agent3d-mcp"

echo "Installed agent3d and agent3d-mcp to $INSTALL_DIR"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "Add to your PATH: export PATH=\"$INSTALL_DIR:\$PATH\"" ;;
esac
