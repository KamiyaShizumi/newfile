#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ $# != 2 || ! $1 =~ ^[A-Z0-9]{10}$ || ! $2 =~ ^[a-fA-F0-9]{40}$ ]]; then
    echo "用法：bash install.sh 团队ID AppleDevelopment证书指纹"
    exit 1
fi
team=$1
identity=$2
target="/Applications/NewFile.app"
if [[ -e "$HOME/Applications/NewFile-zh-Hans.app" || -e "$target" || -L "$target" ]]; then
    echo "目标已存在，请先备份并移走 $target"
    exit 1
fi
command -v xcodegen >/dev/null
xcodebuild -version
security find-identity -v -p codesigning | grep -i "$identity" | grep -q 'Apple Development:'
work=$(mktemp -d "$PWD/build.XXXXXXXX")
cp -R App Extension Shared Tests project.yml "$work/"
cd "$work"
python3 - "$team" <<'PY'
from pathlib import Path
import sys,re
for p in [Path('project.yml'), *Path('App').glob('*.swift'), *Path('Shared').glob('*.swift'),
          *Path('Extension').glob('*.swift'), *Path('.').glob('*/*.entitlements')]:
    s = p.read_text().replace('Q7VD7MTRL8', sys.argv[1])
    s = s.replace('dev.newfile.NewFile', 'dev.kamiyashizumi.NewFileZhHans')
    if p.name == 'project.yml':
        s = s.replace('CODE_SIGN_STYLE: Automatic', 'CODE_SIGN_STYLE: Manual')
        s = re.sub(r'^        SU.*\n', '', s, flags=re.M)
        s = s.replace('      - package: Sparkle\n', '')
        s = s[:s.index('packages:')] + s[s.index('settings:'):]
    if p.name == 'NewFileApp.swift':
        s = s.replace('import Sparkle\n', '')
        s = s[:s.index('    private let updaterController')] + s[s.index('    var body:'):]
        s = s[:s.index('                Button("Check for Updates')] + s[s.index('                // Tip link'):]
    p.write_text(s)
PY
xcodegen generate
xcodebuild -project NewFile.xcodeproj -scheme NewFile -configuration Release \
    -destination 'platform=macOS' -derivedDataPath "$work/DerivedData" \
    CODE_SIGN_IDENTITY="$identity" build
app="$work/DerivedData/Build/Products/Release/NewFile.app"
codesign --verify --deep --strict "$app"
for bundle in "$app" "$app/Contents/PlugIns/NewFileExtension.appex"; do
    codesign -dv "$bundle" 2>&1 | grep -Fx "TeamIdentifier=$team"
    codesign -d --entitlements - "$bundle" 2>&1 | grep -F "$team.dev.kamiyashizumi.NewFileZhHans"
done
if [[ ${NEWFILE_BUILD_ONLY:-0} == 1 ]]; then
    echo "$app"
    exit 0
fi

mkdir "$target"
ditto "$app" "$target"
codesign --verify --deep --strict "$target"
echo "已安装到 $target。请打开应用并按引导启用访达扩展。"
