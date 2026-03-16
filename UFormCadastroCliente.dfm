object frmCadastroCliente: TfrmCadastroCliente
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'frmCadastroCliente'
  ClientHeight = 266
  ClientWidth = 331
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object edtNome: TEdit
    Left = 16
    Top = 32
    Width = 287
    Height = 23
    TabOrder = 0
    Text = 'Nome'
  end
  object edtCPF: TEdit
    Left = 16
    Top = 61
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'CPF'
  end
  object edtCEP: TEdit
    Left = 16
    Top = 114
    Width = 121
    Height = 23
    TabOrder = 2
    Text = 'CEP'
  end
  object edtLogradouro: TEdit
    Left = 16
    Top = 143
    Width = 287
    Height = 23
    TabOrder = 3
    Text = 'Logadouro'
  end
  object edtBairro: TEdit
    Left = 16
    Top = 172
    Width = 121
    Height = 23
    TabOrder = 4
    Text = 'Bairro'
  end
  object edtCidade: TEdit
    Left = 143
    Top = 172
    Width = 121
    Height = 23
    TabOrder = 5
    Text = 'Cidade'
  end
  object edtUF: TEdit
    Left = 270
    Top = 172
    Width = 33
    Height = 23
    TabOrder = 6
    Text = 'UF'
  end
  object btnSalvar: TButton
    Left = 143
    Top = 233
    Width = 75
    Height = 25
    Caption = 'Salvar'
    TabOrder = 7
    OnClick = btnSalvarClick
  end
  object btnCancelar: TButton
    Left = 228
    Top = 233
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 8
    OnClick = btnCancelarClick
  end
  object btnBuscarCEP: TButton
    Left = 158
    Top = 114
    Width = 75
    Height = 23
    Caption = 'Buscar CEP'
    TabOrder = 9
    OnClick = btnBuscarCEPClick
  end
end
