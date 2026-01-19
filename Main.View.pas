unit Main.View;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.Memo.Types,
  FMX.Controls.Presentation,
  FMX.ScrollBox,
  FMX.Memo,
  API.Android.Permissions.Interfaces;

type
  TMainView = class(TForm)
    MemoLog: TMemo;
    procedure FormCreate(Sender: TObject);
  private
    FPermissions: iAndroidPermissions;
    procedure Log(const aMsg: string);
  public
    { Public declarations }
  end;

var
  MainView: TMainView;

implementation

uses
  API.Android.Permissions;

{$R *.fmx}

procedure TMainView.Log(const aMsg: string);
begin
  TThread.Queue(nil,
    procedure
    begin
      MemoLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + ': ' + aMsg);
      // Auto-scroll to bottom
      if MemoLog.Lines.Count > 0 then
        MemoLog.GoToTextEnd;
    end);
end;

procedure TMainView.FormCreate(Sender: TObject);
begin

(*  what is declared inside the android manifest..

    <uses-sdk
        android:minSdkVersion="21"
        android:targetSdkVersion="35" />

    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.CALL_PHONE" />
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" android:maxSdkVersion="32" />
    <uses-permission android:name="android.permission.READ_PHONE_STATE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="32" />

*)

  FPermissions := TAndroidPermissions.New
    .SetLogger(Log)
    .ACCESS_COARSE_LOCATION
    .ACCESS_FINE_LOCATION
    .CALL_PHONE
    .CAMERA
    .INTERNET
    .READ_EXTERNAL_STORAGE
    .READ_PHONE_STATE
    .WRITE_EXTERNAL_STORAGE
    .ACCESS_NETWORK_STATE  // Not in manifest - will be flagged
    .RECORD_AUDIO          // Not in manifest - will be flagged
    .READ_CONTACTS         // Not in manifest - will be flagged
    .SEND_SMS              // Not in manifest - will be flagged

    .CheckAndRequest(procedure(aAllGranted: Boolean; aGranted, aDenied: TArray<string>)
      begin
        if aAllGranted then
          Log('✓ All permissions granted - app is fully operational!');
//        // get only aGranted list ..
          Log('Granted list:');
          Log(GetLogPermissions(aGranted));
//        // get only aDenied List ..
          Log('Denied list:');
          Log(GetLogPermissions(aDenied));

        if IsPermGranted(cCAMERA) then
           Log('Camera is granted');

      end);
end;

end.