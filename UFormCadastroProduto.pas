unit UFormCadastroProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  UDmDados, Model.Produto; // Certifique-se que Model.Produto existe

type
  TfrmCadastroProduto = class(TForm)
    btnSalvar: TButton;
    edtNomeProduto: TEdit;
    edtPrecoProduto: TEdit;
    edtEstoqueProduto: TEdit;
    btnSalvarProduto: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FID_Alteracao: Integer; // 0 = Novo, > 0 = Editar
  end;

var
  frmCadastroProduto: TfrmCadastroProduto;

implementation

{$R *.dfm}

procedure TfrmCadastroProduto.btnSalvarClick(Sender: TObject);
var
  sSQL: string;
  vPreco: Double;
  vEstoque: Integer;
begin
  // Validações básicas
  if Trim(edtNomeProduto.Text) = '' then
  begin
    ShowMessage('O nome do produto é obrigatório!');
    Exit;
  end;

  // Converte valores com segurança
  vPreco   := StrToFloatDef(edtPrecoProduto.Text, 0);
  vEstoque := StrToIntDef(edtEstoqueProduto.Text, 0);

  try
    if FID_Alteracao = 0 then
    begin
      sSQL := 'INSERT INTO produto (nome, preco, estoque_atual) VALUES (:n, :p, :e)';
      dmDados.FDConnection1.ExecSQL(sSQL, [edtNomeProduto.Text, vPreco, vEstoque]);
    end
    else
    begin
      sSQL := 'UPDATE produto SET nome = :n, preco = :p, estoque_atual = :e WHERE id = :id';
      dmDados.FDConnection1.ExecSQL(sSQL, [edtNomeProduto.Text, vPreco, vEstoque, FID_Alteracao]);
    end;

    ModalResult := mrOk;
  except
    on E: Exception do
      ShowMessage('Erro ao salvar produto: ' + E.Message);
  end;
end;

procedure TfrmCadastroProduto.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
