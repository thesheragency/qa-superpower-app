$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

$workbook = $excel.Workbooks.Open("C:\Users\benja\OneDrive\Desktop\_______\AI\QA superpower App\Data\[Freezo] QA Checklist.xlsx")

# ===== DESIGNER QA FULL DUMP =====
$sheet = $workbook.Sheets.Item("Designer QA")
$rows = $sheet.UsedRange.Rows.Count
$cols = $sheet.UsedRange.Columns.Count

Write-Host "=== DESIGNER QA HEADERS (row 3) ==="
$headerLine = ""
for ($c = 1; $c -le [Math]::Min($cols, 8); $c++) {
    $headerLine += "COL${c}=" + $sheet.Cells.Item(3, $c).Text + " | "
}
Write-Host $headerLine

Write-Host ""
Write-Host "=== DESIGNER QA DATA (rows 4 to $rows) ==="
for ($r = 4; $r -le $rows; $r++) {
    $page = $sheet.Cells.Item($r, 1).Text
    $screenshot = $sheet.Cells.Item($r, 2).Text
    $problem = $sheet.Cells.Item($r, 3).Text
    $mgrNotes = $sheet.Cells.Item($r, 4).Text
    $status = $sheet.Cells.Item($r, 5).Text
    $devNotes = $sheet.Cells.Item($r, 6).Text
    
    # Only output rows with actual content
    if ($page -ne "" -or $problem -ne "" -or $screenshot -ne "") {
        Write-Host "R${r}>> PAGE=$page | SCREENSHOT=$screenshot | PROBLEM=$problem | MGR=$mgrNotes | STATUS=$status | DEV=$devNotes"
    }
}

# ===== CONTENT QA FULL DUMP =====
Write-Host ""
Write-Host "=== CONTENT QA HEADERS (row 2) ==="
$cqSheet = $workbook.Sheets.Item("CONTENT QA")
$cqRows = $cqSheet.UsedRange.Rows.Count
$cqCols = [Math]::Min($cqSheet.UsedRange.Columns.Count, 8)

$cqHeader = ""
for ($c = 1; $c -le $cqCols; $c++) {
    $cqHeader += "COL${c}=" + $cqSheet.Cells.Item(2, $c).Text + " | "
}
Write-Host $cqHeader

Write-Host ""
Write-Host "=== CONTENT QA DATA ==="
for ($r = 3; $r -le $cqRows; $r++) {
    $pageName = $cqSheet.Cells.Item($r, 1).Text
    $pageUrl = $cqSheet.Cells.Item($r, 2).Text
    $issue = $cqSheet.Cells.Item($r, 3).Text
    $cqStatus = $cqSheet.Cells.Item($r, 4).Text
    $qaComments = $cqSheet.Cells.Item($r, 5).Text
    $contentComments = $cqSheet.Cells.Item($r, 6).Text
    $designerComments = $cqSheet.Cells.Item($r, 7).Text
    $devComments = $cqSheet.Cells.Item($r, 8).Text
    
    if ($pageName -ne "" -or $issue -ne "") {
        Write-Host "R${r}>> PAGE=$pageName | URL=$pageUrl | ISSUE=$issue | STATUS=$cqStatus | QA=$qaComments | CONTENT=$contentComments | DESIGNER=$designerComments | DEV=$devComments"
    }
}

# ===== SUMMARY =====
Write-Host ""
Write-Host "=== SUMMARY PAGE ==="
$sumSheet = $workbook.Sheets.Item("Summary Page")
$sumRows = $sumSheet.UsedRange.Rows.Count
for ($r = 1; $r -le [Math]::Min($sumRows, 20); $r++) {
    $line = "R${r}>> "
    for ($c = 1; $c -le 6; $c++) {
        $line += $sumSheet.Cells.Item($r, $c).Text + " | "
    }
    Write-Host $line
}

# ===== STATUS =====
Write-Host ""
Write-Host "=== STATUS ==="
$statSheet = $workbook.Sheets.Item("STATUS")
$statRows = $statSheet.UsedRange.Rows.Count
for ($r = 1; $r -le [Math]::Min($statRows, 15); $r++) {
    $line = "R${r}>> "
    for ($c = 1; $c -le 3; $c++) {
        $line += $statSheet.Cells.Item($r, $c).Text + " | "
    }
    Write-Host $line
}

$workbook.Close($false)
$excel.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
