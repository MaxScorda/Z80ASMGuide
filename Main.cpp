// ---------------------------------------------------------------------------
// Z80ASMGuide - Main form implementation
// ---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop

#include "Main.h"
#include "Functions.h"
#include "LogTxt.h"
#include <System.IniFiles.hpp>
#include <System.SysUtils.hpp>
#include <System.IOUtils.hpp>

// ---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"
TFormMain *FormMain;

// ---------------------------------------------------------------------------
__fastcall TFormMain::TFormMain(TComponent* Owner)
	: TForm(Owner)
{
	CurrentSortField = "Instruction";
	SortAsc = true;
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::FormCreate(TObject *Sender)
{
	// assicurati che la cartella Intermediate esista
	ForceDirectories(ExtractFilePath(Application->ExeName) + "Intermediate");
	ForceDirectories(ExtractFilePath(Application->ExeName) + "Database");
	ForceDirectories(ExtractFilePath(Application->ExeName) + "Graphics");
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::FormActivate(TObject *Sender)
{
	TIniFile *ini;
	AnsiString nomefile, cs;

	LogTxt("Start Z80ASMGuide");

	nomefile = ChangeFileExt(Application->ExeName, ".ini");

	if (FileExists(nomefile)) {
		ini = new TIniFile(nomefile);
		cs = ini->ReadString("Database", "ConnectionString", "");
		Default.DbPath = ini->ReadString("Database", "DbPath", "Database\\Z80ASMGuide.mdf");
		delete ini;
	}
	else {
		// crea ini di default
		ini = new TIniFile(nomefile);
		ini->WriteString("Database", "ConnectionString",
			"Provider=SQLNCLI11;Server=(localdb)\\MSSQLLocalDB;Integrated Security=True;"
			"Initial Catalog=Z80ASMGuide;AttachDbFileName=|DataDirectory|\\Database\\Z80ASMGuide.mdf;");
		ini->WriteString("Database", "DbPath", "Database\\Z80ASMGuide.mdf");
		ini->WriteString("Paths", "Intermediate", "Intermediate");
		delete ini;
		cs = "";
	}

	// Applica la ConnectionString dell'INI (se presente), poi connetti
	if (cs != "")
		dmFunctions->ADOConnection1->ConnectionString = cs;
	dmFunctions->ConnettiDB();

	Default.DBSource = "Z80ASMGuide";
	StatusBar1->Panels->Items[1]->Text = "DB: " + Default.DBSource;

	lbTitle->Caption = "Z80 Assembler Guide";

	// popola combo ordinamento
	cbSort->Items->Clear();
	cbSort->Items->Add("Instruction (A-Z)");
	cbSort->Items->Add("Opcode");
	cbSort->Items->Add("Size");
	cbSort->Items->Add("Timing Z80");
	cbSort->Items->Add("Timing R800");
	cbSort->ItemIndex = 0;

	LoadInstructions();
	MainTimer->Enabled = true;
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::MainTimerTimer(TObject *Sender)
{
	StatusBar1->Panels->Items[2]->Text = dmFunctions->ScrollFunction(FormMain->Caption);
	StatusBar1->Panels->Items[3]->Text = FormatDateTime("dd mmmm yyyy - h':'nn':'ss", Now());
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::BitBtnCloseClick(TObject *Sender)
{
	dmFunctions->DisconnettiDB();
	Close();
}

// ---------------------------------------------------------------------------
void TFormMain::LoadInstructions(AnsiString filter)
{
	AnsiString sql;

	if (!dmFunctions->verificaConnessioneDB()) {
		StatusBar1->Panels->Items[0]->Text = "DB non connesso";
		return;
	}

	sql = "SELECT Id, Instruction, Opcode, Size, "
		  "TimingZ80, TimingZ80M1, TimingR800, TimingR800Wait, "
		  "Description, UsageExamples, Category "
		  "FROM dbo.Instructions ";

	if (filter != "") {
		sql += "WHERE Instruction LIKE '%" + StringReplace(filter, "'", "''", TReplaceFlags() << rfReplaceAll) + "%' "
			   "OR Opcode LIKE '%" + StringReplace(filter, "'", "''", TReplaceFlags() << rfReplaceAll) + "%' "
			   "OR Description LIKE '%" + StringReplace(filter, "'", "''", TReplaceFlags() << rfReplaceAll) + "%' ";
	}

	sql += "ORDER BY " + CurrentSortField;
	if (!SortAsc)
		sql += " DESC";

	try {
		dmFunctions->QueryInstructions->Close();
		dmFunctions->QueryInstructions->SQL->Text = sql;
		dmFunctions->QueryInstructions->Open();

		DataSource1->DataSet = dmFunctions->QueryInstructions;
		DBGrid1->DataSource = DataSource1;

		StatusBar1->Panels->Items[0]->Text =
			Format("Istruzioni: %d", ARRAYOFCONST((dmFunctions->QueryInstructions->RecordCount)));
	}
	catch (Exception &e) {
		LogTxt("Errore LoadInstructions: %s", e.Message.c_str());
		ShowMessage("Errore caricamento istruzioni:\n" + e.Message);
	}
}

// ---------------------------------------------------------------------------
void TFormMain::ShowCurrentRecord()
{
	TADOQuery *q = dmFunctions->QueryInstructions;
	AnsiString desc, uso, cat;

	reDescription->Clear();
	reUsage->Clear();

	if (!q->Active || q->IsEmpty())
		return;

	try {
		desc = q->FieldByName("Description")->AsString.Trim();
		uso = q->FieldByName("UsageExamples")->AsString.Trim();
		try { cat = q->FieldByName("Category")->AsString.Trim(); } catch (...) { cat = ""; }

		dmFunctions->FormatOut(reDescription, q->FieldByName("Instruction")->AsString + "\r\n", true, 12, clNavy);
		if (cat != "")
			dmFunctions->FormatOut(reDescription, "Categoria: " + cat + "\r\n", false, 10, clGray);
		dmFunctions->FormatOut(reDescription, "\r\n", false, 10, 0);

		dmFunctions->FormatOut(reDescription, "Opcode:  " + q->FieldByName("Opcode")->AsString + "\r\n", true, 10, 0);
		dmFunctions->FormatOut(reDescription, "Size:    " + q->FieldByName("Size")->AsString + " byte(s)\r\n", false, 10, 0);
		dmFunctions->FormatOut(reDescription, "Timing:\r\n", true, 10, 0);
		dmFunctions->FormatOut(reDescription,
			"  Z80      = " + q->FieldByName("TimingZ80")->AsString + " T\r\n"
			"  Z80+M1   = " + q->FieldByName("TimingZ80M1")->AsString + " T\r\n"
			"  R800     = " + q->FieldByName("TimingR800")->AsString + " T\r\n"
			"  R800+w   = " + q->FieldByName("TimingR800Wait")->AsString + " T\r\n\r\n", false, 10, 0);

		dmFunctions->FormatOut(reDescription, "Descrizione\r\n", true, 11, clNavy);
		if (desc == "")
			desc = "Nessuna descrizione dettagliata in archivio per questa variante.";
		dmFunctions->FormatOut(reDescription, desc + "\r\n", false, 10, 0);

		dmFunctions->FormatOut(reUsage, "Uso ed esempi\r\n\r\n", true, 11, clMaroon);
		if (uso == "")
			uso = q->FieldByName("Instruction")->AsString +
				  "\r\n\r\n(Esempio non presente: usa la sintassi mostrata in Opcode.)";
		dmFunctions->FormatOut(reUsage, uso + "\r\n", false, 10, 0);

		dmFunctions->FormatOut(reUsage, "\r\nNote timing\r\n", true, 10, clMaroon);
		dmFunctions->FormatOut(reUsage,
			"Valori tipo 17/10 = cicli se condizione vera / se falsa.\r\n"
			"M1 = ciclo di fetch opcode aggiuntivo tipico Z80.\r\n"
			"R800 = processore MSX turbo (timing diversi).\r\n", false, 9, 0);
	}
	catch (Exception &e) {
		LogTxt("Errore ShowCurrentRecord: %s", e.Message.c_str());
	}
}

void __fastcall TFormMain::DBGrid1CellClick(TColumn *Column)
{
	ShowCurrentRecord();
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::DataSource1DataChange(TObject *Sender, TField *Field)
{
	ShowCurrentRecord();
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::DBGrid1TitleClick(TColumn *Column)
{
	AnsiString field = Column->FieldName;
	if (field == CurrentSortField)
		SortAsc = !SortAsc;
	else {
		CurrentSortField = field;
		SortAsc = true;
	}
	ApplySort();
}

// ---------------------------------------------------------------------------
void TFormMain::ApplySort()
{
	LoadInstructions(edSearch->Text.Trim());
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::cbSortChange(TObject *Sender)
{
	switch (cbSort->ItemIndex) {
	case 0: CurrentSortField = "Instruction"; break;
	case 1: CurrentSortField = "Opcode"; break;
	case 2: CurrentSortField = "Size"; break;
	case 3: CurrentSortField = "TimingZ80"; break;
	case 4: CurrentSortField = "TimingR800"; break;
	default: CurrentSortField = "Instruction";
	}
	SortAsc = true;
	ApplySort();
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btSearchClick(TObject *Sender)
{
	LoadInstructions(edSearch->Text.Trim());
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btClearClick(TObject *Sender)
{
	edSearch->Text = "";
	LoadInstructions();
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btRefreshClick(TObject *Sender)
{
	dmFunctions->DisconnettiDB();
	dmFunctions->ConnettiDB();
	LoadInstructions(edSearch->Text.Trim());
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::edSearchKeyPress(TObject *Sender, System::WideChar &Key)
{
	if (Key == VK_RETURN) {
		Key = 0;
		btSearchClick(Sender);
	}
}
// ---------------------------------------------------------------------------
