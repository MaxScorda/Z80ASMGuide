object FormMain: TFormMain
  Left = 200
  Top = 100
  BorderStyle = bsDialog
  Caption = 'Z80ASMGuide - Z80 Assembler Help'
  ClientHeight = 650
  ClientWidth = 1010
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnTop: TPanel
    Left = 0
    Top = 0
    Width = 1010
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 1000
    object lbTitle: TLabel
      Left = 12
      Top = 14
      Width = 172
      Height = 19
      Caption = 'Z80 Assembler Guide'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbSearch: TLabel
      Left = 220
      Top = 16
      Width = 32
      Height = 13
      Caption = 'Cerca:'
    end
    object lbSort: TLabel
      Left = 520
      Top = 16
      Width = 55
      Height = 13
      Caption = 'Ordina per:'
    end
    object edSearch: TEdit
      Left = 260
      Top = 12
      Width = 150
      Height = 21
      TabOrder = 0
      OnKeyPress = edSearchKeyPress
    end
    object btSearch: TButton
      Left = 416
      Top = 10
      Width = 50
      Height = 25
      Caption = 'Cerca'
      TabOrder = 1
      OnClick = btSearchClick
    end
    object btClear: TButton
      Left = 468
      Top = 10
      Width = 50
      Height = 25
      Caption = 'Pulisci'
      TabOrder = 2
      OnClick = btClearClick
    end
    object cbSort: TComboBox
      Left = 580
      Top = 12
      Width = 130
      Height = 21
      Style = csDropDownList
      TabOrder = 3
      OnChange = cbSortChange
    end
    object btRefresh: TButton
      Left = 720
      Top = 10
      Width = 70
      Height = 25
      Caption = 'Ricarica'
      TabOrder = 4
      OnClick = btRefreshClick
    end
    object BitBtnClose: TBitBtn
      Left = 800
      Top = 10
      Width = 90
      Height = 25
      Caption = 'Chiudi'
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 5
      OnClick = BitBtnCloseClick
    end
  end
  object pnMain: TPanel
    Left = 0
    Top = 48
    Width = 1010
    Height = 330
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 1000
    ExplicitHeight = 320
    object DBGrid1: TDBGrid
      Left = 0
      Top = 0
      Width = 1010
      Height = 330
      Align = alClient
      DataSource = DataSource1
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnCellClick = DBGrid1CellClick
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'Instruction'
          Width = 130
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Opcode'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Size'
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TimingZ80'
          Title.Caption = 'T Z80'
          Width = 55
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TimingZ80M1'
          Title.Caption = 'T Z80+M1'
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TimingR800'
          Title.Caption = 'T R800'
          Width = 55
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TimingR800Wait'
          Title.Caption = 'T R800+w'
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Category'
          Width = 90
          Visible = True
        end>
    end
  end
  object pnBottom: TPanel
    Left = 0
    Top = 378
    Width = 1010
    Height = 244
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 368
    ExplicitWidth = 1000
    object gbDescription: TGroupBox
      Left = 0
      Top = 0
      Width = 620
      Height = 244
      Align = alLeft
      Caption = 'Descrizione completa'
      TabOrder = 0
      object reDescription: TRichEdit
        Left = 2
        Top = 15
        Width = 616
        Height = 227
        Align = alClient
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Consolas'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
        Zoom = 100
      end
    end
    object gbUsage: TGroupBox
      Left = 620
      Top = 0
      Width = 390
      Height = 244
      Align = alClient
      Caption = 'Uso ed esempi'
      TabOrder = 1
      ExplicitWidth = 380
      object reUsage: TRichEdit
        Left = 2
        Top = 15
        Width = 386
        Height = 227
        Align = alClient
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Consolas'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
        Zoom = 100
        ExplicitWidth = 376
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 622
    Width = 1010
    Height = 28
    Panels = <
      item
        Width = 180
      end
      item
        Width = 200
      end
      item
        Width = 360
      end
      item
        Width = 220
      end>
    ExplicitTop = 612
    ExplicitWidth = 1000
  end
  object MainTimer: TTimer
    Enabled = False
    Interval = 200
    OnTimer = MainTimerTimer
    Left = 40
    Top = 80
  end
  object DataSource1: TDataSource
    OnDataChange = DataSource1DataChange
    Left = 120
    Top = 80
  end
end
