// ---------------------------------------------------------------------------
// Z80ASMGuide - Main form
// ---------------------------------------------------------------------------

#ifndef MainH
#define MainH
// ---------------------------------------------------------------------------
#include <System.Classes.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.ComCtrls.hpp>
#include <Vcl.Buttons.hpp>
#include <Vcl.DBGrids.hpp>
#include <Vcl.Grids.hpp>
#include <Data.DB.hpp>
#include <Data.Win.ADODB.hpp>
#include <Vcl.DBCtrls.hpp>
#include <ShellAPI.h>

// ---------------------------------------------------------------------------
class TFormMain : public TForm
{
__published: // IDE-managed Components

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
	TDBGrid *DBGrid1;
	TRichEdit *reDescription;
	TRichEdit *reUsage;
	TGroupBox *gbDescription;
	TGroupBox *gbUsage;
	TComboBox *cbSort;
	TLabel *lbSort;
	TTimer *MainTimer;
	TDataSource *DataSource1;

	void __fastcall FormActivate(TObject *Sender);
	void __fastcall FormCreate(TObject *Sender);
	void __fastcall MainTimerTimer(TObject *Sender);
	void __fastcall BitBtnCloseClick(TObject *Sender);
	void __fastcall btSearchClick(TObject *Sender);
	void __fastcall btClearClick(TObject *Sender);
	void __fastcall btRefreshClick(TObject *Sender);
	void __fastcall DBGrid1CellClick(TColumn *Column);
	void __fastcall DBGrid1TitleClick(TColumn *Column);
	void __fastcall edSearchKeyPress(TObject *Sender, System::WideChar &Key);
	void __fastcall cbSortChange(TObject *Sender);
	void __fastcall DataSource1DataChange(TObject *Sender, TField *Field);

private: // User declarations
	AnsiString CurrentSortField;
	bool SortAsc;
	void LoadInstructions(AnsiString filter = "");
	void ShowCurrentRecord();
	void ApplySort();

public: // User declarations
	__fastcall TFormMain(TComponent* Owner);

	struct StrutturaDefault {
		AnsiString DBSource;
		AnsiString ConnectionString;
		AnsiString DbPath;
	};
	StrutturaDefault Default;
};

// ---------------------------------------------------------------------------
extern PACKAGE TFormMain *FormMain;
// ---------------------------------------------------------------------------
#endif
