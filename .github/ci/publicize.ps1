param([string]$Cecil, [string]$In, [string]$Out)
# FreeFlite, MIT licence, as the plugin.
# Makes every type, method and field of an assembly public, the way Carbon does in memory when it starts (and Oxide's copy of the game's
# files is), so a plugin can be checked against it. Event backing fields stay as they are: public, they'd clash with their events.
Add-Type -Path $Cecil
$resolver = New-Object Mono.Cecil.DefaultAssemblyResolver
$resolver.AddSearchDirectory((Split-Path $In))
$params = New-Object Mono.Cecil.ReaderParameters
$params.AssemblyResolver = $resolver
$module = [Mono.Cecil.ModuleDefinition]::ReadModule($In, $params)
function Open-Type($t) {
    if ($t.IsNested) { $t.IsNestedPublic = $true } else { $t.IsPublic = $true }
    $events = @{}; foreach ($e in $t.Events) { $events[$e.Name] = $true }
    foreach ($m in $t.Methods) { $m.IsPublic = $true }
    foreach ($f in $t.Fields) { if (-not $events.ContainsKey($f.Name)) { $f.IsPublic = $true } }
    foreach ($n in $t.NestedTypes) { Open-Type $n }
}
foreach ($t in $module.Types) { Open-Type $t }
$module.Write($Out)
"publicized $($module.Types.Count) types into $Out"
