unit UFormLancamentoPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls,
  Generics.Collections, UDmDados;

type
  // Estrutura para armazenar os itens temporariamente
  TItemPedido = record
    IdProduto: Integer;
    Nome: string;
    Qtd: Integer;
    PrecoUnit: Double;
    SubTotal: Double;
  end;

  TfrmLancamentoPedido = class(TForm)
    Quantidade: TLabel;
    dbLookupProduto: TDBLookupComboBox;
    edtQuantidade: TEdit;
    btnConfirmar: TButton;
    Produto: TLabel;
    lstItens: TListBox;
    btnAdicionar: TButton;
    lblTotal: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FItens: TList<TItemPedido>;
    FValorTotalPedido: Double;
    procedure AtualizarInterface;
  public
    FID_Alteracao: Integer;
  end;

var
  frmLancamentoPedido: TfrmLancamentoPedido;

implementation

{$R *.dfm}

procedure TfrmLancamentoPedido.FormCreate(Sender: TObject);
begin
  FItens := TList<TItemPedido>.Create;
  FValorTotalPedido := 0;
  edtQuantidade.Text := '1';
  if not dmDados.qryProdutos.Active then
    dmDados.qryProdutos.Open;
end;

procedure TfrmLancamentoPedido.FormDestroy(Sender: TObject);
begin
  FItens.Free;
end;

procedure TfrmLancamentoPedido.btnAdicionarClick(Sender: TObject);
var
  Item: TItemPedido;
begin
  if VarIsNull(dbLookupProduto.KeyValue) then
  begin
    ShowMessage('Selecione um produto!');
    Exit;
  end;

  // Preenche os dados do item
  Item.IdProduto := dbLookupProduto.KeyValue;
  Item.Nome      := dmDados.qryProdutos.FieldByName('nome').AsString;
  Item.Qtd       := StrToIntDef(edtQuantidade.Text, 1);
  Item.PrecoUnit := dmDados.qryProdutos.FieldByName('preco').AsFloat;
  Item.SubTotal  := Item.PrecoUnit * Item.Qtd;

  // Adiciona na lista interna e na tela
  FItens.Add(Item);
  lstItens.Items.Add(Format('%dx %s - R$ %.2f', [Item.Qtd, Item.Nome, Item.SubTotal]));

  // Atualiza o total acumulado
  FValorTotalPedido := FValorTotalPedido + Item.SubTotal;
  AtualizarInterface;
end;

procedure TfrmLancamentoPedido.AtualizarInterface;
begin
  lblTotal.Caption := Format('Total: R$ %.2f', [FValorTotalPedido]);
  edtQuantidade.Text := '1';
end;

procedure TfrmLancamentoPedido.btnConfirmarClick(Sender: TObject);
var
  vIdCliente: Integer;
  vDescricaoFinal: string;
  Item: TItemPedido;
begin
  if FItens.Count = 0 then
  begin
    ShowMessage('Adicione pelo menos um produto!');
    Exit;
  end;

  // Pega o ID do cliente que está selecionado no Grid da tela principal (Unit4)
  vIdCliente := dmDados.qryClientes.FieldByName('id').AsInteger;
  vDescricaoFinal := '';

  dmDados.FDConnection1.StartTransaction;
  try
    for Item in FItens do
    begin
      // Monta a descrição: "2x Pizza, 1x Coca-Cola"
      if vDescricaoFinal <> '' then vDescricaoFinal := vDescricaoFinal + ', ';
      vDescricaoFinal := vDescricaoFinal + IntToStr(Item.Qtd) + 'x ' + Item.Nome;

      // BAIXA NO ESTOQUE
      dmDados.FDConnection1.ExecSQL(
        'UPDATE produto SET estoque_atual = estoque_atual - :qtd WHERE id = :id',
        [Item.Qtd, Item.IdProduto]
      );
    end;

    // GRAVA O PEDIDO
    dmDados.FDConnection1.ExecSQL(
      'INSERT INTO pedido (id_cliente, descricao, valor_total) VALUES (:cli, :des, :val)',
      [vIdCliente, vDescricaoFinal, FValorTotalPedido]
    );

    dmDados.FDConnection1.Commit;
    ModalResult := mrOk;
  except
    on E: Exception do
    begin
      dmDados.FDConnection1.Rollback;
      ShowMessage('Erro ao salvar pedido: ' + E.Message);
    end;
  end;
end;

end.
