unit DataModule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.PG, FireDAC.Phys.PGDef,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, REST.Types, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, FireDAC.Comp.UI;

type
  TdtmPrincipal = class(TDataModule)
    fdConnection: TFDConnection;
    fdDriverLink: TFDPhysPgDriverLink;
    qryEmpresa: TFDQuery;
    qryLancamentos: TFDQuery;
    dsLancamentos: TDataSource;
    dsEmpresa: TDataSource;
    RESTResponse1: TRESTResponse;
    RESTRequest1: TRESTRequest;
    RESTClient1: TRESTClient;
    qryEmpresaid: TIntegerField;
    qryEmpresanome: TWideStringField;
    qryEmpresacnpj: TWideStringField;
    qryEmpresacep: TWideStringField;
    qryEmpresalogradouro: TWideStringField;
    qryLancamentosid: TIntegerField;
    qryLancamentosid_empresa: TIntegerField;
    qryLancamentosdata_lancamento: TDateField;
    qryLancamentosdescricao: TWideStringField;
    qryLancamentosvalor: TBCDField;
    qryLancamentostipo: TWideStringField;
    procedure qryEmpresaAfterScroll(DataSet: TDataSet);
  private
  public
  end;

var
  dtmPrincipal: TdtmPrincipal;

implementation

uses uLancamentoService;

{$R *.dfm}

procedure TdtmPrincipal.qryEmpresaAfterScroll(DataSet: TDataSet);
var
  Service: TLancamentoService;
begin
  if not DataSet.IsEmpty then
  begin
    Service := TLancamentoService.Create(fdConnection);
    try
      Service.ListarPorEmpresa(DataSet.FieldByName('id').AsInteger, qryLancamentos);
    finally
      Service.Free;
    end;
  end;
end;

end.
