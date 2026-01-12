unit untPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage;

type
  TFrmFrentedeSistema = class(TForm)
    Panel2: TPanel;
    pnCadastroMedidas: TPanel;
    PnConsultaCli: TPanel;
    Mensalidades: TPanel;
    pnCadastroAlunos: TPanel;
    pnMenu: TPanel;
    pnTituloMenu: TPanel;
    Image1: TImage;
    Panel1: TPanel;
    procedure pnCadastroMedidasMouseEnter(Sender: TObject);
    procedure pnCadastroMedidasMouseLeave(Sender: TObject);
    procedure PnConsultaCliMouseLeave(Sender: TObject);
    procedure MensalidadesMouseLeave(Sender: TObject);
    procedure pnCadastroAlunosMouseLeave(Sender: TObject);
    procedure pnCadastroMedidasClick(Sender: TObject);
    procedure PnConsultaCliClick(Sender: TObject);
    procedure pnCadastroAlunosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFrentedeSistema: TFrmFrentedeSistema;

implementation

uses

  untCadastroAluno, untConsultaAluno, untCadastroMedidAlunos, untLocalizaAluno,
  dmConexao;

{$R *.dfm}

procedure TFrmFrentedeSistema.MensalidadesMouseLeave(Sender: TObject);
  begin
    TPanel(Sender).Color := $00666666;
    TPanel(sender).Font.Color :=clBlack;
  end;

procedure TFrmFrentedeSistema.pnCadastroMedidasClick(Sender: TObject);
  begin
    Application.CreateForm(TfrmCadastroMedidasAlunos,frmCadastroMedidasAlunos);  //CRIA A TELA
    frmCadastroMedidasAlunos.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmCadastroMedidasAlunos.Free;

    pnCadastroMedidas.ParentDoubleBuffered := False;

  end;

procedure TFrmFrentedeSistema.pnCadastroMedidasMouseEnter(Sender: TObject);
  begin
    TPanel(Sender).Color := $00333333;
    TPanel(sender).Font.Color :=clWhite;
  end;

procedure TFrmFrentedeSistema.pnCadastroMedidasMouseLeave(Sender: TObject);
  begin
    TPanel(Sender).Color := $00666666;
    TPanel(sender).Font.Color :=clBlack;
  end;

procedure TFrmFrentedeSistema.PnConsultaCliClick(Sender: TObject);
  begin
  dmConexoes.qrCliente.First;

    Application.CreateForm(TfrmLozalizaAluno,frmLozalizaAluno);  //CRIA A TELA
    frmLozalizaAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmLozalizaAluno.Free;

    PnConsultaCli.ParentDoubleBuffered := False;

  end;

procedure TFrmFrentedeSistema.PnConsultaCliMouseLeave(Sender: TObject);
  begin
    TPanel(Sender).Color := $00666666;
    TPanel(sender).Font.Color :=clBlack;
  end;

procedure TFrmFrentedeSistema.pnCadastroAlunosClick(Sender: TObject);
begin
    Application.CreateForm(TfrmCadastroAluno,frmCadastroAluno);  //CRIA A TELA
    frmCadastroAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmCadastroAluno.Free;

    pnCadastroAlunos.ParentDoubleBuffered := False;
end;

procedure TFrmFrentedeSistema.pnCadastroAlunosMouseLeave(Sender: TObject);
  begin
    TPanel(Sender).Color := $00666666;
    TPanel(sender).Font.Color :=clBlack;
  end;

end.
