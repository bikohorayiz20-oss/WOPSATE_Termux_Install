#!/data/data/com.termux/files/usr/bin/bash
set -e
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
DEST="$PREFIX/bin"
mkdir -p "$DEST"
cp "$(dirname "$0")/bin/wopsate" "$DEST/wopsate"
chmod 755 "$DEST/wopsate"
# Create convenient command shortcuts; each runs only the local simulator.
for name in hack-wifi hack-facebook hack-instagram hack-gmail hack-tiktok ip-tracker password-crack system-scan database-scan website-scan android-scan freefire-hack pubg-hack anonymous-mode matrix-mode virus-simulator hack-complete; do
  cat > "$DEST/$name" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec "$DEST/wopsate" "$name" "\$@"
EOF
  chmod 755 "$DEST/$name"
done
echo
echo "WOPSATE installed successfully!"
echo "Run: wopsate"
echo "Help: wopsate help"
echo "Try: hack-wifi"
echo
echo "সব কমান্ড লোকাল fake simulation; বাস্তব হ্যাকিং করে না।"
