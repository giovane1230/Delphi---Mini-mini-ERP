unit UDmDados;

interface

uses
  System.SysUtils, System.Classes, REST.Backend.EMSServices,
  REST.Backend.EMSFireDAC, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Comp.UI;

type
  TdmDados = class(TDataModule)
    FDConnection1: TFDConnection;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    qryClientes: TFDQuery;
    dsClientes: TDataSource;
    qryPedidos: TFDQuery;
    dsPedidos: TDataSource;
    qryProdutos: TFDQuery;
    dsProdutos: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDados: TdmDados;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmDados.DataModuleCreate(Sender: TObject);
begin
  try
    FDConnection1.Connected := True;

    // Força a abertura de todas as queries
    qryClientes.Open;
    qryProdutos.Open; // <--- ISSO RESOLVE O SEU ERRO
    qryPedidos.Open;
  except
    on E: Exception do
      // Opcional: ShowMessage('Erro ao conectar: ' + E.Message);
  end;
end;
end.
