//---------------------------------------------------------------------------
// Z80ASMGuide - Log helper (stile EsportaAudio)
//---------------------------------------------------------------------------
#pragma hdrstop
#include <vcl.h>
#include <stdio.h>
#include <stdarg.h>
#include <System.SysUtils.hpp>
#include "LogTxt.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)

void LogTxt(char *s, ...)
{
	FILE *f;
	va_list args;
	char buffer[2048];
	AnsiString nomefile, path;

	path = ExtractFilePath(Application->ExeName);
	nomefile = path + "Intermediate\\Z80ASMGuide.log";

	ForceDirectories(path + "Intermediate");

	f = fopen(nomefile.c_str(), "a");
	if (f) {
		va_start(args, s);
		vsnprintf(buffer, sizeof(buffer), s, args);
		va_end(args);
		fprintf(f, "%s - %s\n", FormatDateTime("yyyy-mm-dd hh:nn:ss", Now()).c_str(), buffer);
		fclose(f);
	}
}

void CancellaLogVecchi(int giorni)
{
	// placeholder - cancella log più vecchi di N giorni se necessario
}
//---------------------------------------------------------------------------
