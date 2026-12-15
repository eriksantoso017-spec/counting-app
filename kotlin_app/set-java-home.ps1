# Script to set JAVA_HOME for Android Studio JDK
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
Write-Host "JAVA_HOME set to: $env:JAVA_HOME"
Write-Host "Java version:"
& "$env:JAVA_HOME\bin\java.exe" -version




