// ---------------------------------------------------------------------------
// Z80ASMGuide - DataModule (ADO + utility)
// Stile EsportaAudio
// ---------------------------------------------------------------------------

#ifndef FunctionsH
#define FunctionsH
// ---------------------------------------------------------------------------
#include <System.Classes.hpp>
#include <Data.DB.hpp>
#include <Data.Win.ADODB.hpp>
#include <Vcl.ComCtrls.hpp>

// ---------------------------------------------------------------------------
class TdmFunctions : public TDataModule
{
__published: // IDE-managed Components
	TADOConnection *ADOConnection1;
	TADOQuery *QueryInstructions;
	TADOQuery *QueryAux;

private: // User declarations
public: // User declarations
	__fastcall TdmFunctions(TComponent* Owner);

	void ConnettiDB();
	void DisconnettiDB();
	int  verificaConnessioneDB();
	AnsiString nomeDB(AnsiString strsql);
	AnsiString ScrollFunction(AnsiString istring);
	void FormatOut(TRichEdit * tred, AnsiString valore, bool bbold = false, int fontsize = 10, int color = 0);
	AnsiString PadS(AnsiString strt, int lenp, AnsiString padc);
	AnsiString PadR(AnsiString strt, int lenp, AnsiString padc);
	AnsiString GetExePath();
	AnsiString GetDbFilePath();
};

// ---------------------------------------------------------------------------
extern PACKAGE TdmFunctions *dmFunctions;
// ---------------------------------------------------------------------------
#endif
