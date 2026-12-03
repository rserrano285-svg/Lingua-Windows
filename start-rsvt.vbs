' RS Video Translator - arranca sin mostrar ninguna ventana de PowerShell.
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
folder = Left(WScript.ScriptFullName, InStrRev(WScript.ScriptFullName, "\"))
script = folder & "start-rsvt.ps1"
If Not fso.FileExists(script) Then
  script = sh.CurrentDirectory & "\start-rsvt.ps1"
End If
cmd = "powershell.exe -NoProfile -NoLogo -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & script & """"
sh.Run cmd, 0, False
