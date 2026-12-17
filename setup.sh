#!/usr/bin/env bash
# 课程环境准备：安装 Python 套件和中文字体（每个环境只需运行一次）
set -e
cd "$(dirname "$0")"

echo "1/2 安装 Python 套件……"
python3 -c "import numpy, pandas, matplotlib, sklearn, ipykernel" 2>/dev/null \
  || python3 -m pip install -q -r requirements.txt

echo "2/2 安装中文字体……"
if ! fc-list 2>/dev/null | grep -qiE "wqy|wenquanyi|noto sans cjk"; then
  SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
  { $SUDO apt-get update -qq && $SUDO apt-get install -y -qq fontconfig fonts-wqy-zenhei; } \
    || echo "字体没有装上：图表里的中文可能显示成方框，不影响学习。"
fi
rm -rf "${XDG_CACHE_HOME:-$HOME/.cache}/matplotlib"

echo "准备好了！打开 .ipynb，选择 Python 3 内核就可以开始上课。"
