object Form1: TForm1
  Left = 319
  Height = 434
  Top = 197
  Width = 908
  Caption = 'Form1'
  ClientHeight = 434
  ClientWidth = 908
  LCLVersion = '6.3'
  object Button1: TButton
    Left = 424
    Height = 25
    Top = 239
    Width = 88
    Caption = 'SET'
    OnClick = Button1Click
    TabOrder = 0
  end
  object Chart1: TChart
    Left = 528
    Height = 176
    Top = 24
    Width = 368
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Magnitude response (dB)'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Frequency (radians)'
      end>
    Extent.UseYMin = True
    Extent.YMin = -40
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'Magnitude Response'
    )
    Title.Visible = True
    object Chart1LineSeries1: TLineSeries
    end
    object Chart1BSplineSeries1: TBSplineSeries
      Pen.Color = clRed
      Pen.Width = 2
      Pointer.Visible = False
    end
  end
  object Edit1: TEdit
    Left = 424
    Height = 23
    Top = 208
    Width = 88
    TabOrder = 2
    Text = '50'
  end
  object ListBox1: TListBox
    Left = 328
    Height = 160
    Top = 40
    Width = 88
    ItemHeight = 0
    TabOrder = 3
  end
  object Label1: TLabel
    Left = 336
    Height = 15
    Top = 24
    Width = 68
    Caption = 'MAGNITUDE'
    ParentColor = False
  end
  object Chart3: TChart
    Left = 16
    Height = 176
    Top = 200
    Width = 296
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitude'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence (n)'
      end>
    Extent.UseXMax = True
    Extent.UseXMin = True
    Extent.UseYMax = True
    Extent.XMax = 50
    Extent.YMax = 2
    Extent.YMin = -2
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'x[n]'
    )
    Title.Visible = True
    object Chart3BarSeries1: TBarSeries
      BarBrush.Color = clRed
      BarWidthPercent = 30
    end
  end
  object ListBox2: TListBox
    Left = 424
    Height = 160
    Top = 40
    Width = 88
    ItemHeight = 0
    TabOrder = 5
  end
  object Chart4: TChart
    Left = 528
    Height = 177
    Top = 209
    Width = 368
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Magnitude response (degree)'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Frequency (radians)'
      end>
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'Phase Response'
    )
    Title.Visible = True
    object Chart4LineSeries1: TLineSeries
      LinePen.Color = clBlue
      LinePen.Width = 2
    end
  end
  object Label2: TLabel
    Left = 456
    Height = 15
    Top = 24
    Width = 36
    Caption = 'PHASE'
    ParentColor = False
  end
  object Chart2: TChart
    Left = 16
    Height = 160
    Top = 24
    Width = 300
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitude'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence (n)'
      end>
    Extent.UseXMax = True
    Extent.XMax = 50
    Extent.YMax = 1
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'y[n]'
    )
    Title.Visible = True
    object Chart2BarSeries1: TBarSeries
      BarBrush.Color = clRed
    end
  end
  object TrackBar1: TTrackBar
    Left = 16
    Height = 25
    Top = 384
    Width = 300
    Max = 30
    OnChange = TrackBar1Change
    Position = 0
    TabOrder = 8
  end
  object Label3: TLabel
    Left = 336
    Height = 15
    Top = 209
    Width = 78
    Caption = 'Freq. sampling'
    ParentColor = False
  end
  object Label4: TLabel
    Left = 128
    Height = 15
    Top = 408
    Width = 57
    Caption = 'Diraq delta'
    ParentColor = False
  end
  object Label5: TLabel
    Left = 320
    Height = 1
    Top = 389
    Width = 1
    ParentColor = False
  end
end
