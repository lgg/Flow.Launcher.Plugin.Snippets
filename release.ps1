$ErrorActionPreference = 'Stop'
dotnet publish Flow.Launcher.Plugin.Snippets -c Release -r win-x64 --no-self-contained
if ($LASTEXITCODE -ne 0) { throw 'Plugin publish failed' }
$publishDir = 'Flow.Launcher.Plugin.Snippets/bin/Release/win-x64/publish'
Compress-Archive -Path "$publishDir/*" -DestinationPath 'Flow.Launcher.Plugin.Snippets/bin/Snippets.zip' -Force
