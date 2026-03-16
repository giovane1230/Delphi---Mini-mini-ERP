object frmLancamentoPedido: TfrmLancamentoPedido
  Left = 0
  Top = 0
  Caption = 'frmLancamentoPedido'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormCreate
  TextHeight = 15
  object Quantidade: TLabel
    Left = 24
    Top = 80
    Width = 62
    Height = 15
    Caption = 'Quantidade'
  end
  object Produto: TLabel
    Left = 24
    Top = 48
    Width = 43
    Height = 15
    Caption = 'Produto'
  end
  object lblTotal: TLabel
    Left = 24
    Top = 293
    Width = 56
    Height = 15
    Caption = 'Valor total:'
  end
  object dbLookupProduto: TDBLookupComboBox
    Left = 88
    Top = 45
    Width = 145
    Height = 23
    KeyField = 'id'
    ListField = 'nome'
    ListSource = dmDados.dsProdutos
    TabOrder = 0
  end
  object edtQuantidade: TEdit
    Left = 112
    Top = 74
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object btnConfirmar: TButton
    Left = 302
    Top = 289
    Width = 75
    Height = 25
    Caption = 'Confirmar'
    TabOrder = 2
    OnClick = btnConfirmarClick
  end
  object lstItens: TListBox
    Left = 24
    Top = 120
    Width = 353
    Height = 130
    ItemHeight = 15
    TabOrder = 3
  end
  object btnAdicionar: TButton
    Left = 302
    Top = 73
    Width = 75
    Height = 25
    Caption = 'Adicionar'
    TabOrder = 4
    OnClick = btnAdicionarClick
  end
end
