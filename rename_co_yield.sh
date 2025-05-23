#!/bin/bash
# 使用方式：在 libco 项目根目录运行 ./rename_co_yield.sh

set -e

echo "开始批量替换 libco 中的 co_yield 为 co_yield_func..."

# 修复搜索文件 glob 的问题，改用 find + grep
files=$(find . -type f \( -name "*.h" -o -name "*.cpp" -o -name "*.c" -o -name "*.S" -o -name "*.s" \) -exec grep -l '\bco_yield\b' {} +)

if [ -z "$files" ]; then
    echo "没有找到包含 co_yield 的源文件。请检查路径或关键字是否正确。"
    exit 1
fi

# 替换文件内容
for file in $files; do
  echo "替换 $file ..."
  sed -i.bak 's/\bco_yield\b/co_yield_func/g' "$file"
done

# 删除备份
find . -name "*.bak" -delete

echo "全部替换完成，co_yield → co_yield_func"

