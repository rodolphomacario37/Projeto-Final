object dtmPrincipal: TdtmPrincipal
  Height = 600
  Width = 800
  object fdConnection: TFDConnection
    Params.Strings = (
      'Database=Sistema'
      'User_Name=postgres'
      'Password=#abc123#'
      'DriverID=PG')
    Connected = True
    Left = 51
    Top = 77
  end
  object fdDriverLink: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files (x86)\PostgreSQL\psqlODBC\bin\libpq.dll'
    Left = 173
    Top = 77
  end
  object qryEmpresa: TFDQuery
    Active = True
    AfterScroll = qryEmpresaAfterScroll
    Connection = fdConnection
    SQL.Strings = (
      'SELECT * FROM empresa ORDER BY id')
    Left = 46
    Top = 173
    object qryEmpresaid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryEmpresanome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 100
    end
    object qryEmpresacnpj: TWideStringField
      FieldName = 'cnpj'
      Origin = 'cnpj'
      Size = 18
    end
    object qryEmpresacep: TWideStringField
      FieldName = 'cep'
      Origin = 'cep'
      Size = 9
    end
    object qryEmpresalogradouro: TWideStringField
      FieldName = 'logradouro'
      Origin = 'logradouro'
      Size = 100
    end
  end
  object qryLancamentos: TFDQuery
    Active = True
    IndexFieldNames = 'id_empresa'
    MasterSource = dsEmpresa
    MasterFields = 'id'
    DetailFields = 'id'
    Connection = fdConnection
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT * FROM lancamento WHERE id_empresa = :id')
    Left = 160
    Top = 163
    ParamData = <
      item
        Position = 1
        Name = 'id'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
    object qryLancamentosid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryLancamentosid_empresa: TIntegerField
      FieldName = 'id_empresa'
      Origin = 'id_empresa'
    end
    object qryLancamentosdata_lancamento: TDateField
      FieldName = 'data_lancamento'
      Origin = 'data_lancamento'
    end
    object qryLancamentosdescricao: TWideStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 200
    end
    object qryLancamentosvalor: TBCDField
      FieldName = 'valor'
      Origin = 'valor'
      Precision = 10
      Size = 2
    end
    object qryLancamentostipo: TWideStringField
      FieldName = 'tipo'
      Origin = 'tipo'
      FixedChar = True
      Size = 1
    end
  end
  object dsLancamentos: TDataSource
    DataSet = qryLancamentos
    Left = 160
    Top = 257
  end
  object dsEmpresa: TDataSource
    DataSet = qryEmpresa
    Left = 43
    Top = 258
  end
  object RESTResponse1: TRESTResponse
    Left = 198
    Top = 359
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 109
    Top = 359
  end
  object RESTClient1: TRESTClient
    Params = <>
    SynchronizedEvents = False
    Left = 26
    Top = 359
  end
end
