// ---------------------------------------------------------------------------
// Z80ASMGuide - Help program for Z80 Assembler
// Embarcadero C++Builder XE7 style (based on EsportaAudio)
// ---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
#include <tchar.h>
// ---------------------------------------------------------------------------
USEFORM("Main.cpp", FormMain);
USEFORM("Functions.cpp", dmFunctions); /* TDataModule: File Type */
// ---------------------------------------------------------------------------
int WINAPI _tWinMain(HINSTANCE, HINSTANCE, LPTSTR, int)
{
	try
	{
		Application->Initialize();
		Application->MainFormOnTaskBar = true;
		Application->Title = "Z80ASMGuide";
		Application->CreateForm(__classid(TdmFunctions), &dmFunctions);
		Application->CreateForm(__classid(TFormMain), &FormMain);
		Application->Run();
	}
	catch (Exception &exception)
	{
		Application->ShowException(&exception);
	}
	catch (...)
	{
		try
		{
			throw Exception("");
		}
		catch (Exception &exception)
		{
			Application->ShowException(&exception);
		}
	}
	return 0;
}
// ---------------------------------------------------------------------------
