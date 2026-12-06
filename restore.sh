# 重组 视觉跟随实验_精简包.zip （Linux / macOS）
# 用法： bash restore.sh   然后按 SHA256SUMS.txt 第一条校验整体 sha256
set -euo pipefail
cd "$(dirname "$0")"
base="视觉跟随实验_精简包.zip"
rm -f "$base"
cat "$base".* > "$base"
echo "已重组：$base"
sha256sum "$base"
