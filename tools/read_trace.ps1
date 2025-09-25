param(
  [string]$zipPath = 'test-results\\purchase-requisition-autog-03eff-UR-then-Project-PH00039-001-chrome\\trace.zip'
)

Add-Type -AssemblyName System.IO.Compression.FileSystem
if(-not (Test-Path $zipPath)){
  Write-Error "zip not found: $zipPath"
  exit 2
}
$z=[System.IO.Compression.ZipFile]::OpenRead($zipPath)
$z.Entries | ForEach-Object { Write-Output $_.FullName }
$traceEntry = $z.Entries | Where-Object { $_.FullName -like '*.trace' -or $_.FullName -like '*trace.json*' -or $_.FullName -like '*trace*' } | Select-Object -First 1
if(-not $traceEntry){ Write-Output 'No trace-like entry found'; $z.Dispose(); exit 0 }
Write-Output '--- Showing lines 206-212 of:'
Write-Output $traceEntry.FullName
$sr = New-Object System.IO.StreamReader($traceEntry.Open())
for($i=1; $i -le 212 -and -not $sr.EndOfStream; $i++){
  $line = $sr.ReadLine()
  if($i -ge 206 -and $i -le 212){ Write-Output $line }
}
$sr.Close()
$z.Dispose()
