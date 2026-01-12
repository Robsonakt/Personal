unit untCadastroMedidAlunos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.WinXPickers, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, Vcl.ExtCtrls, Data.DB, Vcl.Imaging.pngimage;

type
  TfrmCadastroMedidasAlunos = class(TForm)
    Panel1: TPanel;
    PnEditar: TPanel;
    PnCancelar: TPanel;
    PnExcluir: TPanel;
    PnGravar: TPanel;
    PnSair: TPanel;
    PnRelatorio: TPanel;
    DataSource1: TDataSource;
    ScrollBox1: TScrollBox;
    Panel2: TPanel;
    Image1: TImage;
    Label3: TLabel;
    LbAbdomen: TLabel;
    LbBracDireiContra: TLabel;
    LbBracoDireiRelax: TLabel;
    LbBracoEsquerdContra: TLabel;
    LbBracoEsquerDoRelax: TLabel;
    LbCintura: TLabel;
    LbCodigoCliente: TLabel;
    LbCoxaMedEsq: TLabel;
    LbCoxaMediaDireita: TLabel;
    LbDataAvalia: TLabel;
    lbMedidas: TLabel;
    LbNomeCli: TLabel;
    LbOmbro: TLabel;
    LbPantuDire: TLabel;
    LbPantuEsq: TLabel;
    LbPeso: TLabel;
    LbQuadril: TLabel;
    LbTorax: TLabel;
    DatePicker1: TDatePicker;
    DbCodigo: TDBEdit;
    edtAbdo: TDBEdit;
    edtBracoDireitC: TDBEdit;
    edtBracoDireitR: TDBEdit;
    edtBracoEsqC: TDBEdit;
    edtBracoEsqR: TDBEdit;
    edtCint: TDBEdit;
    edtCoxaMedialEsq: TDBEdit;
    edtDataCri: TDatePicker;
    edtMedialDireit: TDBEdit;
    edtNomeCliente: TDBEdit;
    edtOmbro: TDBEdit;
    edtPantDireit: TDBEdit;
    edtPantEsq: TDBEdit;
    edtPeso: TDBEdit;
    edtQuadril: TDBEdit;
    edtTorax: TDBEdit;
    PnNovo: TPanel;
    procedure PnSairClick(Sender: TObject);
    procedure PnGravarClick(Sender: TObject);
    procedure PnNovoClick(Sender: TObject);
    procedure PnNovoMouseEnter(Sender: TObject);
    procedure PnNovoMouseLeave(Sender: TObject);
    procedure PnUltimoClick(Sender: TObject);
    procedure PnExcluirClick(Sender: TObject);
    procedure PnCancelarClick(Sender: TObject);
    procedure PnEditarClick(Sender: TObject);
    procedure PnAnteriorClick(Sender: TObject);
    procedure PnRelatorioClick(Sender: TObject);
    procedure PnEditarMouseLeave(Sender: TObject);
    procedure PnEditarMouseEnter(Sender: TObject);
    procedure PnCancelarMouseLeave(Sender: TObject);
    procedure PnCancelarMouseEnter(Sender: TObject);
    procedure edtEnderecoKeyPress(Sender: TObject; var Key: Char);
    procedure edtTelKeyPress(Sender: TObject; var Key: Char);
    procedure edtPesoKeyPress(Sender: TObject; var Key: Char);
    procedure edtPantDireitKeyPress(Sender: TObject; var Key: Char);
    procedure edtPantEsqKeyPress(Sender: TObject; var Key: Char);
    procedure edtCoxaMedialEsqKeyPress(Sender: TObject; var Key: Char);
    procedure edtMedialDireitKeyPress(Sender: TObject; var Key: Char);
    procedure edtCintKeyPress(Sender: TObject; var Key: Char);
    procedure edtQuadrilKeyPress(Sender: TObject; var Key: Char);
    procedure edtAbdoKeyPress(Sender: TObject; var Key: Char);
    procedure edtToraxKeyPress(Sender: TObject; var Key: Char);
    procedure edtBracoDireitRKeyPress(Sender: TObject; var Key: Char);
    procedure edtBracoDireitCKeyPress(Sender: TObject; var Key: Char);
    procedure edtBracoEsqRKeyPress(Sender: TObject; var Key: Char);
    procedure edtBracoEsqCKeyPress(Sender: TObject; var Key: Char);
    procedure PnProximoClick(Sender: TObject);
    procedure PnLocalizaClick(Sender: TObject);
    procedure PnPrimeiroClick(Sender: TObject);
    procedure DatePicker1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ScrollBox1MouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure ScrollBox1MouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadastroMedidasAlunos: TfrmCadastroMedidasAlunos;

implementation

{$R *.dfm}

uses
  System.UITypes,
  DateUtils,
  DmConexao, untRelatorioMedidas, untLocalizaAluno;



procedure TfrmCadastroMedidasAlunos.PnGravarClick(Sender: TObject);
var
  Resposta: Integer;
  AlunoID : Integer;
begin
  {---------------------------------------------------------------
    1. Confirmação
  ---------------------------------------------------------------}
  Resposta := Application.MessageBox(
                'Deseja gravar a avaliação?',
                'Cadastro',
                MB_YESNO + MB_ICONQUESTION);
  if Resposta <> IDYES then
    Exit;

  {---------------------------------------------------------------
    2. Garante que o dataset de alunos está aberto e posicionado
  ---------------------------------------------------------------}
  with dmConexoes do
  begin
    if not qrMedidas.Active then
      qrMedidas.Open;                       // abre tabela CadastroAlunos

    if qrMedidas.IsEmpty then               // nenhum aluno selecionado
    begin
      MessageDlg('Selecione um aluno antes de gravar a avaliação.',
                 mtError, [mbOK], 0);
      Exit;
    end;

    AlunoID := qrCliente.FieldByName('Codigo').AsInteger;
    if AlunoID = 0 then                    // PK nunca deve ser 0
    begin
      MessageDlg('Código de aluno inválido (0).',
                 mtError, [mbOK], 0);
      Exit;
    end
    else
    begin
      Application.MessageBox(pChar('AlunoID : '+ IntToStr(AlunoID)),'',MB_OK);
    end;
  end;

  {---------------------------------------------------------------
    3. (Opcional) Bloqueia edits da interface
  ---------------------------------------------------------------}
  edtPantEsq.Enabled       := False;
  edtPantDireit.Enabled    := False;
  edtCoxaMedialEsq.Enabled := False;
  edtMedialDireit.Enabled  := False;
  edtPeso.Enabled          := False;
  edtCint.Enabled          := False;
  edtTorax.Enabled         := False;
  edtOmbro.Enabled         := False;
  edtBracoDireitR.Enabled  := False;
  edtBracoEsqR.Enabled     := False;
  edtBracoEsqC.Enabled     := False;
  edtBracoDireitC.Enabled  := False;
  edtAbdo.Enabled          := False;
  edtQuadril.Enabled       := False;

  {---------------------------------------------------------------
    4. Insere a avaliação em MesValia
  ---------------------------------------------------------------}
  with dmConexoes do
  begin
    if not qrMedidas.Active then
      qrMedidas.Open;                      // ativa tabela MesValia

    // qrMedidas.Insert;                      // novo registro

    qrMedidas.FieldByName('IDCod').AsInteger        := AlunoID; // FK
    qrMedidas.FieldByName('DataAtualizacao').AsDateTime := Now; // timestamp

    { Os demais campos (Peso, Cintura, etc.) já estão no buffer
      via TDBEdit ligados a qrMedidas }

    qrMedidas.Post;                        // grava (CachedUpdates = False)
    // Se usar CachedUpdates = True, descomente:
    // qrMedidas.ApplyUpdates(0);
  end;

  MessageDlg('Avaliação incluída com sucesso!',
             mtInformation, [mbOK], 0);

  {---------------------------------------------------------------
    5. Atualiza botões da interface
  ---------------------------------------------------------------}
  PnGravar.Enabled      := False;
  PnCancelar.Enabled    := True;
  PnEditar.Enabled      := True;
  PnExcluir.Enabled     := True;
  PnRelatorio.Enabled   := True;
end;


procedure TfrmCadastroMedidasAlunos.PnLocalizaClick(Sender: TObject);
begin
dmConexoes.qrCliente.First;

    Application.CreateForm(TfrmLozalizaAluno,frmLozalizaAluno);  //CRIA A TELA
    frmLozalizaAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmLozalizaAluno.Free;

end;

procedure TfrmCadastroMedidasAlunos.PnNovoClick(Sender: TObject);
begin
  with dmConexoes do
  begin
    qrMedidas.Insert;

    PnEditar.Enabled      := not PnEditar.Enabled ;
    PnExcluir.Enabled     := not PnExcluir.Enabled ;
    PnSair.Enabled        := not PnSair.Enabled ;
    PnRelatorio.Enabled   := not PnRelatorio.Enabled ;
    PnGravar.Enabled      := True;
    PnCancelar.Enabled    := True;

    PnEditar.Font.Color      := $00333333;
    PnExcluir.Font.Color     := $00333333;
    PnSair.Font.Color        := $00333333;
    PnRelatorio.Font.Color   := $00333333;
    PnCancelar.Font.Color    := 0;
    PnGravar.Font.Color      := 0;

    edtPantEsq.Enabled       := True;
    edtPantDireit.Enabled    := True;
    edtCoxaMedialEsq.Enabled := True;
    edtMedialDireit.Enabled  := True;
    edtPeso.Enabled          := True;
    edtCint.Enabled          := True;
    edtTorax.Enabled         := True;
    edtOmbro.Enabled         := True;
    edtBracoDireitR.Enabled  := True;
    edtBracoEsqR.Enabled     := True;
    edtBracoEsqC.Enabled     := True;
    edtBracoDireitC.Enabled  := True;
    edtAbdo.Enabled          := True;
    edtQuadril.Enabled       := True;
  end;
end;
//.............................
procedure TfrmCadastroMedidasAlunos.DatePicker1Change(Sender: TObject);
begin
  DatePicker1.Date := Date;  // "Date" retorna a data atual sem a hora
end;

procedure TfrmCadastroMedidasAlunos.edtAbdoKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtTorax.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtBracoDireitCKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtBracoEsqR.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtBracoDireitRKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtBracoDireitC.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtBracoEsqCKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtOmbro.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtBracoEsqRKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtBracoEsqC.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtCintKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtQuadril.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtCoxaMedialEsqKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtMedialDireit.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtEnderecoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
end;

procedure TfrmCadastroMedidasAlunos.edtMedialDireitKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtCint.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtPantDireitKeyPress(Sender: TObject;
  var Key: Char);
begin
    if key = #13 then
    edtPantEsq.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtPantEsqKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtCoxaMedialEsq.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtPesoKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtPantDireit.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtQuadrilKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtAbdo.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtTelKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtPeso.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.edtToraxKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    edtBracoDireitR.SetFocus;
end;

procedure TfrmCadastroMedidasAlunos.FormCreate(Sender: TObject);
begin
   DatePicker1.Date := Date;
end;

procedure TfrmCadastroMedidasAlunos.FormShow(Sender: TObject);
begin
   with dmConexoes do
   begin
     qrMedidas.Close;
     qrMedidas.SQL.Text := 'SELECT * FROM MesAvalia WHERE (IDCod = :pCodCliente) ORDER BY DataAtualizacao DESC';
     qrMedidas.Parameters.ParamByName('pCodCliente').Value := qrCliente.FieldByName('Codigo').AsInteger;
     qrMedidas.Open;

     qrMedidas.First;
   end;
end;

procedure TfrmCadastroMedidasAlunos.PnAnteriorClick(Sender: TObject);
begin
  with dmConexoes.qrCliente do
  begin
    if not Bof then
      Prior // Retrocede para o registro anterior
    else
      ShowMessage('Primeiro registro!');
  end;
end;

procedure TfrmCadastroMedidasAlunos.PnCancelarClick(Sender: TObject);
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
        PnRelatorio.Enabled  := true  ;
        PnCancelar.Enabled   := true  ;
        PnSair.Enabled       := true  ;
        PnGravar.Enabled     := false ;

        PnEditar.Font.Color      := 0;
        PnExcluir.Font.Color     := 0;
        PnSair.Font.Color        := 0;
        PnRelatorio.Font.Color   := 0;
        PnGravar.Font.Color      := $00333333;

  // Habilita/Desabilita campos

  edtNomeCliente.Enabled   := not edtNomeCliente.Enabled ;
  edtDataCri.Enabled       := not edtDataCri.Enabled ;
  edtPantEsq.Enabled       := not edtPantEsq.Enabled;
  edtPantDireit.Enabled    := not edtPantDireit.Enabled;
  edtCoxaMedialEsq.Enabled := not edtCoxaMedialEsq.Enabled;
  edtMedialDireit.Enabled  := not edtMedialDireit.Enabled;
  edtPeso.Enabled          := not edtPeso.Enabled;
  edtCint.Enabled          := not edtCint.Enabled;
  edtTorax.Enabled         := not edtTorax.Enabled;
  edtOmbro.Enabled         := not edtOmbro.Enabled;
  edtBracoDireitR.Enabled  := not edtBracoDireitR.Enabled;
  edtBracoEsqR.Enabled     := not edtBracoEsqR.Enabled;
  edtBracoEsqC.Enabled     := not edtBracoEsqC.Enabled;
  edtBracoDireitC.Enabled  := not edtBracoDireitC.Enabled;
  edtAbdo.Enabled          := not edtAbdo.Enabled;
  edtQuadril.Enabled       := not edtQuadril.Enabled;

end;

procedure TfrmCadastroMedidasAlunos.PnCancelarMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroMedidasAlunos.PnCancelarMouseLeave(Sender: TObject);
begin
Tpanel(sender).Color :=$00666666;
TPanel(sender).Font.Color :=0;
end;

procedure TfrmCadastroMedidasAlunos.PnEditarClick(Sender: TObject);
  begin
  // Habilita/Desabilita campos

    edtPantEsq.Enabled       := not edtPantEsq.Enabled;
    edtPantDireit.Enabled    := not edtPantDireit.Enabled;
    edtCoxaMedialEsq.Enabled := not edtCoxaMedialEsq.Enabled;
    edtMedialDireit.Enabled  := not edtMedialDireit.Enabled;
    edtPeso.Enabled          := not edtPeso.Enabled;
    edtCint.Enabled          := not edtCint.Enabled;
    edtTorax.Enabled         := not edtTorax.Enabled;
    edtOmbro.Enabled         := not edtOmbro.Enabled;
    edtBracoDireitR.Enabled  := not edtBracoDireitR.Enabled;
    edtBracoEsqR.Enabled     := not edtBracoEsqR.Enabled;
    edtBracoEsqC.Enabled     := not edtBracoEsqC.Enabled;
    edtBracoDireitC.Enabled  := not edtBracoDireitC.Enabled;
    edtAbdo.Enabled          := not edtAbdo.Enabled;
    edtQuadril.Enabled       := not edtQuadril.Enabled;

    // Configura botões de ação
    PnGravar.Enabled := true;
    PnCancelar.Enabled := true;
    PnGravar.Font.Color := 0; // Preto
    PnCancelar.Font.Color := 0; // Preto

    // Desabilita PnEditar e configura cores
    PnEditar.Font.Color     := $00333333;
    PnExcluir.Font.Color    := $00333333;
    PnRelatorio.Font.color  := $00333333; // Depois desabilita

    // Outros componentes (verifique se há lógica faltando aqui)
    PnEditar.Enabled    := false;
    PnExcluir.Enabled   := false;
    PnRelatorio.Enabled := false;

  end;

procedure TfrmCadastroMedidasAlunos.PnEditarMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroMedidasAlunos.PnEditarMouseLeave(Sender: TObject);
begin
TPanel(Sender).Color := $00666666;
TPanel(sender).Font.Color :=clBlack;
end;

procedure TfrmCadastroMedidasAlunos.PnExcluirClick(Sender: TObject);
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



procedure TfrmCadastroMedidasAlunos.PnNovoMouseEnter(Sender: TObject);
begin
TPanel(Sender).Color := $00333333;
TPanel(sender).Font.Color :=clWhite;
end;

procedure TfrmCadastroMedidasAlunos.PnNovoMouseLeave(Sender: TObject);
begin
TPanel(Sender).Color := $00666666;
TPanel(sender).Font.Color :=clBlack;
end;

procedure TfrmCadastroMedidasAlunos.PnPrimeiroClick(Sender: TObject);
begin
   dmConexoes.qrCliente.First;
end;

procedure TfrmCadastroMedidasAlunos.PnProximoClick(Sender: TObject);
  begin
    with dmConexoes.qrCliente do
  begin
    if not Eof then
      Next // Move para o próximo registro
    else
      ShowMessage('Último registro!');
  end;

  end;

procedure TfrmCadastroMedidasAlunos.PnUltimoClick(Sender: TObject);
  begin
     dmConexoes.qrCliente.Last;
  end;

procedure TfrmCadastroMedidasAlunos.ScrollBox1MouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
    // Roda para baixo → aumenta posição
  ScrollBox1.VertScrollBar.Position :=
  ScrollBox1.VertScrollBar.Position + ScrollBox1.VertScrollBar.Increment;
  Handled := True;
end;

procedure TfrmCadastroMedidasAlunos.ScrollBox1MouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  // Roda para cima → diminui posição
  ScrollBox1.VertScrollBar.Position :=
    ScrollBox1.VertScrollBar.Position - ScrollBox1.VertScrollBar.Increment;
  Handled := True;
end;

procedure TfrmCadastroMedidasAlunos.PnSairClick(Sender: TObject);
  begin
  close;
  end;


procedure TfrmCadastroMedidasAlunos.PnRelatorioClick(Sender: TObject);
  begin
with dmconexoes do
  begin
   qrCliente.Close  ;
   qrCliente.SQL.Clear;
   qrCliente.SQL.Add('SELECT * FROM [Personal].[dbo].[CadastroAlunos]');
   qrCliente.Open;

   FrmRelatorioMedidas := TFrmRelatorioMedidas.Create(self);
  // FrmRelatorioMedidas.rlr_RelatorioMedidas.Preview();
  end;
  end;


end.
