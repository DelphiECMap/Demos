unit UMain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.ListBox, FMX.Objects, FMX.uecNativeMapControl,
  FMX.Controls.Presentation, FMX.StdCtrls,MVT.Viewport, FMX.Memo.Types, FMX.ScrollBox, FMX.Memo,fmx.UECMapUtil,ShellApi  ;

type
  TForm36 = class(TForm)
    pMenu: TPanel;
    pMap: TPanel;
    map: TECNativeMap;
    cbStyles: TComboBox;
    sImport: TButton;
    pImport: TPanel;
    pImportBtn: TPanel;
    SourceStyle: TMemo;
    btOkStyle: TButton;
    btCancelStyle: TButton;
    btClear: TButton;
    pStyleHelp: TPanel;
    Label1: TLabel;
    btLaunch: TLabel;
    procedure btCancelStyleClick(Sender: TObject);
    procedure btClearClick(Sender: TObject);
    procedure btOkStyleClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbStylesChange(Sender: TObject);
    procedure btLaunchClick(Sender: TObject);
    procedure mapMapDragEnd(Sender: TObject);
    procedure sImportClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form36: TForm36;

implementation

{$R *.fmx}

procedure TForm36.btCancelStyleClick(Sender: TObject);
begin
 pImport.Visible := false;
end;

procedure TForm36.btClearClick(Sender: TObject);
begin
  SourceStyle.lines.clear;
end;

procedure TForm36.btOkStyleClick(Sender: TObject);
begin
  if SourceStyle.lines.Text<>'' then
  begin
   cbStyles.itemIndex := -1;
   map.VectorFromTileJSON(SourceStyle.lines.Text);
  end;
  pImport.Visible := false;
end;

procedure TForm36.FormCreate(Sender: TObject);
begin
 cbStyles.itemIndex := 0;

end;


procedure TForm36.cbStylesChange(Sender: TObject);
begin
  case cbStyles.ItemIndex of

   0 : map.VectorFromTileJSON('https://tiles.versatiles.org/assets/styles/colorful/style.json');
   1 : map.VectorFromTileJSON('https://tiles.versatiles.org/assets/styles/natural/style.json');
   2 : map.VectorFromTileJSON('https://tiles.versatiles.org/assets/styles/muted/style.json');
   3 : map.VectorFromTileJSON('https://tiles.versatiles.org/assets/styles/gray/style.json');
   4 : map.VectorFromTileJSON('https://tiles.versatiles.org/assets/styles/toner/style.json');
   5 : map.VectorFromTileJSON('https://tiles.openfreemap.org/styles/bright');
   6 : map.VectorFromTileJSON('https://tiles.openfreemap.org/styles/liberty');


 end;
end;

procedure TForm36.btLaunchClick(Sender: TObject);
begin
  ShellExecute ( hInstance, 'open', pchar('https://tiles.versatiles.org/#map=5.52/47.248/4.06&panel=open&config=eyJwcm9qZWN0aW9uIjoibWVyY2F0b3IifQ'),nil, nil, 0 );
end;

procedure TForm36.mapMapDragEnd(Sender: TObject);
begin
caption := 'dragend';
end;

procedure TForm36.sImportClick(Sender: TObject);
begin
  pImport.Visible := true;
end;

end.
