unit untCadastroAluno;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.WinXPickers, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TfrmCadastroAluno = class(TForm)
    Panel1: TPanel;
    PnNovo: TPanel;
    PnEditar: TPanel;
    PnCancelar: TPanel;
    PnExcluir: TPanel;
    PnGravar: TPanel;
    PnSair: TPanel;
    PnUltimo: TPanel;
    PnProximo: TPanel;
    PnAnterior: TPanel;
    PnPrimeiro: TPanel;
    PnLocaliza: TPanel;
    Panel2: TPanel;
    lbEndereco: TLabel;
    LbNomeCli: TLabel;
    lbNumero: TLabel;
    lbNumeroTelefone: TLabel;
    LbDataNascCli: TLabel;
    lbDataUltAltera: TLabel;
    edtNomeCliente: TDBEdit;
    edtEndereco: TDBEdit;
    edtTel: TDBEdit;
    edtNResidente: TDBEdit;
    DBEdit6: TDBEdit;
    edtDataCri: TDatePicker;
    DatePicker1: TDatePicker;
    DataSource1: TDataSource;
    PnCadMedidas: TPanel;
    procedure PnSairClick(Sender: TObject);
    procedure PnNovoClick(Sender: TObject);
    procedure PnEditarClick(Sender: TObject);
    procedure PnCancelarClick(Sender: TObject);
    procedure PnExcluirClick(Sender: TObject);
    procedure PnGravarClick(Sender: TObject);
    procedure PnLocalizaClick(Sender: TObject);
    procedure PnPrimeiroClick(Sender: TObject);
    procedure PnAnteriorClick(Sender: TObject);
    procedure PnProximoClick(Sender: TObject);
    procedure PnUltimoClick(Sender: TObject);
    procedure PnNovoMouseLeave(Sender: TObject);
    procedure PnEditarMouseLeave(Sender: TObject);
    procedure PnEditarMouseEnter(Sender: TObject);
    procedure PnCancelarMouseEnter(Sender: TObject);
    procedure PnCancelarMouseLeave(Sender: TObject);
    procedure PnCadMedidasClick(Sender: TObject);
    procedure edtNomeClienteKeyPress(Sender: TObject; var Key: Char);
    procedure edtEnderecoKeyPress(Sender: TObject; var Key: Char);
    procedure edtNResidenteKeyPress(Sender: TObject; var Key: Char);
    procedure PnGravarMouseEnter(Sender: TObject);
    procedure PnGravarMouseLeave(Sender: TObject);
    procedure PnNovoMouseEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadastroAluno: TfrmCadastroAluno;

implementation

{$R *.dfm}

uses
DmConexao,untRelatorioMedidas,untLocalizaAluno, untCadastroMedidAlunos;

procedure TfrmCadastroAluno.edtEnderecoKeyPress(Sender: TObject; var Key: Char);
begin
      if key = #13 then
      edtNResidente.SetFocus;
end;

procedure TfrmCadastroAluno.edtNomeClienteKeyPress(Sender: TObject;
  var Key: Char);
begin
      if key = #13 then
    edtEndereco.SetFocus;
end;

procedure TfrmCadastroAluno.edtNResidenteKeyPress(Sender: TObject;
  var Key: Char);
begin
      if key = #13 then
      edtTel.SetFocus;
end;

procedure TfrmCadastroAluno.PnAnteriorClick(Sender: TObject);
begin
    with dmConexoes.qrCliente do
  begin
    if not Bof then
      Prior // Retrocede para o registro anterior
    else
      ShowMessage('Primeiro registro!');
  end;
end;

procedure TfrmCadastroAluno.PnCadMedidasClick(Sender: TObject);
begin
    Application.CreateForm(TfrmCadastroMedidasAlunos,frmCadastroMedidasAlunos);  //CRIA A TELA
    frmCadastroMedidasAlunos.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmCadastroMedidasAlunos.Free;

end;

procedure TfrmCadastroAluno.PnCancelarClick(Sender: TObject);
begin
  with dmConexoes do
  begin
    qrCliente.close;
    qrCliente.sql.clear;
    qrCliente.sql.Add('SELECT *  FROM [PERSONAL].[dbo].[CadastroAlunos]');
    qrCliente.open;
    qrCliente.First;

  end;

  begin
     MessageDlg('Cadastro cancelado', mtInformation, [mbOK], 0);
  end;

        PnEditar.Enabled     := true  ;
        PnExcluir.Enabled    := true  ;
        PnPrimeiro.Enabled   := true  ;
        PnAnterior.Enabled   := true  ;
        PnProximo.Enabled    := true  ;
        PnUltimo.Enabled     := true  ;
        PnCancelar.Enabled   := true  ;
        PnSair.Enabled       := true  ;
        PnGravar.Enabled     := false ;

        PnEditar.Font.Color      := 0;
        PnExcluir.Font.Color     := 0;
        PnPrimeiro.Font.Color    := 0;
        PnAnterior.Font.Color    := 0;
        PnProximo.Font.Color     := 0;
        PnUltimo.Font.Color      := 0;
        PnSair.Font.Color        := 0;
        PnGravar.Font.Color      := $00333333;

  // Habilita/Desabilita campos

  edtNomeCliente.Enabled   := not edtNomeCliente.Enabled ;
  edtEndereco.Enabled      := not edtEndereco.Enabled ;
 // edtCPF.Enabled           := not edtCPF.Enabled ;
  edtTel.Enabled           := not edtTel.Enabled ;
  edtNResidente.Enabled    := not edtNResidente.Enabled ;
  edtDataCri.Enabled       := not edtDataCri.Enabled ;
end;

procedure TfrmCadastroAluno.PnCancelarMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroAluno.PnCancelarMouseLeave(Sender: TObject);
begin
Tpanel(sender).Color :=$00666666;
TPanel(sender).Font.Color :=0;
end;

procedure TfrmCadastroAluno.PnEditarClick(Sender: TObject);
begin
  // Habilita/Desabilita campos
  edtNomeCliente.Enabled   := true;
  edtEndereco.Enabled      := true;
  edtTel.Enabled           := true;
  edtNResidente.Enabled    := true;
  edtDataCri.Enabled       := true;

  // Configura botões de ação
  PnGravar.Enabled := true;
  PnCancelar.Enabled := true;
  PnGravar.Font.Color := 0; // Preto
  PnCancelar.Font.Color := 0; // Preto

  // Desabilita PnEditar e configura cores
  PnEditar.Font.Color     := $00333333;
  PnExcluir.Font.Color    := $00333333;
  PnPrimeiro.Font.Color   := $00333333;
  PnAnterior.Font.Color   := $00333333;
  PnProximo.Font.Color    := $00333333;
  PnUltimo.Font.Color     := $00333333;

  // Outros componentes (verifique se há lógica faltando aqui)
  PnEditar.Enabled    := false;
  PnExcluir.Enabled   := false;
  PnPrimeiro.Enabled  := false;
  PnAnterior.Enabled  := false;
  PnProximo.Enabled   := false;
  PnUltimo.Enabled    := false;
end;

procedure TfrmCadastroAluno.PnEditarMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroAluno.PnEditarMouseLeave(Sender: TObject);
begin
TPanel(Sender).Color := $00666666;
TPanel(sender).Font.Color :=clBlack;
end;

procedure TfrmCadastroAluno.PnExcluirClick(Sender: TObject);
begin
  if MessageDlg('Deseja excluir este registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      // Exclui o registro atual diretamente
      dmConexoes.qrCliente.Delete;
      ShowMessage('Registro excluído com sucesso!');
    except
      on E: Exception do
        ShowMessage('Erro ao excluir: ' + E.Message);
    end;
  end;
end;

procedure TfrmCadastroAluno.PnGravarClick(Sender: TObject);
begin
     if Application.MessageBox('Deseja gravar o novo cliente?',
                            'Cadastro',
                            MB_YESNO + MB_ICONQUESTION) <> IDYES then
        begin
          PnGravar.Enabled := false;
          PnGravar.Font.Color := $00333333; // cinza
          edtNomeCliente.Enabled   := false;
          edtEndereco.Enabled      := false;
          edtTel.Enabled           := false;
          edtNResidente.Enabled    := false;
          edtDataCri.Enabled       := false;
          Exit; // usuário clicou em "Não", cancela a gravação
        end;

    edtNomeCliente.Enabled   := false;
    edtEndereco.Enabled      := false;
    edtTel.Enabled           := false;
    edtNResidente.Enabled    := false;
    edtDataCri.Enabled       := false;

  with dmConexoes do
    begin
        qrCliente.Edit;
        qrCliente.FieldByName('DataNascimentoCliente').AsDateTime                      := edtDatacri.Date;
             // Atribuindo a data e hora atual ao DatePicker
        qrCliente.FieldByName('DataAtualizacao').AsDateTime                            :=  DatePicker1.Date;
        qrCliente.post;

        application.MessageBox('Cliente Cadastrado com Sucesso','Cadastro  ',mb_ok+MB_ICONINFORMATION);

     end;


    PnCancelar.Enabled := true;
    PnGravar.Enabled := false;
    PnGravar.Font.Color := $00333333; // cinza
    PnCancelar.Font.Color := 0; // Preto
    PnPrimeiro.Font.Color := 0; // Preto
    PnAnterior.Font.Color := 0; // Preto
    PnProximo.Font.Color := 0; // Preto
    PnUltimo.Font.Color := 0; // Preto
    PnExcluir.Font.Color := 0; // Preto


    // Outros componentes (verifique se há lógica faltando aqui)
    PnEditar.Enabled    := true;
    PnExcluir.Enabled   := true;
    PnPrimeiro.Enabled  := true;
    PnAnterior.Enabled  := true;
    PnProximo.Enabled   := true;
    PnUltimo.Enabled    := true;
    PnSair.Enabled      := true;
end;

procedure TfrmCadastroAluno.PnGravarMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroAluno.PnGravarMouseLeave(Sender: TObject);
begin
TPanel(Sender).Color := $00666666;
TPanel(sender).Font.Color :=clBlack;
end;

procedure TfrmCadastroAluno.PnLocalizaClick(Sender: TObject);
begin
  dmConexoes.qrCliente.First;

    Application.CreateForm(TfrmLozalizaAluno,frmLozalizaAluno);  //CRIA A TELA
    frmLozalizaAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmLozalizaAluno.Free;

    PnLocaliza.ParentDoubleBuffered := False;
end;

procedure TfrmCadastroAluno.PnNovoClick(Sender: TObject);
begin
        with dmConexoes do
  begin
    qrCliente.close;
    qrCliente.sql.clear;
    qrCliente.sql.Add('SELECT * FROM [PERSONAL].[dbo].[CadastroAlunos]');
    qrCliente.open;
    qrCliente.First;


    qrCliente.Insert;

    PnEditar.Enabled      := not PnEditar.Enabled ;
    PnExcluir.Enabled     := not PnExcluir.Enabled ;
    PnPrimeiro.Enabled    := not PnPrimeiro.Enabled ;
    PnAnterior.Enabled    := not PnAnterior.Enabled ;
    PnProximo.Enabled     := not PnProximo.Enabled ;
    PnUltimo.Enabled      := not PnUltimo.Enabled ;
    PnSair.Enabled        := not PnSair.Enabled ;
    PnGravar.Enabled      := True;
    PnCancelar.Enabled    := True;


    PnEditar.Font.Color      := $00333333;
    PnExcluir.Font.Color     := $00333333;
    PnPrimeiro.Font.Color    := $00333333;
    PnAnterior.Font.Color    := $00333333;
    PnProximo.Font.Color     := $00333333;
    PnUltimo.Font.Color      := $00333333;
    PnSair.Font.Color        := $00333333;
    PnCancelar.Font.Color    := 0;
    PnGravar.Font.Color      := 0;


    edtNomeCliente.Enabled   := not edtNomeCliente.Enabled ;
    edtEndereco.Enabled      := not edtEndereco.Enabled ;
    edtTel.Enabled           := not edtTel.Enabled ;
    edtNResidente.Enabled    := not edtNResidente.Enabled ;
    edtDataCri.Enabled       := not edtDataCri.Enabled ;

    begin
      edtNomeCliente.SetFocus;
    end;

  end;
end;

procedure TfrmCadastroAluno.PnNovoMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroAluno.PnNovoMouseLeave(Sender: TObject);
begin
TPanel(Sender).Color := $00666666;
TPanel(sender).Font.Color :=clblack;
end;

procedure TfrmCadastroAluno.PnPrimeiroClick(Sender: TObject);
begin
  dmConexoes.qrCliente.First;
end;

procedure TfrmCadastroAluno.PnProximoClick(Sender: TObject);
begin
    with dmConexoes.qrCliente do
  begin
    if not Eof then
      Next // Move para o próximo registro
    else
      ShowMessage('Último registro!');
  end;
end;

procedure TfrmCadastroAluno.PnSairClick(Sender: TObject);
begin
close;
end;

procedure TfrmCadastroAluno.PnUltimoClick(Sender: TObject);
begin
    dmConexoes.qrCliente.Last;
end;

end.
