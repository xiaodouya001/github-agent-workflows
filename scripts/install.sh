#!/usr/bin/env bash
set -euo pipefail

destination=""
force=0
dry_run=0

usage() {
  cat <<'USAGE'
用法: scripts/install.sh --destination /path/to/repo [--force] [--dry-run]

把根目录里的 .github 和 .vscode 工作流模板复制到目标仓库。
默认跳过已有文件；只有传入 --force 才会覆盖。

示例:
  bash scripts/install.sh --destination /path/to/repo --dry-run
  bash scripts/install.sh --destination /path/to/repo
  bash scripts/install.sh --destination . --force
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --destination|--dest|-d)
      if [[ $# -lt 2 ]]; then
        echo "缺少参数值: $1" >&2
        exit 1
      fi
      destination="$2"
      shift 2
      ;;
    --force|-f)
      force=1
      shift
      ;;
    --dry-run|--dryrun|-n)
      dry_run=1
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "未知参数: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$destination" ]]; then
  echo "缺少必填参数 --destination" >&2
  usage >&2
  exit 1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
kit_root="$(cd "$script_dir/.." && pwd -P)"

if [[ -d "$destination" ]]; then
  destination_root="$(cd "$destination" && pwd -P)"
else
  parent_dir="$(dirname "$destination")"
  leaf_name="$(basename "$destination")"
  if [[ ! -d "$parent_dir" ]]; then
    echo "目标目录的父目录不存在: $parent_dir" >&2
    exit 1
  fi
  parent_abs="$(cd "$parent_dir" && pwd -P)"
  destination_root="$parent_abs/$leaf_name"
  if [[ "$dry_run" -eq 1 ]]; then
    echo "将创建目标目录: $destination_root"
  else
    mkdir -p "$destination_root"
  fi
fi

copy_template_tree() {
  local source_root="$1"
  local destination_root="$2"

  [[ -d "$source_root" ]] || return 0

  while IFS= read -r -d '' source_file; do
    local relative_path="${source_file#"$source_root"/}"
    local target_path="$destination_root/$relative_path"
    local target_dir
    target_dir="$(dirname "$target_path")"

    if [[ ! -d "$target_dir" ]]; then
      if [[ "$dry_run" -eq 1 ]]; then
        echo "将创建目录: $target_dir"
      else
        mkdir -p "$target_dir"
      fi
    fi

    if [[ -e "$target_path" && "$force" -ne 1 ]]; then
      echo "跳过已有文件: $target_path"
      continue
    fi

    if [[ "$dry_run" -eq 1 ]]; then
      echo "将复制: $target_path"
    else
      cp -f "$source_file" "$target_path"
      echo "已复制: $target_path"
    fi
  done < <(find "$source_root" -type f -print0)
}

echo "正在安装 GitHub agent 工作流模板到 $destination_root"
copy_template_tree "$kit_root/.github" "$destination_root/.github"
copy_template_tree "$kit_root/.vscode" "$destination_root/.vscode"

echo
if [[ "$dry_run" -eq 1 ]]; then
  echo "Dry run 完成。未修改任何文件。"
else
  echo "完成。请重新加载 VS Code，然后执行 'Chat: Open Customizations' 验证文件是否被识别。"
fi
