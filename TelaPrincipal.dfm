object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 633
  ClientWidth = 1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlTitulo: TPanel
    Left = 0
    Top = 0
    Width = 1077
    Height = 63
    Align = alTop
    TabOrder = 0
    object lblTituloSistema: TLabel
      Left = 804
      Top = 0
      Width = 200
      Height = 37
      Caption = 'Sistema Cont'#225'bil'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = 37
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblEmpresaTitulo: TLabel
      Left = 306
      Top = 32
      Width = 88
      Height = 31
      Caption = 'Empresa'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = 31
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlEmpresa: TPanel
    Left = 0
    Top = 63
    Width = 1077
    Height = 290
    Align = alTop
    TabOrder = 1
    object lblEmpresa: TLabel
      Left = 5
      Top = 6
      Width = 84
      Height = 15
      Caption = 'Empresa Nome:'
    end
    object lblCNPJ: TLabel
      Left = 59
      Top = 38
      Width = 30
      Height = 15
      Caption = 'CNPJ:'
    end
    object lblCEP: TLabel
      Left = 65
      Top = 67
      Width = 24
      Height = 15
      Caption = 'CEP:'
    end
    object lblEndereco: TLabel
      Left = 37
      Top = 96
      Width = 52
      Height = 15
      Caption = 'Endere'#231'o:'
    end
    object DBGrid1: TDBGrid
      Left = 5
      Top = 122
      Width = 1006
      Height = 120
      DataSource = dtmPrincipal.dsEmpresa
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'nome'
          Title.Caption = 'Nome'
          Width = 250
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'cnpj'
          Title.Caption = 'CNPJ'
          Width = 237
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'cep'
          Title.Caption = 'CEP'
          Width = 73
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'logradouro'
          Title.Caption = 'Endere'#231'o'
          Width = 730
          Visible = True
        end>
    end
    object edtCEP: TEdit
      Left = 93
      Top = 64
      Width = 121
      Height = 23
      TabOrder = 1
    end
    object btnConsultaCep: TButton
      Left = 220
      Top = 64
      Width = 41
      Height = 22
      Caption = 'Buscar'
      TabOrder = 2
      OnClick = btnConsultaCepClick
    end
    object edtNome: TEdit
      Left = 93
      Top = 6
      Width = 121
      Height = 23
      TabOrder = 3
    end
    object edtLogradouro: TEdit
      Left = 93
      Top = 93
      Width = 121
      Height = 23
      TabOrder = 4
    end
    object btnSalvar: TButton
      Left = 857
      Top = 91
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 5
      OnClick = btnSalvarClick
    end
    object btnEditarEmpresa: TButton
      Left = 857
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Editar'
      TabOrder = 6
      OnClick = btnEditarEmpresaClick
    end
    object btnExcluirEmpresa: TButton
      Left = 938
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excluir'
      TabOrder = 7
      OnClick = btnExcluirEmpresaClick
    end
    object edtCNPJ: TEdit
      Left = 93
      Top = 35
      Width = 121
      Height = 23
      TabOrder = 8
    end
    object btnNovo: TButton
      Left = 776
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Novo'
      TabOrder = 9
      OnClick = btnNovoClick
    end
    object btnCancelar: TButton
      Left = 938
      Top = 91
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 10
      OnClick = btnCancelarClick
    end
  end
  object pnlLancamentosContabeis: TPanel
    Left = 0
    Top = 353
    Width = 1077
    Height = 280
    Align = alClient
    TabOrder = 2
    object lblData: TLabel
      Left = 575
      Top = 64
      Width = 27
      Height = 15
      Caption = 'Data:'
    end
    object lblValor: TLabel
      Left = 573
      Top = 93
      Width = 29
      Height = 15
      Caption = 'Valor:'
    end
    object lblLancamentoTitulo: TLabel
      Left = 220
      Top = 6
      Width = 234
      Height = 31
      Caption = 'Lan'#231'amentos Empresa:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = 31
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 761
      Top = 64
      Width = 27
      Height = 15
      Caption = 'Tipo:'
    end
    object Label2: TLabel
      Left = 737
      Top = 93
      Width = 51
      Height = 15
      Caption = 'Hist'#243'rico:'
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 144
      Width = 1075
      Height = 135
      Align = alBottom
      DataSource = dtmPrincipal.dsLancamentos
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'data_lancamento'
          Title.Caption = 'Data'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'valor'
          Title.Caption = 'Valor'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'tipo'
          Title.Caption = 'Tipo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'descricao'
          Title.Caption = 'Hist'#243'rico'
          Width = 500
          Visible = True
        end>
    end
    object edtValor: TEdit
      Left = 608
      Top = 93
      Width = 121
      Height = 23
      TabOrder = 1
    end
    object edtHistorico: TEdit
      Left = 794
      Top = 93
      Width = 121
      Height = 23
      TabOrder = 2
    end
    object cbTipo: TComboBox
      Left = 794
      Top = 64
      Width = 121
      Height = 23
      Style = csDropDownList
      TabOrder = 3
      Items.Strings = (
        'D'
        'C')
    end
    object btnLancar: TButton
      Left = 602
      Top = 14
      Width = 75
      Height = 25
      Caption = 'Lan'#231'ar'
      TabOrder = 4
      OnClick = btnLancarClick
    end
    object btnEditarLancamento: TButton
      Left = 683
      Top = 13
      Width = 75
      Height = 25
      Caption = 'Editar'
      TabOrder = 5
      OnClick = btnEditarLancamentoClick
    end
    object btnExcluirLancamento: TButton
      Left = 764
      Top = 12
      Width = 75
      Height = 25
      Caption = 'Excluir'
      TabOrder = 6
      OnClick = btnExcluirLancamentoClick
    end
    object btnSalvarLancamento: TButton
      Left = 921
      Top = 113
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 7
      OnClick = btnSalvarLancamentoClick
    end
    object btnCancelarLancamento: TButton
      Left = 1002
      Top = 113
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 8
      OnClick = btnCancelarLancamentoClick
    end
    object dtpData: TDateTimePicker
      Left = 608
      Top = 64
      Width = 121
      Height = 23
      Date = 46096.000000000000000000
      Time = 0.905408194441406500
      TabOrder = 9
    end
  end
end
