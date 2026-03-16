unit UFormCadastroCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  // Adicione estas abaixo:
  UDmDados, Model.Cliente, System.Net.HttpClient, System.JSON;

type
  TfrmCadastroCliente = class(TForm)
    edtNome: TEdit;
    edtCPF: TEdit;
    edtCEP: TEdit;
    edtLogradouro: TEdit;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    btnBuscarCEP: TButton;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure btnBuscarCEPClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
public
    { Public declarations }
    FID_Alteracao: Integer; // Se for 0 é NOVO, se for > 0 é EDITAR
  end;

var
  frmCadastroCliente: TfrmCadastroCliente;

implementation

{$R *.dfm}

procedure TfrmCadastroCliente.btnBuscarCEPClick(Sender: TObject);
var
  LHttpClient: THTTPClient;
  LResponse: IHTTPResponse;
  LJSON: TJSONObject;
begin
  if Trim(edtCEP.Text) = '' then
  begin
    ShowMessage('Digite um CEP primeiro.');
    Exit;
  end;

  LHttpClient := THTTPClient.Create;
  try
    try
      LResponse := LHttpClient.Get('https://viacep.com.br/ws/' + edtCEP.Text + '/json/');
      LJSON := TJSONObject.ParseJSONValue(LResponse.ContentAsString) as TJSONObject;

      if Assigned(LJSON) then
      begin
        if LJSON.GetValue('erro') <> nil then
          ShowMessage('CEP não encontrado!')
        else
        begin
          edtLogradouro.Text := LJSON.GetValue('logradouro').Value;
          edtBairro.Text     := LJSON.GetValue('bairro').Value;
          edtCidade.Text     := LJSON.GetValue('localidade').Value;
          edtUF.Text         := LJSON.GetValue('uf').Value;
        end;
        LJSON.Free;
      end;
    except
      on E: Exception do
        ShowMessage('Erro ao consultar CEP: ' + E.Message);
    end;
  finally
    LHttpClient.Free;
  end;
end;

procedure TfrmCadastroCliente.btnSalvarClick(Sender: TObject);
var
  Cliente: TCliente;
  sSQL: string;
begin
  if edtNome.Text = '' then
  begin
    ShowMessage('O nome é obrigatório!');
    Exit;
  end;

  Cliente := TCliente.Create;
  try
    Cliente.Nome := edtNome.Text;
    Cliente.CPF := edtCPF.Text;
    Cliente.CEP := edtCEP.Text;
    Cliente.Logradouro := edtLogradouro.Text;
    Cliente.Bairro := edtBairro.Text;
    Cliente.Cidade := edtCidade.Text;
    Cliente.UF := edtUF.Text;

    // DECISÃO: INSERT ou UPDATE?
    if FID_Alteracao = 0 then
      sSQL := 'INSERT INTO cliente (nome, cpf, cep, logradouro, bairro, cidade, uf) ' +
              'VALUES (:n, :c, :cep, :l, :b, :cid, :u)'
    else
      sSQL := 'UPDATE cliente SET nome=:n, cpf=:c, cep=:cep, logradouro=:l, ' +
              'bairro=:b, cidade=:cid, uf=:u WHERE id = :id';

    try
      // Prepara a execução
      if FID_Alteracao = 0 then
        dmDados.FDConnection1.ExecSQL(sSQL, [Cliente.Nome, Cliente.CPF, Cliente.CEP,
          Cliente.Logradouro, Cliente.Bairro, Cliente.Cidade, Cliente.UF])
      else
        dmDados.FDConnection1.ExecSQL(sSQL, [Cliente.Nome, Cliente.CPF, Cliente.CEP,
          Cliente.Logradouro, Cliente.Bairro, Cliente.Cidade, Cliente.UF, FID_Alteracao]);

      ModalResult := mrOk;
    except
      on E: Exception do
        ShowMessage('Erro ao salvar: ' + E.Message);
    end;
  finally
    Cliente.Free;
  end;
end;

procedure TfrmCadastroCliente.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
