object frmCadastroProduto: TfrmCadastroProduto
  Left = 0
  Top = 0
  Caption = 'frmCadastroProduto'
  ClientHeight = 212
  ClientWidth = 306
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClick = btnSalvarClick
  TextHeight = 15
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 99
    Height = 15
    Caption = 'Nome do produto:'
  end
  object Label2: TLabel
    Left = 16
    Top = 77
    Width = 33
    Height = 15
    Caption = 'Pre'#231'o:'
  end
  object Label3: TLabel
    Left = 160
    Top = 77
    Width = 65
    Height = 15
    Caption = 'Quantidade:'
  end
  object btnSalvar: TButton
    Left = 160
    Top = 161
    Width = 122
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 0
    OnClick = btnCancelarClick
  end
  object edtNomeProduto: TEdit
    Left = 16
    Top = 37
    Width = 265
    Height = 23
    TabOrder = 1
    Text = 'edtNomeProduto'
  end
  object edtPrecoProduto: TEdit
    Left = 16
    Top = 98
    Width = 122
    Height = 23
    TabOrder = 2
    Text = 'edtPrecoProduto'
  end
  object edtEstoqueProduto: TEdit
    Left = 160
    Top = 98
    Width = 121
    Height = 23
    TabOrder = 3
    Text = 'edtEstoqueProduto'
  end
  object btnSalvarProduto: TButton
    Left = 17
    Top = 161
    Width = 121
    Height = 25
    Caption = 'Salvar'
    TabOrder = 4
    OnClick = btnSalvarClick
  end
end
