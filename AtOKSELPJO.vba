' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format currency columns (assuming columns D and E contain currency)
    On Error Resume Next
    ws.Columns("D:E").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Format date columns (assuming column C contains dates)
    On Error Resume Next
    ws.Columns("C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Add alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub