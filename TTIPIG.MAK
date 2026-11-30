###############################################################################
#####                 This makefile generates TTIPIG.DLL                  #####
###############################################################################
!include $(WGDEV)\src\gcrules.mak

!if $(OS) == DOS
!    if $(MODEL) == LARGE
!         error TTIPIG not supported in Large Model under DOS!
!    endif
     DLLLIB = $(DLLLIB) $(COMPILER)\lib\mathh.lib
     PRODLL = $(PRODLL) $(DOSEXT)\bc5\lib\fpdmy
!else
     PARSEOPTS = $(PARSEOPTS) -I. -DIS30
!endif

VIRDIR = .\GCVIRDAT

DEFILE =

VIRFILES = GCVIRDAT\ttipig.vir

DLLLIB =            \
     $(DLLLIB)      \
     wgserver.lib   \
     galgsbl.lib

!if $(OS) == WG2
DLLLIB = $(DLLLIB) $(BORLAND)\lib\mathh.lib ${DOSEXT}\bc4\lib\phapi.lib
MATHDLL = $(DOSEXT)\bc4\lib\fpdmy
DEFILE = $(WGLIBDIR)\mathdef.def
!endif

OBJFILES =          \
     ${TEMPDIR}\ttipig.obj     

start:              \
     $(GCBUILD)     \
     ttipig.dll

ttipig.dll:         \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) ${MATHDLL} $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|
