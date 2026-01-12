unit untRelatorioMedidas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.WinXPickers, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TFrmRelatorioMedidas = class(TForm)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRelatorioMedidas: TFrmRelatorioMedidas;

implementation

{$R *.dfm}

uses
DmConexao;

end.
