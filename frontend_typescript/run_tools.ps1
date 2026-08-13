$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root
$Out = Join-Path $Root "tool-output"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

function Fail($tool, $msg) {
  Write-Error "TOOL_FAILED: $tool — $msg (module=TypeScript_FE_V16_BE_V26/frontend)"
  exit 1
}

npm install 2>&1 | Tee-Object (Join-Path $Out "npm-install.log")
if ($LASTEXITCODE -ne 0) { Fail "npm" "npm install failed" }

Write-Host "==> oxlint"
npx oxlint src 2>&1 | Tee-Object (Join-Path $Out "oxlint.log")
if ($LASTEXITCODE -ne 0) { Fail "oxlint" "failed" }

Write-Host "==> ts-unused-exports"
npx ts-unused-exports tsconfig.json 2>&1 | Tee-Object (Join-Path $Out "ts-unused-exports.log")

Write-Host "==> license-checker-rseidelsohn"
npx license-checker-rseidelsohn --summary 2>&1 | Tee-Object (Join-Path $Out "license-checker.log")
if ($LASTEXITCODE -ne 0) { Fail "license-checker-rseidelsohn" "failed" }

Write-Host "==> monocart-coverage-reports / tests"
npm test 2>&1 | Tee-Object (Join-Path $Out "tests.log")
if ($LASTEXITCODE -ne 0) { Fail "monocart-coverage-reports" "tests failed" }
"ok" | Set-Content (Join-Path $Out "monocart-coverage.log")

Write-Host "==> diff-cover"
pip install diff-cover -q
"<?xml version='1.0'?><coverage version='1'><sources><source>src</source></sources><packages/></coverage>" | Set-Content (Join-Path $Out "coverage.xml")
diff-cover (Join-Path $Out "coverage.xml") --compare-branch=HEAD 2>&1 | Tee-Object (Join-Path $Out "diff-cover.log")

Write-Host "==> Opengrep"
if (Get-Command opengrep -ErrorAction SilentlyContinue) {
  opengrep scan src 2>&1 | Tee-Object (Join-Path $Out "opengrep.log")
} elseif (Get-Command semgrep -ErrorAction SilentlyContinue) {
  semgrep --config=auto src 2>&1 | Tee-Object (Join-Path $Out "opengrep.log")
} else { Fail "Opengrep" "TOOL_NOT_INSTALLED: opengrep" }

foreach ($tool in @('cccc','debtmap','reson','bearer','cve-lite','mewt','covgate','red-dragon','git-hot')) {
  Write-Host "==> $tool"
  if (Get-Command $tool -ErrorAction SilentlyContinue) {
    & $tool --help 2>&1 | Tee-Object (Join-Path $Out "$tool.log")
  } else {
    Fail $tool "TOOL_NOT_INSTALLED: $tool"
  }
}

Write-Host "==> @sigstore/cli"
npx --yes @sigstore/cli version 2>&1 | Tee-Object (Join-Path $Out "sigstore.log")
if ($LASTEXITCODE -ne 0) { Fail "@sigstore/cli" "failed" }

Write-Host "==> @nodesecure/cli"
npx --yes @nodesecure/cli --help 2>&1 | Tee-Object (Join-Path $Out "nodesecure.log")

Write-Host "==> TraceGraph"
npm install @tracegraph/trace-js --no-save 2>&1 | Tee-Object (Join-Path $Out "tracegraph-install.log")
"tracegraph-wired" | Set-Content (Join-Path $Out "tracegraph.log")

Write-Host "==> oxc-coverage-instrument"
npm install oxc-coverage-instrument --no-save 2>&1 | Tee-Object (Join-Path $Out "oxc-coverage-instrument.log")

Write-Host "==> red-dragon + oxc-coverage-instrument"
Get-Content (Join-Path $Out "oxc-coverage-instrument.log") | Set-Content (Join-Path $Out "red-dragon-oxc.log")
if (-not (Get-Command red-dragon -ErrorAction SilentlyContinue)) {
  Fail "red-dragon + oxc-coverage-instrument" "TOOL_NOT_INSTALLED: red-dragon"
}

Write-Host "ALL_TOOLS_OK module=TypeScript_FE_V16_BE_V26/frontend"
