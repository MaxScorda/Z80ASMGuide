// ---------------------------------------------------------------------------
// Z80ASMGuide - DataModule implementation
// ---------------------------------------------------------------------------
#pragma hdrstop
#include <vcl.h>
#include "Functions.h"
#include "Main.h"
#include "LogTxt.h"
#include <stdio.h>
#include <System.SysUtils.hpp>
#include <System.IOUtils.hpp>

// ---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma classgroup "Vcl.Controls.TControl"
#pragma resource "*.dfm"

TdmFunctions *dmFunctions;

// ---------------------------------------------------------------------------
__fastcall TdmFunctions::TdmFunctions(TComponent* Owner)
	: TDataModule(Owner)
{
}
// ---------------------------------------------------------------------------

AnsiString TdmFunctions::GetExePath()
{
	return ExtractFilePath(Application->ExeName);
}

AnsiString TdmFunctions::GetDbFilePath()
{
	return GetExePath() + "Database\\Z80ASMGuide.mdf";
}

void TdmFunctions::ConnettiDB()
{
	// Priorita':
	// 1) ConnectionString gia' impostata (da INI via Main)
	// 2) elenco provider di default con Initial Catalog=Z80ASMGuide
	AnsiString lastErr = "";
	bool ok = false;
	AnsiString fromIni = ADOConnection1->ConnectionString.Trim();

	AnsiString providers[4];
	int nProv = 0;
	if (fromIni != "") {
		providers[nProv++] = fromIni;
	}
	providers[nProv++] =
		"Provider=SQLNCLI11;Server=(localdb)\\MSSQLLocalDB;"
		"Integrated Security=True;Initial Catalog=Z80ASMGuide;";
	providers[nProv++] =
		"Provider=SQLNCLI11.1;Server=(localdb)\\MSSQLLocalDB;"
		"Integrated Security=True;Initial Catalog=Z80ASMGuide;";
	providers[nProv++] =
		"Provider=SQLOLEDB;Data Source=(localdb)\\MSSQLLocalDB;"
		"Integrated Security=SSPI;Initial Catalog=Z80ASMGuide;";

	try {
		if (ADOConnection1->Connected)
			ADOConnection1->Close();
		ADOConnection1->LoginPrompt = false;
		ADOConnection1->ConnectionTimeout = 15;

		for (int i = 0; i < nProv; i++) {
			try {
				ADOConnection1->ConnectionString = providers[i];
				ADOConnection1->Open();
				ok = true;
				LogTxt("DB connesso (tentativo %d)", i);
				break;
			}
			catch (Exception &e) {
				lastErr = e.Message;
				LogTxt("Tentativo %d fallito: %s", i, e.Message.c_str());
				try { ADOConnection1->Close(); } catch (...) {}
			}
		}

		if (!ok) {
			ShowMessage(
				"Connessione a Z80ASMGuide fallita.\n\n"
				"Ultimo errore:\n" + lastErr +
				"\n\nModifica la riga ConnectionString in Z80ASMGuide.ini\n"
				"(stessa cartella dell'exe) e riavvia.\n\n"
				"Esempio funzionante:\n"
				"Provider=SQLNCLI11;Server=(localdb)\\MSSQLLocalDB;"
				"Integrated Security=True;Initial Catalog=Z80ASMGuide;");
			return;
		}

		QueryAux->Close();
		QueryAux->SQL->Text = "SELECT COUNT(*) AS Cnt FROM dbo.Instructions";
		QueryAux->Open();
		int n = QueryAux->FieldByName("Cnt")->AsInteger;
		QueryAux->Close();
		LogTxt("Istruzioni in tabella: %d", n);
		if (n == 0) {
			ShowMessage("Connesso ma tabella Instructions vuota.\n"
						"Riesegui CreateZ80ASMGuide.sql");
		}
	}
	catch (Exception &e) {
		LogTxt("Errore ConnettiDB: %s", e.Message.c_str());
		ShowMessage("Errore DB:\n" + e.Message);
	}
}

void TdmFunctions::DisconnettiDB()
{
	try {
		if (ADOConnection1->Connected)
			ADOConnection1->Close();
	}
	catch (...) {}
}

int TdmFunctions::verificaConnessioneDB()
{
	try {
		return ADOConnection1->Connected ? 1 : 0;
	}
	catch (...) {
		return 0;
	}
}

AnsiString TdmFunctions::nomeDB(AnsiString strsql)
{
	// estrae Initial Catalog se presente
	int p = AnsiPos("Catalog=", strsql);
	if (p > 0) {
		AnsiString s = strsql.SubString(p + 8, 200);
		int p2 = AnsiPos(";", s);
		if (p2 > 0) s = s.SubString(1, p2 - 1);
		return s;
	}
	return "Z80ASMGuide";
}

AnsiString TdmFunctions::ScrollFunction(AnsiString istring)
{
	// semplice marquee per statusbar (stile EsportaAudio)
	static int pos = 0;
	AnsiString s = "  " + istring + "  ***  Z80 Assembler Guide  ***  ";
	if (pos >= s.Length()) pos = 0;
	AnsiString r = s.SubString(pos + 1, 40);
	if (r.Length() < 40)
		r += s.SubString(1, 40 - r.Length());
	pos++;
	return r;
}

void TdmFunctions::FormatOut(TRichEdit * tred, AnsiString valore, bool bbold, int fontsize, int color)
{
	if (!tred) return;
	tred->SelStart = tred->Text.Length();
	tred->SelLength = 0;
	tred->SelAttributes->Style = bbold ? TFontStyles() << fsBold : TFontStyles();
	tred->SelAttributes->Size = fontsize;
	if (color != 0)
		tred->SelAttributes->Color = (TColor)color;
	tred->SelText = valore;
}

AnsiString TdmFunctions::PadS(AnsiString strt, int lenp, AnsiString padc)
{
	while (strt.Length() < lenp)
		strt = padc + strt;
	return strt;
}

AnsiString TdmFunctions::PadR(AnsiString strt, int lenp, AnsiString padc)
{
	while (strt.Length() < lenp)
		strt = strt + padc;
	return strt;
}
// ---------------------------------------------------------------------------
