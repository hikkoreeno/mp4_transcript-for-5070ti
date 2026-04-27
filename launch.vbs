Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")
strPath = objFSO.GetParentFolderName(WScript.ScriptFullName)
objShell.CurrentDirectory = strPath
strPython = "C:\Users\hikko\AppData\Local\Programs\Python\Python313\pythonw.exe"
strScript = strPath & "\main_gui.py"
objShell.Run """" & strPython & """ """ & strScript & """", 0, False
