' VBA代码：使用循环填充Excel单元格并保存到随机命名的文件
Sub FillCellsAndSave()

    Dim ws As Worksheet
    Dim i As Integer
    Dim randomFileName As String
    Dim savePath As String
    
    ' 设置工作表（这里使用当前活动工作表）
    Set ws = ActiveSheet
    
    ' 使用循环填充A列的前10个单元格
    For i = 1 To 10
        ws.Cells(i, 1).Value = "数据行 " & i
        ws.Cells(i, 2).Value = i * 10  ' B列填充对应的数值
    Next i
    
    ' 生成随机文件名（使用时间戳和随机数）
    randomFileName = "FillData_" & Format(Now, "YYYYMMDD_HHMMSS") & "_" & Int(Rnd() * 1000) & ".vba"
    
    ' 获取当前工作簿路径
    savePath = ThisWorkbook.Path & "\"
    
    ' 如果工作簿未保存，则提示用户选择保存位置
    If savePath = "\" Then
        MsgBox "请先保存工作簿！"
        Exit Sub
    End If
    
    ' 保存为新的VBA模块文件
    Application.VBE.ActiveVBProject.VBComponents("Module1").Export savePath & randomFileName
    
    MsgBox "数据已填充完成！" & vbCrLf & _
           "VBA代码已保存到：" & vbCrLf & _
           savePath & randomFileName, vbInformation, "完成"

End Sub

' 另一个示例：在多个工作表中循环填充
Sub FillMultipleSheets()

    Dim ws As Worksheet
    Dim sheetCount As Integer
    Dim i As Integer, j As Integer
    
    sheetCount = 0
    
    ' 遍历所有工作表
    For Each ws In ThisWorkbook.Worksheets
        sheetCount = sheetCount + 1
        
        ' 在每个工作表中填充数据
        For i = 1 To 5
            ws.Cells(i, 1).Value = ws.Name & " - 行 " & i
            For j = 2 To 4
                ws.Cells(i, j).Value = (i - 1) * 3 + (j - 1)
            Next j
        Next i
    Next ws
    
    MsgBox "已在 " & sheetCount & " 个工作表中填充数据！", vbInformation, "完成"

End Sub

' 主程序入口
Sub Main()
    Call FillCellsAndSave
End Sub