import random
import string
import os
from pathlib import Path

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def create_vba_macro():
    """Create the VBA macro content"""
    vba_content = """' VBA Macro to format an Excel sheet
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
End Sub"""
    return vba_content

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Get the VBA macro content
    vba_content = create_vba_macro()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")

if __name__ == "__main__":
    main()