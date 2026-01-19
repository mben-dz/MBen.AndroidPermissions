program AndroidPermissionsDemo;

uses
  System.StartUpCopy,
  FMX.Forms,
  Main.View in 'Main.View.pas' {MainView},
  API.Android.Permissions.Interfaces in 'API/API.Android.Permissions.Interfaces.pas',
  API.Android.Permissions in 'API/API.Android.Permissions.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.