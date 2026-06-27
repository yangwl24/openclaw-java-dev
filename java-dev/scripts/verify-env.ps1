param(
    [string]$ProjectRoot = "."
)

$ProjectRoot = Resolve-Path $ProjectRoot
Set-Location $ProjectRoot

Write-Host "=== Java Dev Environment Check ===" -ForegroundColor Cyan

function Test-Cmd($name) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Host "[OK] $name -> $($cmd.Source)" -ForegroundColor Green
        return $true
    }
    Write-Host "[--] $name not found" -ForegroundColor Yellow
    return $false
}

Test-Cmd "java" | Out-Null
if (Test-Cmd "java") { java -version 2>&1 }

Test-Cmd "javac" | Out-Null
Test-Cmd "mvn" | Out-Null
if (Test-Cmd "mvn") { mvn -v 2>&1 | Select-Object -First 3 }

Test-Cmd "gradle" | Out-Null
if (Test-Cmd "gradle") { gradle -v 2>&1 | Select-Object -First 3 }

Write-Host ""
Write-Host "=== Project Detection ===" -ForegroundColor Cyan

if (Test-Path "pom.xml") {
    Write-Host "[OK] Maven project (pom.xml)" -ForegroundColor Green
    Select-String -Path "pom.xml" -Pattern "spring-boot" -Quiet | ForEach-Object {
        if ($_) { Write-Host "     Spring Boot detected" -ForegroundColor Green }
    }
}
elseif (Test-Path "build.gradle") -or (Test-Path "build.gradle.kts") {
    Write-Host "[OK] Gradle project" -ForegroundColor Green
}
else {
    Write-Host "[--] No pom.xml or build.gradle in $ProjectRoot" -ForegroundColor Yellow
}

if (Test-Path "src/main/java") {
    Write-Host "[OK] Standard Maven/Gradle src layout" -ForegroundColor Green
}

Write-Host ""
Write-Host "Done." -ForegroundColor Cyan
