unit frqcnvfrm;

{$mode ObjFPC}{$H+}

interface

uses
 Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

 { TFrmCnvOpts }

 TFrmCnvOpts = class(TForm)
  btnOK: TButton;
  btnOK1: TButton;
  cbSrcChpFrq: TComboBox;
  cbSrcPlrFrq: TComboBox;
  cbTgtChpFrq: TComboBox;
  cbTgtPlrFrq: TComboBox;
  gbChpFrqCnv: TGroupBox;
  gbPlrFrqCnv: TGroupBox;
  rbPlrSetupBoth: TRadioButton;
  rbPlrFrqSrcMix: TRadioButton;
  rbPlrFrqTgtMix: TRadioButton;
  rbPlrFrqDont: TRadioButton;
  rbChpFrqSrcMix: TRadioButton;
  rbChpFrqDont: TRadioButton;
  rbChpFrqTgtMix: TRadioButton;
  rbChpSetupBoth: TRadioButton;
  procedure FormHide(Sender: TObject);
  procedure FormShow(Sender: TObject);
  procedure CheckAll;
  procedure OnChangedHnd(Sender: TObject);
 private

 public

 end;

var
 FrmCnvOpts: TFrmCnvOpts;

implementation

{$R *.lfm}

uses
 settings;

{ TFrmCnvOpts }

function IsValidChpFrq(const s:String):Boolean;
var
 Fr:Integer;
begin
Result := TryStrToInt(s,Fr) and (Fr >= AY_FreqMin) and (Fr <= AY_FreqMax);
end;

function IsValidPlrFrq(const s:String):Boolean;
var
 Fr:Double;
 FrI:integer;
begin
Result := TryStrToFloat(s,Fr);
if Result then
 begin
   FrI := Trunc(Fr*1000+0.5);
   Result := (FrI >= Player_FreqMin) and (FrI <= Player_FreqMax);
 end;
end;

procedure TFrmCnvOpts.FormShow(Sender: TObject);
begin
 CheckAll;
end;

procedure TFrmCnvOpts.FormHide(Sender: TObject);
begin
if ModalResult <> mrOK then
 begin
  rbChpFrqDont.Checked:=True;
  rbPlrFrqDont.Checked:=True;
 end;
end;

procedure TFrmCnvOpts.CheckAll;
begin
cbSrcChpFrq.Enabled:=rbChpFrqTgtMix.Checked or rbChpSetupBoth.Checked;
cbTgtChpFrq.Enabled:=rbChpFrqSrcMix.Checked or rbChpSetupBoth.Checked;
cbSrcPlrFrq.Enabled:=rbPlrFrqTgtMix.Checked or rbPlrSetupBoth.Checked;
cbTgtPlrFrq.Enabled:=rbPlrFrqSrcMix.Checked or rbPlrSetupBoth.Checked;

btnOK.Enabled:=
 (rbChpFrqDont.Checked or
 (rbChpFrqSrcMix.Checked and IsValidChpFrq(cbTgtChpFrq.Text)) or
 (rbChpFrqTgtMix.Checked and IsValidChpFrq(cbSrcChpFrq.Text)) or
 (IsValidChpFrq(cbSrcChpFrq.Text) and IsValidChpFrq(cbTgtChpFrq.Text))) and
 (rbPlrFrqDont.Checked or
  (rbPlrFrqSrcMix.Checked and IsValidPlrFrq(cbTgtPlrFrq.Text)) or
  (rbPlrFrqTgtMix.Checked and IsValidPlrFrq(cbSrcPlrFrq.Text)) or
  (IsValidPlrFrq(cbSrcPlrFrq.Text) and IsValidPlrFrq(cbTgtPlrFrq.Text)));
end;

procedure TFrmCnvOpts.OnChangedHnd(Sender: TObject);
begin
CheckAll;
end;

end.

