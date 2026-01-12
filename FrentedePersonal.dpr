program FrentedePersonal;

uses
  Vcl.Forms,
  untPrincipal in 'untPrincipal.pas' {FrmFrentedeSistema},
  untCadastroAluno in 'untCadastroAluno.pas' {frmCadastroMedidasAlunos},
  untConsultaAluno in 'untConsultaAluno.pas' {frmConsultaAluno},
  dmConexao in 'dmConexao.pas' {dmConexoes: TDataModule},
  untRelatorioMedidas in 'untRelatorioMedidas.pas' {FrmRelatorioMedidas},
  untLocalizaAluno in 'untLocalizaAluno.pas' {frmLozalizaAluno},
  untCadastroMedidAlunos in 'untCadastroMedidAlunos.pas' {frmCadastroAluno};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmFrentedeSistema, FrmFrentedeSistema);
  Application.Run;
end.
