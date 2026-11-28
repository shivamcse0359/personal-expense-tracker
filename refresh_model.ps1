$ErrorActionPreference = 'Stop'
$pkg = Join-Path $env:RUNNER_TEMP 'tabular-nuget'
nuget install Microsoft.AnalysisServices.retail.amd64 -Version 19.84.1 -OutputDirectory $pkg -ExcludeVersion -NonInteractive
if ($LASTEXITCODE) { throw 'TOM package installation failed' }
$core = Get-ChildItem $pkg -Filter Microsoft.AnalysisServices.Core.dll -Recurse | Where-Object { $_.FullName -notmatch 'netcore|netstandard' } | Select-Object -First 1
if (!$core) { throw 'TOM assemblies missing' }
Add-Type -Path $core.FullName
Add-Type -Path (Join-Path $core.DirectoryName 'Microsoft.AnalysisServices.Tabular.dll')
$serverProcess = Get-Process msmdsrv
$ports = Get-NetTCPConnection -State Listen | Where-Object { $_.OwningProcess -in $serverProcess.Id } | Select-Object -ExpandProperty LocalPort -Unique
if (!$ports) { throw 'Desktop Analysis Services listener missing' }
foreach ($port in $ports) {
    $server = New-Object Microsoft.AnalysisServices.Tabular.Server
    $server.Connect("Data Source=localhost:$port")
    try {
        foreach ($db in $server.Databases) {
            if (!$db.Model -or !$db.Model.Tables.Find('Transactions')) { continue }
            $db.Model.RequestRefresh([Microsoft.AnalysisServices.Tabular.RefreshType]::Full)
            $null = $db.Model.SaveChanges()
            Write-Output 'Power BI import tables fully refreshed'
            exit 0
        }
    } finally { $server.Disconnect() }
}
throw 'Pocket Ledger import model was not found'
