$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$defaultMcpRoot = "C:\Users\tunap\godot-mcp"
$vscodeSettingsPath = Join-Path $projectRoot ".vscode\settings.json"
$godotShimPath = Join-Path $PSScriptRoot "godot.cmd"

$mcpRoot = if ($env:GODOT_MCP_ROOT -and (Test-Path $env:GODOT_MCP_ROOT)) {
    $env:GODOT_MCP_ROOT
} else {
    $defaultMcpRoot
}

$entrypoint = Join-Path $mcpRoot "build\index.js"

if (-not (Test-Path $entrypoint)) {
    Write-Error "Godot MCP entrypoint not found: $entrypoint"
}

if (-not (Test-Path $godotShimPath)) {
    Write-Error "Godot shim not found: $godotShimPath"
}

$env:DEBUG = if ($env:DEBUG) { $env:DEBUG } else { "false" }
$env:READ_ONLY_MODE = if ($env:READ_ONLY_MODE) { $env:READ_ONLY_MODE } else { "false" }
$env:PATH = "$PSScriptRoot;$env:PATH"
$env:GODOT_PATH = "godot"
$env:GODOT_PROJECT_PATH = $projectRoot

& node $entrypoint
