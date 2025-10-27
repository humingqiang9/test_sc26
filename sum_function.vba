' Function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function that accepts a range address as a string
Function SumRange(rangeAddress As String) As Double
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    On Error GoTo ErrorHandler
    
    ' Convert the string address to a Range object
    Set rng = Range(rangeAddress)
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumRange = total
    Exit Function
    
ErrorHandler:
    SumRange = CVErr(xlErrValue) ' Return an error value if the range is invalid
End Function