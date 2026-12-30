program vectormap;

uses
  System.StartUpCopy,
  FMX.Forms,
  UMain in 'UMain.pas' {Form36};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm36, Form36);
  Application.Run;
end.
