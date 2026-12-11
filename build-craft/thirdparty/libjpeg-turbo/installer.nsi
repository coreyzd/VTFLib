!include x64.nsh
Name "VTFLib SDK for Visual C++ 64-bit"
OutFile "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}VTFLib-2.1.5.1-vc64.exe"
InstallDir "C:\Program Files (x86)\VTFLib"

SetCompressor bzip2

Page directory
Page instfiles

UninstPage uninstConfirm
UninstPage instfiles

Section "VTFLib SDK for Visual C++ 64-bit (required)"
!ifdef WIN64
	${If} ${RunningX64}
	${DisableX64FSRedirection}
	${Endif}
!endif
	SectionIn RO
!ifdef GCC
	IfFileExists $SYSDIR/libturbojpeg.dll exists 0
!else
	IfFileExists $SYSDIR/turbojpeg.dll exists 0
!endif
	goto notexists
	exists:
!ifdef GCC
	MessageBox MB_OK "An existing version of the VTFLib SDK for Visual C++ 64-bit is already installed.  Please uninstall it first."
!else
	MessageBox MB_OK "An existing version of the VTFLib SDK for Visual C++ 64-bit or the TurboJPEG SDK is already installed.  Please uninstall it first."
!endif
	quit

	notexists:
	SetOutPath $SYSDIR
!ifdef GCC
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libturbojpeg.dll"
!else
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}turbojpeg.dll"
!endif
	SetOutPath $INSTDIR\bin
!ifdef GCC
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libturbojpeg.dll"
!else
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}turbojpeg.dll"
!endif
!ifdef GCC
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libjpeg-62.dll"
!else
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}jpeg62.dll"
!endif
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}cjpeg.exe"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}djpeg.exe"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}jpegtran.exe"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}tjbench.exe"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}rdjpgcom.exe"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}wrjpgcom.exe"
	SetOutPath $INSTDIR\lib
!ifdef GCC
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libturbojpeg.dll.a"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libturbojpeg.a"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libjpeg.dll.a"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\libjpeg.a"
!else
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}turbojpeg.lib"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}turbojpeg-static.lib"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}jpeg.lib"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\${BUILDDIR}jpeg-static.lib"
!endif
	SetOutPath $INSTDIR\lib\pkgconfig
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\pkgscripts\libjpeg.pc"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\pkgscripts\libturbojpeg.pc"
	SetOutPath $INSTDIR\lib\cmake\VTFLib
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\pkgscripts\VTFLibConfig.cmake"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\pkgscripts\VTFLibConfigVersion.cmake"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\win\VTFLibTargets.cmake"
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\win\VTFLibTargets-release.cmake"
!ifdef JAVA
	SetOutPath $INSTDIR\classes
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\java\turbojpeg.jar"
!endif
	SetOutPath $INSTDIR\include
	File "C:/Users/corey.holt/Projects/VTFLib/build-craft/thirdparty/libjpeg-turbo\jconfig.h"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\jerror.h"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\jmorecfg.h"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\jpeglib.h"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\turbojpeg.h"
	SetOutPath $INSTDIR\doc
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\README.ijg"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\README.md"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\LICENSE.md"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\example.txt"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\libjpeg.txt"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\structure.txt"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\usage.txt"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\wizard.txt"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\tjexample.c"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\java\TJExample.java"
!ifdef GCC
	SetOutPath $INSTDIR\man\man1
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\cjpeg.1"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\djpeg.1"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\jpegtran.1"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\rdjpgcom.1"
	File "C:/Users/corey.holt/Projects/VTFLib/thirdparty/libjpeg-turbo\wrjpgcom.1"
!endif

	WriteRegStr HKLM "SOFTWARE\VTFLib64 2.1.5.1" "Install_Dir" "$INSTDIR"

	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VTFLib64 2.1.5.1" "DisplayName" "VTFLib SDK v2.1.5.1 for Visual C++ 64-bit"
	WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VTFLib64 2.1.5.1" "UninstallString" '"$INSTDIR\uninstall_2.1.5.1.exe"'
	WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VTFLib64 2.1.5.1" "NoModify" 1
	WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VTFLib64 2.1.5.1" "NoRepair" 1
	WriteUninstaller "uninstall_2.1.5.1.exe"
SectionEnd

Section "Uninstall"
!ifdef WIN64
	${If} ${RunningX64}
	${DisableX64FSRedirection}
	${Endif}
!endif

	SetShellVarContext all

	DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VTFLib64 2.1.5.1"
	DeleteRegKey HKLM "SOFTWARE\VTFLib64 2.1.5.1"

!ifdef GCC
	Delete $INSTDIR\bin\libjpeg-62.dll
	Delete $INSTDIR\bin\libturbojpeg.dll
	Delete $SYSDIR\libturbojpeg.dll
	Delete $INSTDIR\lib\libturbojpeg.dll.a
	Delete $INSTDIR\lib\libturbojpeg.a
	Delete $INSTDIR\lib\libjpeg.dll.a
	Delete $INSTDIR\lib\libjpeg.a
!else
	Delete $INSTDIR\bin\jpeg62.dll
	Delete $INSTDIR\bin\turbojpeg.dll
	Delete $SYSDIR\turbojpeg.dll
	Delete $INSTDIR\lib\jpeg.lib
	Delete $INSTDIR\lib\jpeg-static.lib
	Delete $INSTDIR\lib\turbojpeg.lib
	Delete $INSTDIR\lib\turbojpeg-static.lib
!endif
	Delete $INSTDIR\lib\pkgconfig\libjpeg.pc
	Delete $INSTDIR\lib\pkgconfig\libturbojpeg.pc
	Delete $INSTDIR\lib\cmake\VTFLib\VTFLibConfig.cmake
	Delete $INSTDIR\lib\cmake\VTFLib\VTFLibConfigVersion.cmake
	Delete $INSTDIR\lib\cmake\VTFLib\VTFLibTargets.cmake
	Delete $INSTDIR\lib\cmake\VTFLib\VTFLibTargets-release.cmake
!ifdef JAVA
	Delete $INSTDIR\classes\turbojpeg.jar
!endif
	Delete $INSTDIR\bin\cjpeg.exe
	Delete $INSTDIR\bin\djpeg.exe
	Delete $INSTDIR\bin\jpegtran.exe
	Delete $INSTDIR\bin\tjbench.exe
	Delete $INSTDIR\bin\rdjpgcom.exe
	Delete $INSTDIR\bin\wrjpgcom.exe
	Delete $INSTDIR\include\jconfig.h
	Delete $INSTDIR\include\jerror.h
	Delete $INSTDIR\include\jmorecfg.h
	Delete $INSTDIR\include\jpeglib.h
	Delete $INSTDIR\include\turbojpeg.h
	Delete $INSTDIR\uninstall_2.1.5.1.exe
	Delete $INSTDIR\doc\README.ijg
	Delete $INSTDIR\doc\README.md
	Delete $INSTDIR\doc\LICENSE.md
	Delete $INSTDIR\doc\example.txt
	Delete $INSTDIR\doc\libjpeg.txt
	Delete $INSTDIR\doc\structure.txt
	Delete $INSTDIR\doc\usage.txt
	Delete $INSTDIR\doc\wizard.txt
	Delete $INSTDIR\doc\tjexample.c
	Delete $INSTDIR\doc\TJExample.java
!ifdef GCC
	Delete $INSTDIR\man\man1\cjpeg.1
	Delete $INSTDIR\man\man1\djpeg.1
	Delete $INSTDIR\man\man1\jpegtran.1
	Delete $INSTDIR\man\man1\rdjpgcom.1
	Delete $INSTDIR\man\man1\wrjpgcom.1
!endif

	RMDir "$INSTDIR\include"
	RMDir "$INSTDIR\lib\pkgconfig"
	RMDir "$INSTDIR\lib\cmake\VTFLib"
	RMDir "$INSTDIR\lib\cmake"
	RMDir "$INSTDIR\lib"
	RMDir "$INSTDIR\doc"
!ifdef GCC
	RMDir "$INSTDIR\man\man1"
	RMDir "$INSTDIR\man"
!endif
!ifdef JAVA
	RMDir "$INSTDIR\classes"
!endif
	RMDir "$INSTDIR\bin"
	RMDir "$INSTDIR"

SectionEnd
