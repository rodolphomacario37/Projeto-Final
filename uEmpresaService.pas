unit uEmpresaService;

interface

uses
  System.SysUtils, FireDAC.Comp.Client, uEmpresa, Data.DB;

type
  TEmpresaService = class
  private
    FQuery: TFDQuery;
  public
    constructor Create(AConn: TFDConnection);
    destructor Destroy; override;
    function Salvar(AEmpresa: TEmpresa): Boolean;
    function Excluir(AId: Integer): Boolean;
    procedure Listar(AQry: TFDQuery);
  end;

implementation

constructor TEmpresaService.Create(AConn: TFDConnection);
begin
  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := AConn;
end;

destructor TEmpresaService.Destroy;
begin
  FQuery.Free;
  inherited;
end;

procedure TEmpresaService.Listar(AQry: TFDQuery);
begin
  AQry.Close;
  AQry.SQL.Text := 'SELECT * FROM empresa ORDER BY nome';
  AQry.Open;
end;

function TEmpresaService.Salvar(AEmpresa: TEmpresa): Boolean;
begin
  FQuery.Close;
  if AEmpresa.Id = 0 then
    FQuery.SQL.Text := 'INSERT INTO empresa (nome, cnpj, cep, logradouro) VALUES (:nome, :cnpj, :cep, :logradouro)'
  else
  begin
    FQuery.SQL.Text := 'UPDATE empresa SET nome = :nome, cnpj = :cnpj, cep = :cep, logradouro = :logradouro WHERE id = :id';
    FQuery.ParamByName('id').AsInteger := AEmpresa.Id;
  end;

  FQuery.ParamByName('nome').AsString := AEmpresa.Nome;
  FQuery.ParamByName('cnpj').AsString := AEmpresa.CNPJ;
  FQuery.ParamByName('cep').AsString := AEmpresa.CEP;
  FQuery.ParamByName('logradouro').AsString := AEmpresa.Logradouro;

  try
    FQuery.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TEmpresaService.Excluir(AId: Integer): Boolean;
begin
  FQuery.Connection.StartTransaction;
  try
    FQuery.ExecSQL('DELETE FROM lancamento WHERE id_empresa = ' + IntToStr(AId));
    FQuery.ExecSQL('DELETE FROM empresa WHERE id = ' + IntToStr(AId));
    FQuery.Connection.Commit;
    Result := True;
  except
    FQuery.Connection.Rollback;
    raise;
  end;
end;

end.
