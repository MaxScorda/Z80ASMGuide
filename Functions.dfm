object dmFunctions: TdmFunctions
  OldCreateOrder = False
  Height = 240
  Width = 360
  object ADOConnection1: TADOConnection
    LoginPrompt = False
    Provider = 'SQLNCLI11.1'
    Left = 48
    Top = 24
  end
  object QueryInstructions: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    Left = 152
    Top = 24
  end
  object QueryAux: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 152
    Top = 80
  end
end
