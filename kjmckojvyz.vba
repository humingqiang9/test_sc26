' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If ws.UsedRange.Columns.Count >= 1 Then
        ws.Columns(1).HorizontalAlignment = xlLeft
    End If
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any numeric columns with commas for thousands separator
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value > 999 Then
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Adjust row heights for better readability
    ws.Rows.RowHeight = 15
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub