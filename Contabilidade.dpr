program Contabilidade;

uses
  Vcl.Forms,
  TelaPrincipal in 'TelaPrincipal.pas' {Form1},
  uEmpresa in 'uEmpresa.pas',
  uEmpresaService in 'uEmpresaService.pas',
  uLancamentoService in 'uLancamentoService.pas',
  uLancamento in 'uLancamento.pas',
  DataModule in 'DataModule.pas' {dtmPrincipal: TDataModule},
  RepositorioEmpresa in 'RepositorioEmpresa.pas',
  RepositorioLancamento in 'RepositorioLancamento.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdtmPrincipal, dtmPrincipal);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
