object Form4: TForm4
  Left = 41
  Top = 228
  Align = alCustom
  Caption = 'Form4'
  ClientHeight = 656
  ClientWidth = 857
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  TextHeight = 15
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 841
    Height = 641
    Caption = 'Panel1'
    TabOrder = 0
    object TelaPrincipal: TPageControl
      Left = 8
      Top = 16
      Width = 825
      Height = 625
      ActivePage = Estoque
      TabOrder = 0
      object Pedidos: TTabSheet
        Caption = 'Pedidos'
        object Button3: TButton
          Left = 16
          Top = 16
          Width = 100
          Height = 25
          Caption = ' Novo Pedido'
          TabOrder = 0
          OnClick = btnNovoPedidoClick
        end
        object Button4: TButton
          Left = 701
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Excluir Pedido'
          TabOrder = 1
          OnClick = Button4Click
        end
        object Button5: TButton
          Left = 122
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Editar Pedido'
          TabOrder = 2
        end
        object DBGrid5: TDBGrid
          Left = 16
          Top = 47
          Width = 785
          Height = 306
          DataSource = dmDados.dsPedidos
          TabOrder = 3
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'id'
              Title.Caption = 'Cd. Pedido'
              Width = 82
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'id_cliente'
              Title.Caption = 'Cod. Cliente'
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'nome_cliente'
              Title.Caption = 'Nome do cliente'
              Width = 169
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'descricao'
              Title.Caption = 'Descri'#231#227'o'
              Width = 287
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'valor_total'
              Title.Caption = 'Valor total'
              Width = 83
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'data_pedido'
              Title.Caption = 'Data do pedido'
              Width = 125
              Visible = True
            end>
        end
        object Button20: TButton
          Left = 228
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Atualizar Lista'
          TabOrder = 4
          OnClick = btnAtualizarListaClick
        end
      end
      object Clientes: TTabSheet
        Caption = 'Clientes'
        ImageIndex = 2
        object DBGrid1: TDBGrid
          Left = 16
          Top = 56
          Width = 641
          Height = 521
          DataSource = dmDados.dsClientes
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
        end
        object Button1: TButton
          Left = 270
          Top = 14
          Width = 121
          Height = 25
          Caption = 'Atualizar Lista'
          TabOrder = 1
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 16
          Top = 14
          Width = 121
          Height = 25
          Caption = 'Novo Cliente'
          TabOrder = 2
          OnClick = Button2Click
        end
        object btnExcluir: TButton
          Left = 536
          Top = 14
          Width = 121
          Height = 25
          Caption = 'Excluir Cliente'
          TabOrder = 3
          OnClick = btnExcluirClick
        end
        object btnEditar: TButton
          Left = 143
          Top = 14
          Width = 121
          Height = 25
          Caption = 'btnEditar'
          TabOrder = 4
          OnClick = btnEditarClick
        end
        object PageControl3: TPageControl
          Left = -4
          Top = -26
          Width = 821
          Height = 625
          ActivePage = TabSheet4
          TabOrder = 5
          object TabSheet3: TTabSheet
            Caption = 'Pedidos'
            object Button13: TButton
              Left = 16
              Top = 16
              Width = 105
              Height = 25
              Caption = ' Novo Pedido'
              TabOrder = 0
              OnClick = btnNovoPedidoClick
            end
            object Button14: TButton
              Left = 544
              Top = 16
              Width = 105
              Height = 25
              Caption = 'Excluir Pedido'
              TabOrder = 1
            end
            object Button15: TButton
              Left = 136
              Top = 16
              Width = 105
              Height = 25
              Caption = 'Alterar Pedido'
              TabOrder = 2
            end
          end
          object TabSheet4: TTabSheet
            Caption = 'Clientes'
            ImageIndex = 2
            object DBGrid3: TDBGrid
              Left = 16
              Top = 47
              Width = 785
              Height = 306
              Color = 2631892
              DataSource = dmDados.dsClientes
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = 'Segoe UI'
              TitleFont.Style = []
              Columns = <
                item
                  Expanded = False
                  FieldName = 'id'
                  Title.Caption = 'Cd. Cliente'
                  Width = 70
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nome'
                  Title.Caption = 'Nome'
                  Width = 171
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'cpf'
                  Title.Caption = 'CPF'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'cep'
                  Title.Caption = 'CEP'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'logradouro'
                  Title.Caption = 'Rua'
                  Width = 100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'bairro'
                  Title.Caption = 'Bairro'
                  Width = 100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'cidade'
                  Title.Caption = 'Cidade'
                  Width = 100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'uf'
                  Title.Caption = 'UF'
                  Width = 26
                  Visible = True
                end>
            end
            object Button16: TButton
              Left = 228
              Top = 16
              Width = 100
              Height = 25
              Caption = 'Atualizar Lista'
              TabOrder = 1
              OnClick = Button1Click
            end
            object Button17: TButton
              Left = 16
              Top = 16
              Width = 100
              Height = 25
              Caption = 'Novo Cliente'
              TabOrder = 2
              OnClick = Button2Click
            end
            object Button18: TButton
              Left = 701
              Top = 16
              Width = 100
              Height = 25
              Caption = 'Excluir Cliente'
              TabOrder = 3
              OnClick = btnExcluirClick
            end
            object Button19: TButton
              Left = 122
              Top = 16
              Width = 100
              Height = 25
              Caption = 'Editar Cliente'
              TabOrder = 4
              OnClick = btnEditarClick
            end
          end
        end
      end
      object Estoque: TTabSheet
        Caption = 'Estoque'
        ImageIndex = 2
        object btnNovoProduto: TButton
          Left = 16
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Novo Produto'
          TabOrder = 0
          OnClick = btnNovoProdutoClick
        end
        object btnEditarProduto: TButton
          Left = 122
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Editar Produto'
          TabOrder = 1
          OnClick = btnEditarProdutoClick
        end
        object btnExcluirProtudo: TButton
          Left = 701
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Excluir Produto'
          TabOrder = 2
          OnClick = btnExcluirProtudoClick
        end
        object DBGrid4: TDBGrid
          Left = 16
          Top = 47
          Width = 785
          Height = 306
          DataSource = dmDados.dsProdutos
          TabOrder = 3
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'id'
              Title.Caption = 'Cd. Prod.'
              Width = 70
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'nome'
              Title.Caption = 'Produto'
              Width = 247
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'preco'
              Title.Caption = 'Pre'#231'o'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'estoque_atual'
              Title.Caption = 'Estoque'
              Width = 70
              Visible = True
            end>
        end
        object btnAtualizarLista: TButton
          Left = 228
          Top = 16
          Width = 100
          Height = 25
          Caption = 'Atualizar Lista'
          TabOrder = 4
          OnClick = btnAtualizarListaClick
        end
      end
    end
  end
end
