unit uLancamentoService;

interface

uses
  System.SysUtils, FireDAC.Comp.Client, Data.DB, uLancamento;

type
  TLancamentoService = class
  private
    FQuery: TFDQuery;
  public
    constructor Create(AConn: TFDConnection);
    destructor Destroy; override;
    procedure ListarPorEmpresa(AIdEmpresa: Integer; AQry: TFDQuery);
    function Salvar(ALancamento: TLancamento): Boolean;
    function Excluir(AId: Integer): Boolean;
  end;

implementation

constructor TLancamentoService.Create(AConn: TFDConnection);
begin
  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := AConn;
end;

destructor TLancamentoService.Destroy;
begin
  FQuery.Free;
  inherited;
end;

procedure TLancamentoService.ListarPorEmpresa(AIdEmpresa: Integer; AQry: TFDQuery);
begin
  AQry.Close;
  AQry.ParamByName('id').AsInteger := AIdEmpresa;
  AQry.Open;
end;

function TLancamentoService.Salvar(ALancamento: TLancamento): Boolean;
begin
  FQuery.Close;
  if ALancamento.Id = 0 then
    FQuery.SQL.Text := 'INSERT INTO lancamento (id_empresa, descricao, valor, tipo, data_lancamento) ' +
                       'VALUES (:id_empresa, :descricao, :valor, :tipo, :data)'
  else
    FQuery.SQL.Text := 'UPDATE lancamento SET descricao = :descricao, valor = :valor, data_lancamento :data ' +
                       'tipo = :tipo WHERE id = :id';

  FQuery.ParamByName('descricao').AsString := ALancamento.Descricao;
  FQuery.ParamByName('valor').AsFloat := ALancamento.Valor;
  FQuery.ParamByName('tipo').AsString := ALancamento.Tipo;
  FQuery.ParamByName('data').AsDate := ALancamento.Data;

  if ALancamento.Id = 0 then
  begin
    FQuery.ParamByName('id_empresa').AsInteger := ALancamento.IdEmpresa;
  end
  else
    FQuery.ParamByName('id').AsInteger := ALancamento.Id;

  try
    FQuery.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TLancamentoService.Excluir(AId: Integer): Boolean;
begin
  FQuery.SQL.Text := 'DELETE FROM lancamento WHERE id = :id';
  FQuery.ParamByName('id').AsInteger := AId;
  try
    FQuery.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

end.
