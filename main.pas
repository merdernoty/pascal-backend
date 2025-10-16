program PascalBackend;

{$mode objfpc}{$H+}

uses
  cthreads,
  SysUtils,
  fphttpserver,
  user_controller,
  user_model;

type
  TMyHttpHandler = class
    procedure HandleRequest(Sender: TObject; var ARequest: TFPHTTPConnectionRequest; var AResponse: TFPHTTPConnectionResponse);
  end;

var
  Server: TFPHTTPServer;
  Handler: TMyHttpHandler;

procedure TMyHttpHandler.HandleRequest(Sender: TObject; var ARequest: TFPHTTPConnectionRequest; var AResponse: TFPHTTPConnectionResponse);
begin
  user_controller.HandleRequest(Sender, ARequest, AResponse);
end;

begin
  InitUsers;

  Server := TFPHTTPServer.Create(nil);
  Handler := TMyHttpHandler.Create;
  try
    Server.Port := 8080;
    Server.Threaded := True;
    Server.OnRequest := @Handler.HandleRequest;

    Writeln('Pascal backend started on http://localhost:8080');
    Server.Active := True;

    while True do
      Sleep(1000);
  finally
    Server.Free;
    Handler.Free;
  end;
end.
