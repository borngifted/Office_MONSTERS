#!/bin/bash
# Create Proxies from large video files

set -e

echo "Creating compressed proxies for large video files..."
echo "==========================================="

count=0

find . -type f \( -iname "*.mp4" -o -iname "*.mov" \) -size +10M ! -path "./Proxies/*" ! -name "*_compressed.mp4" ! -name "*_proxy.mp4" | while read -r file; do
  echo ">>> Compressing: $file"

  dir=$(dirname "$file")
  base=$(basename "$file")
  name="${base%.*}"

  # Create proxy destination maintaining directory structure
  proxy_dir="Proxies/$dir"
  mkdir -p "$proxy_dir"

  output="$proxy_dir/${name}_proxy.mp4"

  # Compress
  ffmpeg -y -i "$file" -c:v libx265 -preset fast -crf 28 -c:a copy "$output" 2>&1 | tail -5

  if [ -f "$output" ]; then
    orig_size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file")
    new_size=$(stat -f%z "$output" 2>/dev/null || stat -c%s "$output")
    savings=$((100 - (new_size * 100 / orig_size)))

    echo "  ✓ Original: $(numfmt --to=iec-i --suffix=B $orig_size 2>/dev/null || echo "$orig_size bytes")"
    echo "  ✓ Proxy: $(numfmt --to=iec-i --suffix=B $new_size 2>/dev/null || echo "$new_size bytes")"
    echo "  ✓ Saved: ${savings}%"
  fi

  echo ""
  count=$((count + 1))
done

echo "==========================================="
echo "✅ Created proxies for $count files"
