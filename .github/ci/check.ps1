param([string]$Refs, [string]$Source, [string]$OutDir, [string]$Define = "", [string]$Skip = "", [string]$LangVersion = "7.3")
# FreeFlite, MIT licence, as the plugin.
# Type-checks a plugin against every .NET assembly in the folders given (separated by ";"; on a name clash the later folder wins),
# with the .NET SDK's own C# compiler. Exits with the compiler's code.
Add-Type -AssemblyName System.Reflection.Metadata
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$sdk = (& dotnet --list-sdks | Select-Object -Last 1) -replace '^(\S+) \[(.*)\]$', '$2/$1'
$csc = Join-Path $sdk "Roslyn/bincore/csc.dll"
$byName = [ordered]@{}
foreach ($dir in ($Refs -split ";")) { Get-ChildItem $dir -Filter *.dll | ForEach-Object { if (($Skip -split ";") -notcontains $_.Name) { $byName[$_.Name] = $_.FullName } } }
$assemblies = @($byName.Values | ForEach-Object { $_ }) | Where-Object {
    $fs = [IO.File]::OpenRead($_)
    try { $pe = [System.Reflection.PortableExecutable.PEReader]::new($fs); $pe.HasMetadata -and ([System.Reflection.Metadata.PEReaderExtensions]::GetMetadataReader($pe)).IsAssembly }
    catch { $false } finally { $fs.Dispose() }
}
$rsp = Join-Path $OutDir "check.rsp"
$opts = @("-nostdlib+", "-target:library", "-langversion:$LangVersion", "-nologo", "-warn:0", "-out:`"$(Join-Path $OutDir 'check.dll')`"")
if ($Define) { $opts += "-define:$Define" }
$opts + ($assemblies | ForEach-Object { "-r:`"$_`"" }) + "`"$Source`"" | Set-Content $rsp
"$(Split-Path -Leaf $Source) against $(@($assemblies).Count) assemblies"
& dotnet $csc "-noconfig" "@$rsp"
exit $LASTEXITCODE
