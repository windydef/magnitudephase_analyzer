unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, TAGraph, TASeries, TAFuncSeries, Forms, Controls,
  Graphics, Dialogs, StdCtrls, ComCtrls, math;

type
  arraybaru = array  [0..99999] of extended;

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Chart1: TChart;
    Chart1BSplineSeries1: TBSplineSeries;
    Chart1LineSeries1: TLineSeries;
    Chart2: TChart;
    Chart2BarSeries1: TBarSeries;
    Chart3: TChart;
    Chart3BarSeries1: TBarSeries;
    Chart4: TChart;
    Chart4LineSeries1: TLineSeries;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ListBox1: TListBox;
    ListBox2: TListBox;
    TrackBar1: TTrackBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure convsig (dt: integer);
    procedure output;
    procedure impulse;
    procedure TrackBar1Change(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  n,k, i: integer;
  reall, imaj, magnitude, phase, y, x, inp: arraybaru;
  data, delta: integer;
  fs: integer ;


implementation


{$R *.frm}

{ TForm1 }

procedure Tform1.convsig (dt: integer);
begin
      for n:= 0 to (fs div 2) do
      begin
      reall[n]:= 0.5 + (0.5 * cos(2*pi*n/fs));
      imaj[n]:= -0.5 *  sin(2*pi*n/fs);
      magnitude[n]:= 20*log10(sqrt( sqr(reall[n]) + sqr(imaj[n]) ));
      phase[n]:= (180/pi)*arctan2(imaj[n],reall[n]);
    end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
    chart1bsplineseries1.Clear;
    chart4lineseries1.Clear;
    listbox1.Clear;
    listbox2.Clear;
    fs:= strtoint(edit1.Text);
    convsig(fs);
    for i:= 0 to (fs div 2) do
    begin
    chart1bsplineseries1.AddXY(i*(2*pi)/fs, magnitude[i]);
    chart4lineseries1.AddXY(i*(2*pi)/fs, phase[i]);
    listbox1.Items.Add(floattostr(magnitude[i]));
    listbox2.Items.Add(floattostr(phase[i]));
end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  listbox1.Clear;
  listbox2.Clear;
  chart1bsplineseries1.Clear;
  chart4lineseries1.Clear;
end;

procedure Tform1.impulse;
begin
  for i:= 0 to (data-1) do
  begin
  if i = delta then
  begin
  inp[i]:= 1;
  end else
  begin
  inp[i]:= 0;
  end;
  chart3barseries1.AddXY(i, inp[i]);
  end;
  end;

procedure Tform1.output;
begin
  for n:= 0 to (data-1) do
  begin
      y[n] := (0.5* (inp[n])) + (0.5*(inp[n-1]));
      chart2barseries1.AddXY(n, y[n]);
  end;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  chart3barseries1.Clear;
  chart2barseries1.Clear;
  delta:= trackbar1.Position;
  data:= strtoint(edit1.Text);
  //trackbar1.Max:= strtoint(edit1.Text);
  label5.Caption:= inttostr(trackbar1.Position) ;
  impulse;
  output;
end;



end.

