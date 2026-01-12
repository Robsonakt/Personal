object dmConexoes: TdmConexoes
  OldCreateOrder = False
  Height = 439
  Width = 651
  object conPersonal: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@66E$Y$;Persist Security Info=True;' +
      'User ID=sa;Initial Catalog=PERSONAL;Data Source=IMPORTACAO\SQL20' +
      '19;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4' +
      '096;Workstation ID=DEV3;Use Encryption for Data=False;Tag with c' +
      'olumn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 40
    Top = 16
  end
  object qrMedidas: TADOQuery
    Connection = conPersonal
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM MesAvalia')
    Left = 37
    Top = 120
    object qrMedidasnome: TWideStringField
      FieldName = 'nome'
      FixedChar = True
      Size = 100
    end
    object qrMedidasendereco: TWideStringField
      FieldName = 'endereco'
      FixedChar = True
      Size = 100
    end
    object qrMedidasvalor: TIntegerField
      FieldName = 'valor'
    end
    object qrMedidascpf: TStringField
      FieldName = 'cpf'
      Size = 50
    end
    object qrMedidasrg: TStringField
      FieldName = 'rg'
      Size = 50
    end
    object qrMedidasproduto: TWideStringField
      FieldName = 'produto'
      FixedChar = True
      Size = 10
    end
    object qrMedidasIDCod: TIntegerField
      FieldName = 'IDCod'
    end
    object qrMedidastelefone: TStringField
      FieldName = 'telefone'
      Size = 50
    end
    object qrMedidasDataNascimentoCliente: TDateTimeField
      FieldName = 'DataNascimentoCliente'
    end
    object qrMedidasnumeroresidencia: TIntegerField
      FieldName = 'numeroresidencia'
    end
    object qrMedidasvalorfiado: TBCDField
      FieldName = 'valorfiado'
      Precision = 10
      Size = 2
    end
    object qrMedidaspeso: TBCDField
      FieldName = 'peso'
      Precision = 3
      Size = 2
    end
    object qrMedidasOmbro: TBCDField
      FieldName = 'Ombro'
      Precision = 3
      Size = 2
    end
    object qrMedidasTorax: TBCDField
      FieldName = 'Torax'
      Precision = 3
      Size = 2
    end
    object qrMedidasBracoDireitorelaxado: TBCDField
      FieldName = 'BracoDireitorelaxado'
      Precision = 3
      Size = 2
    end
    object qrMedidasBracoDireitoContraido: TBCDField
      FieldName = 'BracoDireitoContraido'
      Precision = 3
      Size = 2
    end
    object qrMedidasBracoEsquerdoRelaxado: TBCDField
      FieldName = 'BracoEsquerdoRelaxado'
      Precision = 3
      Size = 2
    end
    object qrMedidasBracoEsquerdoContraido: TBCDField
      FieldName = 'BracoEsquerdoContraido'
      Precision = 3
      Size = 2
    end
    object qrMedidasCintura: TBCDField
      FieldName = 'Cintura'
      Precision = 3
      Size = 2
    end
    object qrMedidasAbdomen: TBCDField
      FieldName = 'Abdomen'
      Precision = 3
      Size = 2
    end
    object qrMedidasQuadril: TBCDField
      FieldName = 'Quadril'
      Precision = 3
      Size = 2
    end
    object qrMedidasCoxaMedialDireita: TBCDField
      FieldName = 'CoxaMedialDireita'
      Precision = 3
      Size = 2
    end
    object qrMedidasCoxaMedialEsquerda: TBCDField
      FieldName = 'CoxaMedialEsquerda'
      Precision = 3
      Size = 2
    end
    object qrMedidasPanturrilhaDireita: TBCDField
      FieldName = 'PanturrilhaDireita'
      Precision = 3
      Size = 2
    end
    object qrMedidasPanturilhaEsquerda: TBCDField
      FieldName = 'PanturilhaEsquerda'
      Precision = 3
      Size = 2
    end
    object qrMedidasDataAtualizacao: TDateTimeField
      FieldName = 'DataAtualizacao'
    end
    object qrMedidasMesAvaliacao: TDateTimeField
      FieldName = 'MesAvaliacao'
    end
  end
  object qrCliente: TADOQuery
    Active = True
    Connection = conPersonal
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM CadastroAlunos WHERE (CODIGO IS NOT NULL)'
      '')
    Left = 37
    Top = 72
    object qrClientenome: TWideStringField
      FieldName = 'nome'
      FixedChar = True
      Size = 100
    end
    object qrClienteendereco: TWideStringField
      FieldName = 'endereco'
      FixedChar = True
      Size = 100
    end
    object qrClientevalor: TIntegerField
      FieldName = 'valor'
    end
    object qrClientecpf: TStringField
      FieldName = 'cpf'
      Size = 50
    end
    object qrClienterg: TStringField
      FieldName = 'rg'
      Size = 50
    end
    object qrClienteproduto: TWideStringField
      FieldName = 'produto'
      FixedChar = True
      Size = 10
    end
    object qrClientecodigo: TAutoIncField
      FieldName = 'codigo'
      ReadOnly = True
    end
    object qrClientetelefone: TStringField
      FieldName = 'telefone'
      Size = 50
    end
    object qrClienteDataNascimentoCliente: TDateTimeField
      FieldName = 'DataNascimentoCliente'
    end
    object qrClientenumeroresidencia: TIntegerField
      FieldName = 'numeroresidencia'
    end
    object qrClientevalorfiado: TBCDField
      FieldName = 'valorfiado'
      Precision = 10
      Size = 2
    end
    object qrClienteDataAtualizacao: TDateTimeField
      FieldName = 'DataAtualizacao'
    end
  end
  object vwGerarNumCliente: TADOQuery
    Parameters = <>
    Left = 240
    Top = 16
  end
  object qrCadastro: TADOQuery
    Connection = conPersonal
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM [PERSONAL].[dbo].[CadastroAlunos]')
    Left = 253
    Top = 264
    object qrCadastronome: TWideStringField
      FieldName = 'nome'
      FixedChar = True
      Size = 100
    end
    object qrCadastroendereco: TWideStringField
      FieldName = 'endereco'
      FixedChar = True
      Size = 100
    end
    object qrCadastrovalor: TIntegerField
      FieldName = 'valor'
    end
    object qrCadastrocpf: TStringField
      FieldName = 'cpf'
      Size = 50
    end
    object qrCadastrorg: TStringField
      FieldName = 'rg'
      Size = 50
    end
    object qrCadastroproduto: TWideStringField
      FieldName = 'produto'
      FixedChar = True
      Size = 10
    end
    object qrCadastrocodigo: TAutoIncField
      FieldName = 'codigo'
      ReadOnly = True
    end
    object qrCadastrotelefone: TStringField
      FieldName = 'telefone'
      Size = 50
    end
    object qrCadastroDataNascimentoCliente: TDateTimeField
      FieldName = 'DataNascimentoCliente'
    end
    object qrCadastronumeroresidencia: TIntegerField
      FieldName = 'numeroresidencia'
    end
    object qrCadastrovalorfiado: TBCDField
      FieldName = 'valorfiado'
      Precision = 10
      Size = 2
    end
    object qrCadastropeso: TWideStringField
      FieldName = 'peso'
      FixedChar = True
      Size = 10
    end
    object qrCadastroOmbro: TWideStringField
      FieldName = 'Ombro'
      FixedChar = True
      Size = 10
    end
    object qrCadastroTorax: TWideStringField
      FieldName = 'Torax'
      FixedChar = True
      Size = 10
    end
    object qrCadastroBracoDireitorelaxado: TWideStringField
      FieldName = 'BracoDireitorelaxado'
      FixedChar = True
      Size = 10
    end
    object qrCadastroBracoDireitoContraido: TWideStringField
      FieldName = 'BracoDireitoContraido'
      FixedChar = True
      Size = 10
    end
    object qrCadastroBracoEsquerdoRelaxado: TWideStringField
      FieldName = 'BracoEsquerdoRelaxado'
      FixedChar = True
      Size = 10
    end
    object qrCadastroDataAtualizacao: TDateTimeField
      FieldName = 'DataAtualizacao'
    end
    object qrCadastroBracoEsquerdoContraido: TWideStringField
      FieldName = 'BracoEsquerdoContraido'
      FixedChar = True
      Size = 10
    end
    object qrCadastroCintura: TWideStringField
      FieldName = 'Cintura'
      FixedChar = True
      Size = 10
    end
    object qrCadastroAbdomen: TWideStringField
      FieldName = 'Abdomen'
      FixedChar = True
      Size = 10
    end
    object qrCadastroQuadril: TWideStringField
      FieldName = 'Quadril'
      FixedChar = True
      Size = 10
    end
    object qrCadastroCoxaMedialDireita: TWideStringField
      FieldName = 'CoxaMedialDireita'
      FixedChar = True
      Size = 10
    end
    object qrCadastroCoxaMedialEsquerda: TWideStringField
      FieldName = 'CoxaMedialEsquerda'
      FixedChar = True
      Size = 10
    end
    object qrCadastroPanturrilhaDireita: TWideStringField
      FieldName = 'PanturrilhaDireita'
      FixedChar = True
      Size = 10
    end
    object qrCadastroPanturilhaEsquerda: TWideStringField
      FieldName = 'PanturilhaEsquerda'
      FixedChar = True
      Size = 10
    end
  end
  object qrVendas: TADOQuery
    Connection = conPersonal
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *FROM [Controle_Comanda].[dbo].[Vendas]')
    Left = 333
    Top = 264
    object qrVendasCodCli: TIntegerField
      FieldName = 'CodCli'
    end
    object qrVendasData: TWideStringField
      FieldName = 'Data'
      FixedChar = True
      Size = 10
    end
    object qrVendasValorTotal: TBCDField
      FieldName = 'ValorTotal'
      currency = True
      Precision = 10
      Size = 2
    end
    object qrVendasValorRestante: TBCDField
      FieldName = 'ValorRestante'
      Precision = 10
      Size = 2
    end
    object qrVendasValorPago: TBCDField
      FieldName = 'ValorPago'
      Precision = 10
      Size = 2
    end
    object qrVendasDataVenda: TDateTimeField
      FieldName = 'DataVenda'
    end
    object qrVendasCodVenda: TIntegerField
      FieldName = 'CodVenda'
    end
    object qrVendasDescriProd: TStringField
      FieldName = 'DescriProd'
      Size = 50
    end
    object qrVendasQuantidade: TIntegerField
      FieldName = 'Quantidade'
    end
    object qrVendasValorProdUni: TBCDField
      FieldName = 'ValorProdUni'
      Precision = 10
      Size = 2
    end
  end
  object qrItensVenda: TADOQuery
    Connection = conPersonal
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *FROM [Controle_Comanda].[dbo].[ItensVenda]')
    Left = 413
    Top = 264
    object qrItensVendaCodigo: TIntegerField
      FieldName = 'Codigo'
    end
    object qrItensVendaCodItem: TIntegerField
      FieldName = 'CodItem'
    end
    object qrItensVendaCodVenda: TIntegerField
      FieldName = 'CodVenda'
    end
    object qrItensVendaDescricao: TStringField
      FieldName = 'Descricao'
      Size = 50
    end
    object qrItensVendaValorTotal: TBCDField
      FieldName = 'ValorTotal'
      Precision = 10
      Size = 2
    end
    object qrItensVendaQuantidade: TIntegerField
      FieldName = 'Quantidade'
    end
    object qrItensVendaValorProdUni: TBCDField
      FieldName = 'ValorProdUni'
      Precision = 10
      Size = 2
    end
    object qrItensVendaDataVenda: TDateTimeField
      FieldName = 'DataVenda'
    end
  end
  object dsMedidas: TDataSource
    DataSet = qrMedidas
    Left = 96
    Top = 120
  end
  object dsCliente: TDataSource
    DataSet = qrCliente
    Left = 96
    Top = 72
  end
  object dsConsulta: TDataSource
    DataSet = qrCliente
    Left = 296
    Top = 97
  end
end
