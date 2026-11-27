#!/bin/bash
set -e

echo "=========================================="
echo " Ubuntu Installer Firefox Snap Skip Fix"
echo "=========================================="

# Check if rsync.orig already exists so we don't overwrite the real rsync binary if run twice
if [ ! -f /usr/bin/rsync.orig ]; then
    echo "[1/3] Backing up original /usr/bin/rsync to /usr/bin/rsync.orig..."
    sudo mv /usr/bin/rsync /usr/bin/rsync.orig
else
    echo "[1/3] /usr/bin/rsync.orig already exists, skipping backup..."
fi

echo "[2/3] Creating rsync wrapper to skip corrupted firefox snap..."
sudo tee /usr/bin/rsync >/dev/null << 'EOF'
#!/bin/bash
exec /usr/bin/rsync.orig --exclude="firefox_*.snap" --exclude="seed.yaml" "$@"
EOF

echo "[3/3] Making /usr/bin/rsync executable..."
sudo chmod +x /usr/bin/rsync

echo ""
echo "Verification (/usr/bin/rsync contents):"
echo "------------------------------------------"
cat /usr/bin/rsync
echo "------------------------------------------"
echo "Done! You can now start the Ubuntu Installer."
