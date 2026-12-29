if ($PSScriptRoot) { Set-Location $PSScriptRoot }
$fail = ".\liisbeth_rosenstein.out.txt"

#kustuta sisu
Remove-Item $fail -ErrorAction SilentlyContinue

#$nr:	küsimuse number
#$param: mis parameetriga tegemist (võimalikult lühidalt)
#$sisu:	väljastatav sisu
function valjasta{
	param ($nr, $param, $sisu)
	$aeg = Get-Date -Format "HH:mm:ss.fff"
	if($sisu -eq $null -or "$sisu" -eq ""){
		$sisu = "puudub"
	}
	$rida = "$nr	$aeg	${param}:	$sisu"
	Write-Output $rida
	$rida | Out-File -FilePath $fail -Append -Encoding UTF8
}

# Küsimus ja numbrid
function kysimus($nr, $pealkiri) {
    $script:nr = $nr
    $script:alam = 0
    "`nKüsimus $nr. $pealkiri" | Tee-Object -Variable rida
    $rida | Out-File -FilePath $fail -Append -Encoding UTF8
}

# küsimuse vastus alamnr arvan et nii on loetavam
function vastus($param, $sisu) {
    $script:alam++
    valjasta "$($script:nr).$($script:alam)" $param $sisu
}

$kell = [System.Diagnostics.Stopwatch]::StartNew()
valjasta 0 "ALGUS" ("Aeg: "+(Get-Date -Format "dddd MM/dd/yyyy HH:mm K")+" Teostaja: Liisbeth Rosenstein")

kysimus 1 "nimi"
$os = Get-WmiObject -Class Win32_OperatingSystem | Select-Object Caption, Version
vastus "Masina nimi" (hostname)
vastus "PowerShelli versioon" $PSVersionTable.PSVersion
vastus "Windowsi versioon" "$($os.Caption) ($($os.Version))"

kysimus 2 "võrgukonfiguratsioon"
$adapterid = Get-WmiObject -Class Win32_NetworkAdapterConfiguration |
    Where-Object { $_.IPEnabled -eq $true } |
    Select-Object Description, IPAddress, IPSubnet, DefaultIPGateway, DHCPEnabled, MACAddress |
    Sort-Object Description
foreach ($v in $adapterid) {
    vastus "Adapter" $v.Description
    vastus "IP-aadress" ($v.IPAddress -join ", ")
    vastus "Võrgumask" ($v.IPSubnet -join ", ")
    vastus "Vaikelüüs" ($v.DefaultIPGateway -join ", ")
    vastus "DHCP lubatud" $v.DHCPEnabled
    vastus "MAC-aadress" $v.MACAddress
}

kysimus 3 "protsessor ja mälu"
$cpu = Get-WmiObject -Class Win32_Processor | Select-Object Name
$arvuti = Get-WmiObject -Class Win32_ComputerSystem | Select-Object TotalPhysicalMemory
vastus "Protsessor" ($cpu.Name -join ", ")
vastus "RAM" "$([math]::Round($arvuti.TotalPhysicalMemory / 1GB, 2)) GB"

kysimus 4 "graafikakaart"
foreach ($gk in Get-WmiObject -Class Win32_VideoController | Sort-Object Name) {
    $kuupaev = ""
    if ($gk.DriverDate) { $kuupaev = $gk.ConvertToDateTime($gk.DriverDate).ToString("dd.MM.yyyy") }
    vastus "Nimi" $gk.Name
    vastus "Draiveri versioon" $gk.DriverVersion
    vastus "Draiveri kuupäev" $kuupaev
    vastus "Eraldusvõime" "$($gk.CurrentHorizontalResolution) x $($gk.CurrentVerticalResolution)"
}

kysimus 5 "kõvakettad"
$kettad = Get-Disk | Select-Object Number, PartitionStyle, Size | Sort-Object Number
foreach ($ketas in $kettad) {
    vastus "Partitsioonitabel (ketas $($ketas.Number))" $ketas.PartitionStyle
}
$kokku = ($kettad | Measure-Object -Property Size -Sum).Sum
vastus "Ketaste kogumaht" "$([math]::Round($kokku / 1GB, 2)) GB"
$c = Get-WmiObject -Class Win32_LogicalDisk |
    Where-Object { $_.DeviceID -eq "C:" } |
    Select-Object FreeSpace
vastus "Vaba ruum C: kettal" "$([math]::Round($c.FreeSpace / 1GB, 2)) GB"

kysimus 6 "PCI-siin"
# filtreerimine
$pci = Get-WmiObject -Class Win32_PnPSignedDriver |
    Where-Object { $_.DeviceID -like "PCI*" } |
    Select-Object Description, Manufacturer, DriverVersion |
    Sort-Object Description
foreach ($d in $pci) {
    vastus "Seade" "$($d.Description); tootja: $($d.Manufacturer); versioon: $($d.DriverVersion)"
}

kysimus 7 "kasutajad"
$kasutajad = Get-WmiObject -Class Win32_UserAccount |
    Select-Object Name, Description, LocalAccount, Disabled |
    Sort-Object Name
foreach ($k in $kasutajad) {
    vastus "Kasutaja" "$($k.Name); kirjeldus: $($k.Description); lokaalne: $($k.LocalAccount); keelatud: $($k.Disabled)"
}

kysimus 8 "rotsessid"
vastus "Käimasolevate protsesside arv" (Get-Process).Count

kysimus 9 "10 viimasena käivitatud protsessi"
$protsessid = Get-Process | Where-Object { $_.StartTime } |
    Sort-Object StartTime -Descending | Select-Object -First 10
foreach ($pr in $protsessid) {
    vastus "Protsess" "$($pr.ProcessName); PID: $($pr.Id); käivitatud: $($pr.StartTime.ToString('dd.MM.yyyy HH:mm:ss'))"
}

kysimus 10 "date"
vastus "Praegu" (Get-Date -Format "dd.MM.yyyy HH:mm:ss")

valjasta "*" "TEHTUD" "$($kell.ElapsedMilliseconds) ms"
