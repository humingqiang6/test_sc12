import random
import string
import os

def generate_random_vba_file():
    # Define the VBA macro content
    vba_content = '''' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous
    ws.UsedRange.Borders.Weight = xlThin
    
    ' Format numbers in the sheet
    ws.UsedRange.NumberFormat = "General"
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub

' Optional: Auto-run formatting when the workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want formatting to run automatically when opening
    ' Call FormatExcelSheet
End Sub
'''
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"{random_name}.vba"
    
    # Write the content to the randomly named file
    with open(filename, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba_file()