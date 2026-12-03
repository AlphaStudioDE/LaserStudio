set -euo pipefail
test "$(node -p process.arch)" = "$ARCH"
base="$PWD"
mkdir work && cd work
curl -fsSL --retry 3 https://github.com/AlphaStudioDE/LaserStudio/releases/download/v0.105.0/Laser-Studio-0.105.0-amd64.deb -o app.deb
echo 'd9bc9eca4c06d3bce1b157816dd0c094ea70c6f2d324213551b575657b4fcde6  app.deb' | shasum -a 256 -c -
python3 - <<'PY'
from pathlib import Path
with open('app.deb','rb') as f:
    assert f.readline()==b'!<arch>\n'
    while header:=f.read(60):
        size=int(header[48:58])
        if header[:16].strip().rstrip(b'/')==b'data.tar.xz':
            Path('data.tar.xz').write_bytes(f.read(size))
            break
        f.seek(size+size%2,1)
PY
tar xf data.tar.*
npm install --no-audit --no-fund @electron/asar@4.3.2 electron-builder@26.15.3 electron@45.4.1 @playwright/test@1.65.1
node_modules/.bin/asar extract 'opt/Laser Studio/resources/app.asar' app
cd app
mv node_modules ../linux-dependencies
node -e "let p=require('./package.json');for(let k in p.dependencies)p.dependencies[k]=p.dependencies[k].replace(/^\^/,'');require('fs').writeFileSync('package.json',JSON.stringify(p))"
npm install --omit=dev --no-audit --no-fund
mkdir ../icon.iconset
for n in 16 32 128 256 512; do
  sips -z "$n" "$n" assets/branding/laser-studio-icon.png --out "../icon.iconset/icon_${n}x${n}.png"
  sips -z "$((2*n))" "$((2*n))" assets/branding/laser-studio-icon.png --out "../icon.iconset/icon_${n}x${n}@2x.png"
done
iconutil -c icns ../icon.iconset -o ../icon.icns
cat > electron-builder.yml <<'EOF'
appId: studio.laser.desktop
productName: Laser Studio
electronVersion: 45.4.1
npmRebuild: false
mac:
  icon: ../icon.icns
  identity: null
  category: public.app-category.graphics-design
EOF
../node_modules/.bin/electron-builder --mac dir --"$ARCH" --publish never
bundle=$(find dist -name 'Laser Studio.app' -prune | head -1)
mkdir ../image
mv "$bundle" ../image/
cd ..
app='image/Laser Studio.app'
exe="$app/Contents/MacOS/Laser Studio"
lipo "$exe" -verify_arch "$(uname -m)"
cat > entitlements.plist <<'EOF'
<plist version="1.0"><dict><key>com.apple.security.cs.allow-jit</key><true/></dict></plist>
EOF
codesign --force --deep --sign - --entitlements entitlements.plist "$app"
codesign --verify --deep --strict "$app"
ln -s /Applications image/Applications
file="$base/Laser-Studio-0.105.0-mac-$ARCH.dmg"
hdiutil create -volname 'Laser Studio' -srcfolder image -format UDZO "$file"
hdiutil verify "$file"
mkdir mounted
hdiutil attach -readonly -nobrowse -mountpoint "$PWD/mounted" "$file"
trap 'hdiutil detach "$PWD/mounted"' EXIT
cp "$base/.github/mac-test.mjs" .
node mac-test.mjs
shasum -a 256 "$file"

