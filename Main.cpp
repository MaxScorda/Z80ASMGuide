// ---------------------------------------------------------------------------
// Z80ASMGuide - XML, TStringGrid (no SQL Server, no Midas/ClientDataSet)
// ---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop

#include "Main.h"
#include "LogTxt.h"
#include <algorithm>

#pragma package(smart_init)
#pragma resource "*.dfm"

TFormMain *FormMain;

static const int COL_NAME = 0;
static const int COL_OPCODE = 1;
static const int COL_SIZE = 2;
static const int COL_TZ80 = 3;
static const int COL_TM1 = 4;
static const int COL_TR800 = 5;
static const int COL_TR800W = 6;
static const int COL_CAT = 7;
static const int COL_DESC = 8;

// ---------------------------------------------------------------------------
__fastcall TFormMain::TFormMain(TComponent* Owner)
	: TForm(Owner)
{
	SortCol = COL_NAME;
	SortAsc = true;
}

// ---------------------------------------------------------------------------
void TFormMain::FormatOut(TRichEdit *tred, AnsiString valore, bool bbold, int fontsize, TColor color)
{
	if (!tred) return;
	tred->SelStart = tred->Text.Length();
	tred->SelLength = 0;
	tred->SelAttributes->Style = bbold ? (TFontStyles() << fsBold) : TFontStyles();
	tred->SelAttributes->Size = fontsize;
	if ((int)color != 0)
		tred->SelAttributes->Color = color;
	tred->SelText = valore;
}

// ---------------------------------------------------------------------------
AnsiString TFormMain::XmlUnescape(AnsiString s)
{
	s = StringReplace(s, "&lt;", "<", TReplaceFlags() << rfReplaceAll);
	s = StringReplace(s, "&gt;", ">", TReplaceFlags() << rfReplaceAll);
	s = StringReplace(s, "&quot;", "\"", TReplaceFlags() << rfReplaceAll);
	s = StringReplace(s, "&amp;", "&", TReplaceFlags() << rfReplaceAll);
	return s;
}

// ---------------------------------------------------------------------------
AnsiString TFormMain::XmlTag(const AnsiString &block, const AnsiString &tag)
{
	AnsiString open = "<" + tag + ">";
	AnsiString close = "</" + tag + ">";
	int a = block.Pos(open);
	if (a <= 0) return "";
	a += open.Length();
	int b = block.Pos(close);
	if (b <= a) return "";
	return XmlUnescape(block.SubString(a, b - a).Trim());
}

// ---------------------------------------------------------------------------
bool TFormMain::LoadFromXml(AnsiString path)
{
	All.clear();
	View.clear();

	if (!FileExists(path)) {
		ShowMessage("File dati non trovato:\n" + path +
			"\n\nCopia Data\\Z80Instructions.xml accanto all'exe (cartella Data).");
		return false;
	}

	TStringList *sl = new TStringList();
	try {
		sl->LoadFromFile(path);
		AnsiString all = sl->Text;
		int n = 0;
		while (true) {
			int start = all.Pos("<Instruction>");
			if (start <= 0) break;
			AnsiString rest = all.SubString(start, all.Length() - start + 1);
			int endRel = rest.Pos("</Instruction>");
			if (endRel <= 0) break;
			AnsiString block = rest.SubString(1, endRel + 15); // len("</Instruction>")=16, -1+16
			all = rest.SubString(endRel + 16, rest.Length());

			TZ80Instr ins;
			ins.Name = XmlTag(block, "Name");
			if (ins.Name == "") continue;
			ins.Opcode = XmlTag(block, "Opcode");
			ins.Size = StrToIntDef(XmlTag(block, "Size"), 0);
			ins.TimingZ80 = XmlTag(block, "TimingZ80");
			ins.TimingZ80M1 = XmlTag(block, "TimingZ80M1");
			ins.TimingR800 = XmlTag(block, "TimingR800");
			ins.TimingR800Wait = XmlTag(block, "TimingR800Wait");
			ins.Category = XmlTag(block, "Category");
			ins.Description = XmlTag(block, "Description");
			ins.UsageExamples = XmlTag(block, "UsageExamples");
			ins.FlagsAffected = XmlTag(block, "FlagsAffected");
			All.push_back(ins);
			n++;
		}
		LogTxt("XML: %d istruzioni da %s", n, path.c_str());
	}
	__finally {
		delete sl;
	}
	return !All.empty();
}

// ---------------------------------------------------------------------------
// Parametri per comparatore (XE7: niente lambda)
static std::vector<TZ80Instr> *gSortAll = NULL;
static int gSortCol = 0;
static bool gSortAsc = true;

static int SortCmp(int ia, int ib)
{
	const TZ80Instr &a = (*gSortAll)[ia];
	const TZ80Instr &b = (*gSortAll)[ib];
	int cmp = 0;
	switch (gSortCol) {
	case COL_OPCODE: cmp = AnsiCompareText(a.Opcode, b.Opcode); break;
	case COL_SIZE:   cmp = a.Size - b.Size; break;
	case COL_TZ80:   cmp = AnsiCompareText(a.TimingZ80, b.TimingZ80); break;
	case COL_CAT:    cmp = AnsiCompareText(a.Category, b.Category); break;
	case COL_DESC:   cmp = AnsiCompareText(a.Description, b.Description); break;
	default:         cmp = AnsiCompareText(a.Name, b.Name); break;
	}
	if (gSortAsc)
		return (cmp < 0) ? -1 : (cmp > 0 ? 1 : 0);
	return (cmp > 0) ? -1 : (cmp < 0 ? 1 : 0);
}

// bubble sort semplice (pochi centinaia di elementi, niente C++11)
void TFormMain::SortView()
{
	gSortAll = &All;
	gSortCol = SortCol;
	gSortAsc = SortAsc;
	const int n = (int)View.size();
	for (int i = 0; i < n - 1; i++) {
		for (int j = 0; j < n - 1 - i; j++) {
			if (SortCmp(View[j], View[j + 1]) > 0) {
				int tmp = View[j];
				View[j] = View[j + 1];
				View[j + 1] = tmp;
			}
		}
	}
}

// ---------------------------------------------------------------------------
void TFormMain::RebuildView(AnsiString filter)
{
	View.clear();
	AnsiString f = filter.Trim().UpperCase();
	for (size_t i = 0; i < All.size(); i++) {
		if (f != "") {
			AnsiString blob =
				All[i].Name.UpperCase() + " " +
				All[i].Opcode.UpperCase() + " " +
				All[i].Category.UpperCase() + " " +
				All[i].Description.UpperCase();
			if (blob.Pos(f) <= 0)
				continue;
		}
		View.push_back((int)i);
	}
	SortView();
	FillGrid();
	StatusBar1->Panels->Items[0]->Text =
		Format("Istruzioni: %d", ARRAYOFCONST(((int)View.size())));
}

// ---------------------------------------------------------------------------
void TFormMain::FillGrid()
{
	Grid->RowCount = (View.empty() ? 1 : (int)View.size()) + 1;
	Grid->Cells[COL_NAME][0] = "Instruction";
	Grid->Cells[COL_OPCODE][0] = "Opcode";
	Grid->Cells[COL_SIZE][0] = "Size";
	Grid->Cells[COL_TZ80][0] = "T Z80";
	Grid->Cells[COL_TM1][0] = "T Z80+M1";
	Grid->Cells[COL_TR800][0] = "T R800";
	Grid->Cells[COL_TR800W][0] = "T R800+w";
	Grid->Cells[COL_CAT][0] = "Category";
	Grid->Cells[COL_DESC][0] = "Descrizione";

	for (size_t r = 0; r < View.size(); r++) {
		const TZ80Instr &ins = All[View[r]];
		int row = (int)r + 1;
		Grid->Cells[COL_NAME][row] = ins.Name;
		Grid->Cells[COL_OPCODE][row] = ins.Opcode;
		Grid->Cells[COL_SIZE][row] = IntToStr(ins.Size);
		Grid->Cells[COL_TZ80][row] = ins.TimingZ80;
		Grid->Cells[COL_TM1][row] = ins.TimingZ80M1;
		Grid->Cells[COL_TR800][row] = ins.TimingR800;
		Grid->Cells[COL_TR800W][row] = ins.TimingR800Wait;
		Grid->Cells[COL_CAT][row] = ins.Category;
		AnsiString d = ins.Description;
		if (d.Length() > 80) d = d.SubString(1, 77) + "...";
		Grid->Cells[COL_DESC][row] = d;
	}
	if (!View.empty()) {
		Grid->Row = 1;
		ShowRow(0);
	} else {
		reDescription->Clear();
		reUsage->Clear();
	}
}

// ---------------------------------------------------------------------------
void TFormMain::ShowRow(int viewIndex)
{
	reDescription->Clear();
	reUsage->Clear();
	if (viewIndex < 0 || viewIndex >= (int)View.size())
		return;

	const TZ80Instr &ins = All[View[viewIndex]];

	FormatOut(reDescription, ins.Name + "\r\n", true, 12, clNavy);
	if (ins.Category != "")
		FormatOut(reDescription, "Categoria: " + ins.Category + "\r\n", false, 10, clGray);
	FormatOut(reDescription, "\r\n", false, 10, (TColor)0);
	FormatOut(reDescription, "Opcode:  " + ins.Opcode + "\r\n", true, 10, (TColor)0);
	FormatOut(reDescription, "Size:    " + IntToStr(ins.Size) + " byte(s)\r\n", false, 10, (TColor)0);
	FormatOut(reDescription, "Timing:\r\n", true, 10, (TColor)0);
	FormatOut(reDescription,
		"  Z80      = " + ins.TimingZ80 + " T\r\n"
		"  Z80+M1   = " + ins.TimingZ80M1 + " T\r\n"
		"  R800     = " + ins.TimingR800 + " T\r\n"
		"  R800+w   = " + ins.TimingR800Wait + " T\r\n\r\n", false, 10, (TColor)0);
	FormatOut(reDescription, "Descrizione\r\n", true, 11, clNavy);
	FormatOut(reDescription,
		(ins.Description == "" ? AnsiString("Nessuna descrizione.") : ins.Description) + "\r\n",
		false, 10, (TColor)0);
	if (ins.FlagsAffected != "")
		FormatOut(reDescription, "\r\nFlag: " + ins.FlagsAffected + "\r\n", false, 10, (TColor)0);

	FormatOut(reUsage, "Uso ed esempi\r\n\r\n", true, 11, clMaroon);
	AnsiString uso = ins.UsageExamples;
	if (uso == "") uso = ins.Name;
	uso = StringReplace(uso, " | ", "\r\n", TReplaceFlags() << rfReplaceAll);
	FormatOut(reUsage, uso + "\r\n", false, 10, (TColor)0);
	FormatOut(reUsage, "\r\nNote timing\r\n", true, 10, clMaroon);
	FormatOut(reUsage,
		"Valori tipo 17/10 = cicli se condizione vera / se falsa.\r\n"
		"M1 = ciclo di fetch opcode aggiuntivo tipico Z80.\r\n"
		"R800 = processore MSX turbo (timing diversi).\r\n", false, 9, (TColor)0);
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::FormCreate(TObject *Sender)
{
	XmlPath = ExtractFilePath(Application->ExeName) + "Data\\Z80Instructions.xml";
	lbTitle->Caption = "Z80 Assembler Guide";
	StatusBar1->Panels->Items[1]->Text = "XML";

	Grid->ColCount = 9;
	Grid->FixedRows = 1;
	Grid->FixedCols = 0;
	Grid->DefaultDrawing = true;
	Grid->Options = Grid->Options << goRowSelect << goThumbTracking << goColSizing;
	Grid->OnDrawCell = GridDrawCell;
	Grid->DefaultRowHeight = 18;
	Grid->ColWidths[COL_NAME] = 130;
	Grid->ColWidths[COL_OPCODE] = 90;
	Grid->ColWidths[COL_SIZE] = 40;
	Grid->ColWidths[COL_TZ80] = 55;
	Grid->ColWidths[COL_TM1] = 65;
	Grid->ColWidths[COL_TR800] = 55;
	Grid->ColWidths[COL_TR800W] = 70;
	Grid->ColWidths[COL_CAT] = 90;
	Grid->ColWidths[COL_DESC] = 280;

	cbSort->Items->Clear();
	cbSort->Items->Add("Instruction (A-Z)");
	cbSort->Items->Add("Opcode");
	cbSort->Items->Add("Size");
	cbSort->Items->Add("Timing Z80");
	cbSort->Items->Add("Category");
	cbSort->ItemIndex = 0;
	edSearch->OnChange = edSearchChange;
	MainTimer->Enabled = true;
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::FormActivate(TObject *Sender)
{
	static bool done = false;
	if (done) return;
	done = true;

	LogTxt("Start Z80ASMGuide XML/grid");
	if (!LoadFromXml(XmlPath)) {
		StatusBar1->Panels->Items[0]->Text = "XML non caricato";
		return;
	}
	RebuildView("");
	StatusBar1->Panels->Items[1]->Text = "XML: Data\\Z80Instructions.xml";
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::MainTimerTimer(TObject *Sender)
{
	StatusBar1->Panels->Items[2]->Text = FormatDateTime("dd mmmm yyyy - h:nn:ss", Now());
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::BitBtnCloseClick(TObject *Sender)
{
	Close();
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btSearchClick(TObject *Sender)
{
	RebuildView(edSearch->Text);
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btClearClick(TObject *Sender)
{
	edSearch->Text = "";
	RebuildView("");
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::btRefreshClick(TObject *Sender)
{
	LoadFromXml(XmlPath);
	RebuildView(edSearch->Text);
}

// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
void __fastcall TFormMain::GridDrawCell(TObject *Sender, int ACol, int ARow,
	const TRect &Rect, TGridDrawState State)
{
	TStringGrid *g = Grid;
	AnsiString txt = g->Cells[ACol][ARow];
	TCanvas *c = g->Canvas;

	if (ARow == 0) {
		// riga titoli
		c->Brush->Color = (TColor)0x00C56A31; // blu scuro (BGR)
		c->Font->Color = clWhite;
		c->Font->Style = TFontStyles() << fsBold;
	}
	else if (State.Contains(gdSelected) || State.Contains(gdFocused)) {
		c->Brush->Color = clHighlight;
		c->Font->Color = clHighlightText;
		c->Font->Style = TFontStyles();
	}
	else {
		c->Brush->Color = (ARow % 2 == 0) ? clWhite : (TColor)0x00F8F5F0;
		c->Font->Color = clWindowText;
		c->Font->Style = TFontStyles();
	}

	TRect r = Rect;
	c->FillRect(r);
	int x = r.Left + 4;
	int y = r.Top + (r.Height() - c->TextHeight(txt)) / 2;
	c->TextRect(r, x, y, txt);
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::edSearchChange(TObject *Sender)
{
	// filtro progressivo ad ogni carattere
	RebuildView(edSearch->Text);
}

void __fastcall TFormMain::GridClick(TObject *Sender)
{
	int r = Grid->Row - 1;
	if (r >= 0)
		ShowRow(r);
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::GridSelectCell(TObject *Sender, int ACol, int ARow, bool &CanSelect)
{
	if (ARow >= 1)
		ShowRow(ARow - 1);
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::edSearchKeyPress(TObject *Sender, System::WideChar &Key)
{
	if (Key == L'\r') {
		Key = 0;
		btSearchClick(Sender);
	}
}

// ---------------------------------------------------------------------------
void __fastcall TFormMain::cbSortChange(TObject *Sender)
{
	switch (cbSort->ItemIndex) {
	case 1: SortCol = COL_OPCODE; break;
	case 2: SortCol = COL_SIZE; break;
	case 3: SortCol = COL_TZ80; break;
	case 4: SortCol = COL_CAT; break;
	default: SortCol = COL_NAME; break;
	}
	SortAsc = true;
	SortView();
	FillGrid();
}
