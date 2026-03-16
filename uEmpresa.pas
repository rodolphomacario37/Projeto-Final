unit uEmpresa;

interface

type
  TEmpresa = class
  private
    FId: Integer;
    FNome: string;
    FCNPJ: string;
    FCEP: string;
    FLogradouro: string;
  public
    property Id: Integer read FId write FId;
    property Nome: string read FNome write FNome;
    property CNPJ: string read FCNPJ write FCNPJ;
    property CEP: string read FCEP write FCEP;
    property Logradouro: string read FLogradouro write FLogradouro;
  end;

implementation

end.
