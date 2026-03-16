unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.Mask, Vcl.DBCtrls, Vcl.Buttons, System.JSON, FireDAC.Comp.Client,
  uEmpresa, uEmpresaService, uLancamento, uLancamentoService, Vcl.ComCtrls, DataModule;

type
  TForm1 = class(TForm)
    pnlTitulo: TPanel;
    pnlEmpresa: TPanel;
    lblTituloSistema: TLabel;
    lblEmpresa: TLabel;
    pnlLancamentosContabeis: TPanel;
    DBGrid1: TDBGrid;
    lblCNPJ: TLabel;
    lblCEP: TLabel;
    DBGrid2: TDBGrid;
    edtCEP: TEdit;
    btnConsultaCep: TButton;
    edtNome: TEdit;
    edtLogradouro: TEdit;
    btnSalvar: TButton;
    btnEditarEmpresa: TButton;
    btnExcluirEmpresa: TButton;
    lblEmpresaTitulo: TLabel;
    edtCNPJ: TEdit;
    lblEndereco: TLabel;
    edtValor: TEdit;
    edtHistorico: TEdit;
    cbTipo: TComboBox;
    btnLancar: TButton;
    btnEditarLancamento: TButton;
    btnExcluirLancamento: TButton;
    lblData: TLabel;
    lblValor: TLabel;
    lblLancamentoTitulo: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    btnSalvarLancamento: TButton;
    btnCancelarLancamento: TButton;
    dtpData: TDateTimePicker;
    btnNovo: TButton;
    btnCancelar: TButton;
    procedure FormCreate(Sender: TObject);
    { Eventos de Empresa }
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnEditarEmpresaClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnExcluirEmpresaClick(Sender: TObject);
    procedure btnConsultaCepClick(Sender: TObject);
    { Eventos de Lançamento }
    procedure btnLancarClick(Sender: TObject);
    procedure btnSalvarLancamentoClick(Sender: TObject);
    procedure btnEditarLancamentoClick(Sender: TObject);
    procedure btnCancelarLancamentoClick(Sender: TObject);
    procedure btnExcluirLancamentoClick(Sender: TObject);
  private
    FIdEmpresaSelecionada: Integer;
    FIdLancamentoSelecionado: Integer;
    { Métodos Auxiliares }
    procedure ControlarBotoes(AEditando: Boolean);
    procedure ControlarBotoesLancamento(AEditando: Boolean);
    procedure LimparCamposEmpresa;
    procedure LimparCamposLancamento;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

{ --- Inicialização do Formulário --- }
procedure TForm1.FormCreate(Sender: TObject);
begin
  ControlarBotoes(False);
  ControlarBotoesLancamento(False);
end;

{ --- Controle de Ativação dos Botões de Empresa --- }
procedure TForm1.ControlarBotoes(AEditando: Boolean);
begin
  edtNome.Enabled        := AEditando;
  edtCNPJ.Enabled        := AEditando;
  edtCEP.Enabled         := AEditando;
  edtLogradouro.Enabled  := AEditando;
  btnConsultaCep.Enabled := AEditando;

  btnSalvar.Enabled      := AEditando;
  btnCancelar.Enabled    := AEditando;

  btnNovo.Enabled           := not AEditando;
  btnEditarEmpresa.Enabled  := not AEditando;
  btnExcluirEmpresa.Enabled := not AEditando;

  DBGrid1.Enabled := not AEditando;
end;

{ --- Controle de Ativação dos Botões de Lançamento --- }
procedure TForm1.ControlarBotoesLancamento(AEditando: Boolean);
begin
  dtpData.Enabled      := AEditando;
  cbTipo.Enabled       := AEditando;
  edtValor.Enabled     := AEditando;
  edtHistorico.Enabled := AEditando;

  btnSalvarLancamento.Enabled   := AEditando;
  btnCancelarLancamento.Enabled := AEditando;

  btnLancar.Enabled            := not AEditando;
  btnEditarLancamento.Enabled  := not AEditando;
  btnExcluirLancamento.Enabled := not AEditando;

  DBGrid2.Enabled := not AEditando;
end;

{ --- Limpeza dos Campos de Cadastro de Empresa --- }
procedure TForm1.LimparCamposEmpresa;
begin
  edtNome.Clear;
  edtCNPJ.Clear;
  edtCEP.Clear;
  edtLogradouro.Clear;
  FIdEmpresaSelecionada := 0;
end;

{ --- Limpeza dos Campos de Cadastro de Lançamento --- }
procedure TForm1.LimparCamposLancamento;
begin
  edtHistorico.Clear;
  edtValor.Clear;
  cbTipo.ItemIndex := -1;
  dtpData.Date := Date;
  FIdLancamentoSelecionado := 0;
end;

{ --- Ação para Iniciar Novo Cadastro de Empresa --- }
procedure TForm1.btnNovoClick(Sender: TObject);
begin
  LimparCamposEmpresa;
  ControlarBotoes(True);
  edtNome.SetFocus;
end;

{ --- Ação para Salvar ou Atualizar Empresa --- }
procedure TForm1.btnSalvarClick(Sender: TObject);
var
  Emp: TEmpresa;
  Serv: TEmpresaService;
begin
  Emp := TEmpresa.Create;
  Serv := TEmpresaService.Create(dtmPrincipal.fdConnection);
  try
    Emp.Id := FIdEmpresaSelecionada;
    Emp.Nome := edtNome.Text;
    Emp.CNPJ := edtCNPJ.Text;
    Emp.CEP := edtCEP.Text;
    Emp.Logradouro := edtLogradouro.Text;

    if Serv.Salvar(Emp) then
    begin
      ShowMessage('Empresa gravada com sucesso!');
      Serv.Listar(dtmPrincipal.qryEmpresa);
      LimparCamposEmpresa;
      ControlarBotoes(False);
    end;
  finally
    Emp.Free;
    Serv.Free;
  end;
end;

{ --- Ação para Editar Empresa Selecionada --- }
procedure TForm1.btnEditarEmpresaClick(Sender: TObject);
begin
  if dtmPrincipal.qryEmpresa.IsEmpty then Exit;

  FIdEmpresaSelecionada := dtmPrincipal.qryEmpresa.FieldByName('id').AsInteger;
  edtNome.Text := dtmPrincipal.qryEmpresa.FieldByName('nome').AsString;
  edtCNPJ.Text := dtmPrincipal.qryEmpresa.FieldByName('cnpj').AsString;
  edtCEP.Text := dtmPrincipal.qryEmpresa.FieldByName('cep').AsString;
  edtLogradouro.Text := dtmPrincipal.qryEmpresa.FieldByName('logradouro').AsString;

  ControlarBotoes(True);
  edtNome.SetFocus;
end;

{ --- Ação para Cancelar Operação de Empresa --- }
procedure TForm1.btnCancelarClick(Sender: TObject);
begin
  LimparCamposEmpresa;
  ControlarBotoes(False);
end;

{ --- Ação para Excluir Empresa Selecionada --- }
procedure TForm1.btnExcluirEmpresaClick(Sender: TObject);
var
  Serv: TEmpresaService;
begin
  if MessageDlg('Excluir empresa e todos os seus lançamentos?', mtWarning, [mbYes, mbNo], 0) = mrYes then
  begin
    Serv := TEmpresaService.Create(dtmPrincipal.fdConnection);
    try
      Serv.Excluir(dtmPrincipal.qryEmpresa.FieldByName('id').AsInteger);
      Serv.Listar(dtmPrincipal.qryEmpresa);
    finally
      Serv.Free;
    end;
  end;
end;

{ --- Consulta de Endereço via API ViaCEP --- }
procedure TForm1.btnConsultaCepClick(Sender: TObject);
begin
  if Length(Trim(edtCEP.Text)) <> 8 then
  begin
    ShowMessage('CEP inválido.');
    Exit;
  end;

  dtmPrincipal.RESTClient1.BaseURL := 'https://viacep.com.br/ws/' + edtCEP.Text + '/json/';
  try
    dtmPrincipal.RESTRequest1.Execute;
    if not dtmPrincipal.RESTResponse1.Content.Contains('"erro": true') then
      edtLogradouro.Text := dtmPrincipal.RESTResponse1.JSONValue.GetValue<string>('logradouro')
    else
      ShowMessage('CEP não localizado.');
  except
    on E: Exception do ShowMessage('Erro na API: ' + E.Message);
  end;
end;

{ --- Ação para Iniciar Novo Lançamento --- }
procedure TForm1.btnLancarClick(Sender: TObject);
begin
  if dtmPrincipal.qryEmpresa.IsEmpty then
  begin
    ShowMessage('Selecione uma empresa primeiro!');
    Exit;
  end;

  LimparCamposLancamento;
  ControlarBotoesLancamento(True);
  dtpData.SetFocus;
end;

{ --- Ação para Salvar ou Atualizar Lançamento --- }
procedure TForm1.btnSalvarLancamentoClick(Sender: TObject);
var
  Lanc: TLancamento;
  Serv: TLancamentoService;
  IdEmpresaAtual: Integer;
begin
  IdEmpresaAtual := dtmPrincipal.qryEmpresa.FieldByName('id').AsInteger;
  Lanc := TLancamento.Create;
  Serv := TLancamentoService.Create(dtmPrincipal.fdConnection);
  try
    Lanc.Id := FIdLancamentoSelecionado;
    Lanc.IdEmpresa := IdEmpresaAtual;
    Lanc.Descricao := edtHistorico.Text;
    Lanc.Valor     := StrToFloatDef(edtValor.Text, 0);
    Lanc.Tipo      := cbTipo.Text;
    Lanc.Data      := dtpData.Date;

    if Serv.Salvar(Lanc) then
    begin
      Serv.ListarPorEmpresa(IdEmpresaAtual, dtmPrincipal.qryLancamentos);
      ShowMessage('Lançamento registrado!');
      LimparCamposLancamento;
      ControlarBotoesLancamento(False);
    end;
  finally
    Lanc.Free;
    Serv.Free;
  end;
end;

{ --- Ação para Editar Lançamento Selecionado --- }
procedure TForm1.btnEditarLancamentoClick(Sender: TObject);
begin
  if dtmPrincipal.qryLancamentos.IsEmpty then Exit;

  FIdLancamentoSelecionado := dtmPrincipal.qryLancamentos.FieldByName('id').AsInteger;
  dtpData.Date      := dtmPrincipal.qryLancamentos.FieldByName('data_lancamento').AsDateTime;
  edtValor.Text     := dtmPrincipal.qryLancamentos.FieldByName('valor').AsString;
  edtHistorico.Text := dtmPrincipal.qryLancamentos.FieldByName('descricao').AsString;
  cbTipo.Text       := dtmPrincipal.qryLancamentos.FieldByName('tipo').AsString;

  ControlarBotoesLancamento(True);
  dtpData.SetFocus;
end;

{ --- Ação para Cancelar Operação de Lançamento --- }
procedure TForm1.btnCancelarLancamentoClick(Sender: TObject);
begin
  LimparCamposLancamento;
  ControlarBotoesLancamento(False);
end;

{ --- Ação para Excluir Lançamento Selecionado --- }
procedure TForm1.btnExcluirLancamentoClick(Sender: TObject);
var
  Serv: TLancamentoService;
begin
  if MessageDlg('Excluir lançamento?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    Serv := TLancamentoService.Create(dtmPrincipal.fdConnection);
    try
      Serv.Excluir(dtmPrincipal.qryLancamentos.FieldByName('id').AsInteger);
      Serv.ListarPorEmpresa(dtmPrincipal.qryEmpresa.FieldByName('id').AsInteger, dtmPrincipal.qryLancamentos);
    finally
      Serv.Free;
    end;
  end;
end;

end.
