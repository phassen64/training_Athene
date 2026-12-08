#   run me via FileExplorer
$sCmd = '.\job_urlSearcher.ps1 -o_perform -p_iDelay 60'
Invoke-Expression $sCmd

$dObj = "$env:UserProfile$env:v_USR_scratch_relPath"
$fNam = 'url.log'
$pObj = "$dObj\$fNam"

#   overwrite existing file
Write-Host "copying $pObj to current dir"
if (Test-Path $pObj) {
    Copy-Item -Path $pObj -Destination "." -Force
}
