// ---------------------------------------------------------------------------
// Z80ASMGuide - Main form (XML, no SQL, no Midas)
// ---------------------------------------------------------------------------
#ifndef MainH
#define MainH

#include <System.Classes.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.ComCtrls.hpp>
#include <Vcl.Buttons.hpp>
#include <Vcl.Grids.hpp>
#include <vector>

struct TZ80Instr {
	AnsiString Name;
	AnsiString Opcode;
	int Size;
	AnsiString TimingZ80;
	AnsiString TimingZ80M1;
	AnsiString TimingR800;
	AnsiString TimingR800Wait;
	AnsiString Category;
	AnsiString Description;
	AnsiString UsageExamples;
	AnsiString FlagsAffected;
};

class TFormMain : public TForm
{
__published:
	TPanel *pnTop;
	TPanel *pnMain;
	TPanel *pnBottom;
	TStatusBar *StatusBar1;
	TLabel *lbTitle;
	TLabel *lbSearch;
	TEdit *edSearch;
	TButton *btSearch;
	TButton *btClear;
	TButton *btRefresh;
	TBitBtn *BitBtnClose;
	TStringGrid *Grid;
	TRichEdit *reDescription;
	TRichEdit *reUsage;
	TGroupBox *gbDescription;
	TGroupBox *gbUsage;
	TComboBox *cbSort;
	TLabel *lbSort;
	TTimer *MainTimer;

	void __fastcall FormActivate(TObject *Sender);
	void __fastcall FormCreate(TObject *Sender);
	void __fastcall MainTimerTimer(TObject *Sender);
	void __fastcall BitBtnCloseClick(TObject *Sender);
	void __fastcall btSearchClick(TObject *Sender);
	void __fastcall btClearClick(TObject *Sender);
	void __fastcall btRefreshClick(TObject *Sender);
	void __fastcall GridClick(TObject *Sender);
	void __fastcall GridSelectCell(TObject *Sender, int ACol, int ARow, bool &CanSelect);
	void __fastcall GridDrawCell(TObject *Sender, int ACol, int ARow, const TRect &Rect, TGridDrawState State);
	void __fastcall edSearchChange(TObject *Sender);
	void __fastcall edSearchKeyPress(TObject *Sender, System::WideChar &Key);
	void __fastcall cbSortChange(TObject *Sender);

private:
	std::vector<TZ80Instr> All;
	std::vector<int> View; // indices into All
	int SortCol;
	bool SortAsc;
	AnsiString XmlPath;

	bool LoadFromXml(AnsiString path);
	void RebuildView(AnsiString filter);
	void FillGrid();
	void ShowRow(int viewIndex);
	void FormatOut(TRichEdit *tred, AnsiString valore, bool bbold, int fontsize, TColor color);
	AnsiString XmlTag(const AnsiString &block, const AnsiString &tag);
	AnsiString XmlUnescape(AnsiString s);
	void SortView();

public:
	__fastcall TFormMain(TComponent* Owner);
};

extern PACKAGE TFormMain *FormMain;
#endif
