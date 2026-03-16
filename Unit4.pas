unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, System.UITypes, // Necessário para MessageDlg

  // Unidades do Projeto
  UFormCadastroCliente,
  UFormLancamentoPedido,
  UDmDados,
  Model.Pedido,
  Model.Cliente,
  Model.Produto;

type
  TForm4 = class(TForm)
    Panel1: TPanel;
    TelaPrincipal: TPageControl;
    Pedidos: TTabSheet;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    DBGrid5: TDBGrid;
    Button20: TButton;
    Clientes: TTabSheet;
    DBGrid1: TDBGrid;
    Button1: TButton;
    Button2: TButton;
    btnExcluir: TButton;
    btnEditar: TButton;
    PageControl3: TPageControl;
    TabSheet3: TTabSheet;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    TabSheet4: TTabSheet;
    DBGrid3: TDBGrid;
    Button16: TButton;
    Button17: TButton;
    Button18: TButton;
    Button19: TButton;
    Estoque: TTabSheet;
    btnNovoProduto: TButton;
    btnEditarProduto: TButton;
    btnExcluirProtudo: TButton;
    DBGrid4: TDBGrid;
    btnAtualizarLista: TButton;

    procedure Button1Click(Sender: TObject); // Atualizar Clientes
    procedure Button2Click(Sender: TObject); // Novo Cliente
    procedure btnExcluirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnNovoPedidoClick(Sender: TObject);
    procedure btnNovoProdutoClick(Sender: TObject);
    // procedure btnExcluirProtudoClick(Sender: TObject);
    procedure btnAtualizarListaClick(Sender: TObject);
    procedure btnEditarProdutoClick(Sender: TObject);
    procedure btnExcluirProtudoClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}

uses UFormCadastroProduto;

{ --- GESTÃO DE CLIENTES --- }

procedure TForm4.Button1Click(Sender: TObject);
begin
  dmDados.qryClientes.Close;
  dmDados.qryClientes.Open;
end;

procedure TForm4.Button2Click(Sender: TObject);
begin
  frmCadastroCliente := TfrmCadastroCliente.Create(Self);
  try
    frmCadastroCliente.FID_Alteracao := 0; // Modo Inserção
    if frmCadastroCliente.ShowModal = mrOk then
    begin
      dmDados.qryClientes.Close;
      dmDados.qryClientes.Open;
    end;
  finally
    frmCadastroCliente.Free;
  end;
end;

procedure TForm4.Button4Click(Sender: TObject);
var
  vID: Integer;
begin
  if dmDados.qryPedidos.IsEmpty then Exit;

  vID := dmDados.qryPedidos.FieldByName('id').AsInteger;

  if MessageDlg('Deseja excluir este pedido?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    dmDados.FDConnection1.ExecSQL('DELETE FROM pedido WHERE id = :pID', [vID]);
    dmDados.qryPedidos.Refresh;
  end;
end;

procedure TForm4.btnAtualizarListaClick(Sender: TObject);
begin
  dmDados.qryPedidos.Close;
  dmDados.qryPedidos.Open;
end;

procedure TForm4.btnEditarClick(Sender: TObject);
begin
  if dmDados.qryClientes.IsEmpty then Exit;

  frmCadastroCliente := TfrmCadastroCliente.Create(Self);
  try
    frmCadastroCliente.FID_Alteracao := dmDados.qryClientes.FieldByName('id').AsInteger;

    // Carrega campos para edição
    frmCadastroCliente.edtNome.Text       := dmDados.qryClientes.FieldByName('nome').AsString;
    frmCadastroCliente.edtCPF.Text        := dmDados.qryClientes.FieldByName('cpf').AsString;
    frmCadastroCliente.edtCEP.Text        := dmDados.qryClientes.FieldByName('cep').AsString;
    frmCadastroCliente.edtLogradouro.Text := dmDados.qryClientes.FieldByName('logradouro').AsString;
    frmCadastroCliente.edtBairro.Text     := dmDados.qryClientes.FieldByName('bairro').AsString;
    frmCadastroCliente.edtCidade.Text     := dmDados.qryClientes.FieldByName('cidade').AsString;
    frmCadastroCliente.edtUF.Text         := dmDados.qryClientes.FieldByName('uf').AsString;

    if frmCadastroCliente.ShowModal = mrOk then
    begin
      dmDados.qryClientes.Close;
      dmDados.qryClientes.Open;
    end;
  finally
    frmCadastroCliente.Free;
  end;
end;

procedure TForm4.btnEditarProdutoClick(Sender: TObject);
begin
  if dmDados.qryProdutos.IsEmpty then Exit;

  frmCadastroProduto := TfrmCadastroProduto.Create(Self);
  try
    // Passa o ID atual para a variável de controle
    frmCadastroProduto.FID_Alteracao := dmDados.qryProdutos.FieldByName('id').AsInteger;

    // Carrega os dados da Query para os Edits da tela de cadastro
    frmCadastroProduto.edtNomeProduto.Text    := dmDados.qryProdutos.FieldByName('nome').AsString;
    frmCadastroProduto.edtPrecoProduto.Text   := dmDados.qryProdutos.FieldByName('preco').AsString;
    frmCadastroProduto.edtEstoqueProduto.Text := dmDados.qryProdutos.FieldByName('estoque_atual').AsString;

    if frmCadastroProduto.ShowModal = mrOk then
    begin
      dmDados.qryProdutos.Close;
      dmDados.qryProdutos.Open;
      ShowMessage('Produto atualizado com sucesso!');
    end;
  finally
    frmCadastroProduto.Free;
  end;
end;

procedure TForm4.btnExcluirClick(Sender: TObject);
var
  vID: Integer;
begin
  if dmDados.qryClientes.IsEmpty then Exit;

  vID := dmDados.qryClientes.FieldByName('id').AsInteger;

  if MessageDlg('Deseja excluir este cliente e todos os seus pedidos?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    dmDados.FDConnection1.ExecSQL('DELETE FROM cliente WHERE id = :pID', [vID]);
    dmDados.qryClientes.Refresh;
  end;
end;

procedure TForm4.btnExcluirProtudoClick(Sender: TObject);
var
  vID: Integer;
begin
  if dmDados.qryProdutos.IsEmpty then Exit;

  vID := dmDados.qryProdutos.FieldByName('id').AsInteger;

  if MessageDlg('Deseja excluir este produto?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    dmDados.FDConnection1.ExecSQL('DELETE FROM produto WHERE id = :pID', [vID]);
    dmDados.qryProdutos.Refresh;
  end;
end;

{ --- GESTÃO DE PRODUTOS (ESTOQUE) --- }

procedure TForm4.btnNovoProdutoClick(Sender: TObject);
begin
  frmCadastroProduto := TfrmCadastroProduto.Create(Self);
  try
    frmCadastroProduto.FID_Alteracao := 0; // Modo Inserção

    // Limpa os campos para um novo cadastro
    frmCadastroProduto.edtNomeProduto.Text := '';
    frmCadastroProduto.edtPrecoProduto.Text := '0,00';
    frmCadastroProduto.edtEstoqueProduto.Text := '0';

    if frmCadastroProduto.ShowModal = mrOk then
    begin
      dmDados.qryProdutos.Close;
      dmDados.qryProdutos.Open;
      ShowMessage('Produto cadastrado com sucesso!');
    end;
  finally
    frmCadastroProduto.Free;
  end;
end;

{ --- GESTÃO DE PEDIDOS (MASTER-DETAIL) --- }

procedure TForm4.btnNovoPedidoClick(Sender: TObject);
begin
  if dmDados.qryClientes.IsEmpty then
  begin
    ShowMessage('Selecione um cliente na aba Clientes primeiro!');
    Exit;
  end;

  // Abre o formulário que criamos para selecionar produtos
frmLancamentoPedido := TfrmLancamentoPedido.Create(Self);
try
  frmLancamentoPedido.ShowModal;
finally
  frmLancamentoPedido.Free;
end;
end;

end.
