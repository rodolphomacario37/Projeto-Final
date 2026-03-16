unit uLancamento;

interface

type
  TLancamento = class
  private
    FId: Integer;
    FIdEmpresa: Integer;
    FDescricao: string;
    FValor: Double;
    FTipo: string;
    FData: TDateTime;
  public
    property Id: Integer read FId write FId;
    property IdEmpresa: Integer read FIdEmpresa write FIdEmpresa;
    property Descricao: string read FDescricao write FDescricao;
    property Valor: Double read FValor write FValor;
    property Tipo: string read FTipo write FTipo;
    property Data: TDateTime read FData write FData;
  end;

implementation

end.
