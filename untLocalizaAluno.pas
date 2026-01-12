unit untLocalizaAluno;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmLozalizaAluno = class(TForm)
    Panel1: TPanel;
    lbNomeCliente: TLabel;
    edtPesquisaCLiente: TEdit;
    GridCLiente: TDBGrid;
    dsConsultaCliente: TDataSource;
    procedure edtPesquisaCLienteChange(Sender: TObject);
     procedure LocalizaCLiente();
    procedure GridCLienteKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLozalizaAluno: TfrmLozalizaAluno;
   LocalizaCodigoCli : string ;

implementation

uses
  untCadastroAluno, untConsultaAluno, untCadastroMedidAlunos,
  dmConexao;

{$R *.dfm}



procedure TfrmLozalizaAluno.edtPesquisaCLienteChange(Sender: TObject);
begin
  LocalizaCLiente;
end;

procedure TfrmLozalizaAluno.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    dmConexoes.qrCliente.First;

    Application.CreateForm(TfrmConSultaAluno,frmConsultaAluno);  //CRIA A TELA
    frmConsultaAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmConsultaAluno.Free;


end;

procedure TfrmLozalizaAluno.GridCLienteKeyPress(Sender: TObject; var Key: Char);
begin
     if key = #13 then
   begin
     LocalizaCodigoCli  := dmconexoes.qrCliente.FieldByName('codigo').AsString;
     edtPesquisaCLiente.Text := '';
     frmLozalizaAluno.Close;

   end;
    dmConexoes.qrCliente.First;
    Application.CreateForm(TfrmConSultaAluno,frmConsultaAluno);  //CRIA A TELA
    frmConsultaAluno.showmodal;                           //CHAMA O FORMULARIO CADASTRO
    frmConsultaAluno.Free;

end;

procedure TfrmLozalizaAluno.LocalizaCLiente;
begin
   with dmConexoes.qrCliente do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM CadastroAlunos WHERE (CODIGO IS NOT NULL) ');

      //*** Filtrar Cliente ***//
      if (trim(edtPesquisaCLiente.Text) <> '') then
        begin
          SQL.Append(' AND ((Nome LIKE :pNome) OR (Telefone LIKE :pTelefone)  ) ');
          Parameters.ParamByName('pNome').Value      := '%'+edtPesquisaCLiente.Text+'%';
          //Parameters.ParamByName('pCpf').Value       := '%'+edtPesquisaCLiente.Text+'%';
          Parameters.ParamByName('pTelefone').Value  := '%'+edtPesquisaCLiente.Text+'%';
        end;

      Open;
    end;
end;

end.
