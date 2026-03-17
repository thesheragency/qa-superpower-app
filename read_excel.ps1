$filePath = "C:\Users\benja\OneDrive\Desktop\_______\AI\QA superpower App\[Freezo] QA Checklist.xlsx"
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false
try {    
    $workbook = $excel.Workbooks.Open($filePath, 0, $true)
    foreach ($sheet in $workbook.Worksheets) {
        Write-Output "=== Sheet: $($sheet.Name) ==="
        $maxCol = $sheet.UsedRange.Columns.Count
        if ($maxCol -eq 0 -or $maxCol -eq $null) { continue }
        
        $headers = @()
        for ($i = 1; $i -le $maxCol; $i++) {
            $headers += $sheet.Cells.Item(1, $i).Text
        }
        Write-Output "Headers: $($headers -join ' | ')"
        
        $maxRow = [math]::min($sheet.UsedRange.Rows.Count, 5)
        for ($r = 2; $r -le $maxRow; $r++) {
            $rowVals = @()
            for ($c = 1; $c -le $maxCol; $c++) {
                $rowVals += $sheet.Cells.Item($r, $c).Text
            }
            Write-Output "Row ${r}: $($rowVals -join ' | ')"
        }
    }
} finally {
    $workbook.Close($false)
    $excel.Quit()
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
}
