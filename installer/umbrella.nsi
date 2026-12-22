!ifndef APP_EXE
  !error "APP_EXE must point to the built umbrella.exe"
!endif
!ifndef OUTPUT
  !define OUTPUT "Umbrella-Setup-x64.exe"
!endif

Unicode true
Name "Umbrella"
OutFile "${OUTPUT}"
InstallDir "$PROGRAMFILES64\Umbrella"
RequestExecutionLevel admin
SetCompressor /SOLID lzma

Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles

Section "Umbrella"
  SetShellVarContext all
  SetRegView 64
  SetOutPath "$INSTDIR"
  File "${APP_EXE}"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateDirectory "$SMPROGRAMS\Umbrella"
  CreateShortcut "$SMPROGRAMS\Umbrella\Umbrella.lnk" "$INSTDIR\umbrella.exe"
  CreateShortcut "$DESKTOP\Umbrella.lnk" "$INSTDIR\umbrella.exe"

  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Umbrella" "DisplayName" "Umbrella"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Umbrella" "DisplayVersion" "0.1.0"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Umbrella" "Publisher" "Umbrella"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Umbrella" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

Section "Uninstall"
  SetShellVarContext all
  SetRegView 64
  Delete "$SMPROGRAMS\Umbrella\Umbrella.lnk"
  RMDir "$SMPROGRAMS\Umbrella"
  Delete "$DESKTOP\Umbrella.lnk"
  Delete "$INSTDIR\umbrella.exe"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Umbrella"
SectionEnd
