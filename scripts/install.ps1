param(
    [Parameter(Mandatory=$true)]
    [string]$Destination,

    [switch]$Force,

    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$KitRoot = Split-Path -Parent $PSScriptRoot
$DestinationRoot = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)

if (-not (Test-Path -LiteralPath $DestinationRoot)) {
    if ($DryRun) {
        Write-Host "将创建目标目录: $DestinationRoot"
    } else {
        New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
    }
}

function Copy-TemplateTree {
    param(
        [Parameter(Mandatory=$true)][string]$SourceRoot,
        [Parameter(Mandatory=$true)][string]$DestinationRoot
    )

    if (-not (Test-Path -LiteralPath $SourceRoot)) {
        return
    }

    $sourcePath = (Resolve-Path -LiteralPath $SourceRoot).Path

    Get-ChildItem -LiteralPath $sourcePath -Recurse -File | ForEach-Object {
        $relativePath = $_.FullName.Substring($sourcePath.Length).TrimStart("\", "/")
        $targetPath = Join-Path $DestinationRoot $relativePath
        $targetDir = Split-Path -Parent $targetPath

        if (-not (Test-Path -LiteralPath $targetDir)) {
            if ($DryRun) {
                Write-Host "将创建目录: $targetDir"
            } else {
                New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
            }
        }

        if ((Test-Path -LiteralPath $targetPath) -and -not $Force) {
            Write-Host "跳过已有文件: $targetPath"
            return
        }

        if ($DryRun) {
            Write-Host "将复制: $targetPath"
        } else {
            Copy-Item -LiteralPath $_.FullName -Destination $targetPath -Force:$Force
            Write-Host "已复制: $targetPath"
        }
    }
}

Write-Host "正在安装 GitHub agent 工作流模板到 $DestinationRoot"
Copy-TemplateTree -SourceRoot (Join-Path $KitRoot ".github") -DestinationRoot (Join-Path $DestinationRoot ".github")
Copy-TemplateTree -SourceRoot (Join-Path $KitRoot ".vscode") -DestinationRoot (Join-Path $DestinationRoot ".vscode")

Write-Host ""
if ($DryRun) {
    Write-Host "Dry run 完成。未修改任何文件。"
} else {
    Write-Host "完成。请重新加载 VS Code，然后执行 'Chat: Open Customizations' 验证文件是否被识别。"
}
