$status = @(git status -sb)
$branch = ($status[0] -split ' |\.')[1]
$clean = $status.Length -eq 1

if ($clean) {
  if ($branch -eq 'main') {
    $date = Get-Date -Format 'yyyy-MM-dd'
    git switch -c "updates-$date"
  }
}

Write-Host "GitHub Actions ..."
npx -y actions-up --style preserve --yes

Write-Host "NPM ..."
npx -y npm-check-updates -u
npm install

Write-Host "Dotnet Tools ..."
dotnet tool update --all

Write-Host "Formatting files ..."
dprint fmt
