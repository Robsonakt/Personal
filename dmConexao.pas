unit dmConexao;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TdmConexoes = class(TDataModule)
    conPersonal: TADOConnection;
    qrMedidas: TADOQuery;
    qrCliente: TADOQuery;
    vwGerarNumCliente: TADOQuery;
    qrCadastro: TADOQuery;
    qrVendas: TADOQuery;
    qrVendasCodCli: TIntegerField;
    qrVendasData: TWideStringField;
    qrVendasValorTotal: TBCDField;
    qrVendasValorRestante: TBCDField;
    qrVendasValorPago: TBCDField;
    qrVendasDataVenda: TDateTimeField;
    qrVendasCodVenda: TIntegerField;
    qrVendasDescriProd: TStringField;
    qrVendasQuantidade: TIntegerField;
    qrVendasValorProdUni: TBCDField;
    qrItensVenda: TADOQuery;
    qrItensVendaCodigo: TIntegerField;
    qrItensVendaCodItem: TIntegerField;
    qrItensVendaCodVenda: TIntegerField;
    qrItensVendaDescricao: TStringField;
    qrItensVendaValorTotal: TBCDField;
    qrItensVendaQuantidade: TIntegerField;
    qrItensVendaValorProdUni: TBCDField;
    qrItensVendaDataVenda: TDateTimeField;
    dsMedidas: TDataSource;
    dsCliente: TDataSource;
    dsConsulta: TDataSource;
    qrCadastronome: TWideStringField;
    qrCadastroendereco: TWideStringField;
    qrCadastrovalor: TIntegerField;
    qrCadastrocpf: TStringField;
    qrCadastrorg: TStringField;
    qrCadastroproduto: TWideStringField;
    qrCadastrocodigo: TAutoIncField;
    qrCadastrotelefone: TStringField;
    qrCadastroDataNascimentoCliente: TDateTimeField;
    qrCadastronumeroresidencia: TIntegerField;
    qrCadastrovalorfiado: TBCDField;
    qrCadastropeso: TWideStringField;
    qrCadastroOmbro: TWideStringField;
    qrCadastroTorax: TWideStringField;
    qrCadastroBracoDireitorelaxado: TWideStringField;
    qrCadastroBracoDireitoContraido: TWideStringField;
    qrCadastroBracoEsquerdoRelaxado: TWideStringField;
    qrCadastroBracoEsquerdoContraido: TWideStringField;
    qrCadastroCintura: TWideStringField;
    qrCadastroAbdomen: TWideStringField;
    qrCadastroQuadril: TWideStringField;
    qrCadastroCoxaMedialDireita: TWideStringField;
    qrCadastroCoxaMedialEsquerda: TWideStringField;
    qrCadastroPanturrilhaDireita: TWideStringField;
    qrCadastroPanturilhaEsquerda: TWideStringField;
    qrCadastroDataAtualizacao: TDateTimeField;
    qrMedidasnome: TWideStringField;
    qrMedidasendereco: TWideStringField;
    qrMedidasvalor: TIntegerField;
    qrMedidascpf: TStringField;
    qrMedidasrg: TStringField;
    qrMedidasproduto: TWideStringField;
    qrMedidasIDCod: TIntegerField;
    qrMedidastelefone: TStringField;
    qrMedidasDataNascimentoCliente: TDateTimeField;
    qrMedidasnumeroresidencia: TIntegerField;
    qrMedidasvalorfiado: TBCDField;
    qrMedidaspeso: TBCDField;
    qrMedidasOmbro: TBCDField;
    qrMedidasTorax: TBCDField;
    qrMedidasBracoDireitorelaxado: TBCDField;
    qrMedidasBracoDireitoContraido: TBCDField;
    qrMedidasBracoEsquerdoRelaxado: TBCDField;
    qrMedidasBracoEsquerdoContraido: TBCDField;
    qrMedidasCintura: TBCDField;
    qrMedidasAbdomen: TBCDField;
    qrMedidasQuadril: TBCDField;
    qrMedidasCoxaMedialDireita: TBCDField;
    qrMedidasCoxaMedialEsquerda: TBCDField;
    qrMedidasPanturrilhaDireita: TBCDField;
    qrMedidasPanturilhaEsquerda: TBCDField;
    qrMedidasDataAtualizacao: TDateTimeField;
    qrMedidasMesAvaliacao: TDateTimeField;
    qrClientenome: TWideStringField;
    qrClienteendereco: TWideStringField;
    qrClientevalor: TIntegerField;
    qrClientecpf: TStringField;
    qrClienterg: TStringField;
    qrClienteproduto: TWideStringField;
    qrClientecodigo: TAutoIncField;
    qrClientetelefone: TStringField;
    qrClienteDataNascimentoCliente: TDateTimeField;
    qrClientenumeroresidencia: TIntegerField;
    qrClientevalorfiado: TBCDField;
    qrClienteDataAtualizacao: TDateTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConexoes: TdmConexoes;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
