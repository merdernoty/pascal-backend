unit user_controller;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, fphttpserver, user_model;

procedure HandleRequest(Sender: TObject; var ARequest: TFPHTTPConnectionRequest; var AResponse: TFPHTTPConnectionResponse);

implementation

procedure HandleRequest(Sender: TObject; var ARequest: TFPHTTPConnectionRequest; var AResponse: TFPHTTPConnectionResponse);
var
  path: string;
  name, email: string;
  id: Integer;
begin
  AResponse.ContentType := 'application/json; charset=utf-8';
  path := ARequest.URI;

  if (path = '/users') and (ARequest.Method = 'GET') then
    AResponse.Content := GetAllUsers

  else if (path = '/users') and (ARequest.Method = 'POST') then
  begin
    name := ARequest.ContentFields.Values['name'];
    email := ARequest.ContentFields.Values['email'];
    AResponse.Content := CreateUser(name, email);
  end

  else if (Copy(path, 1, 7) = '/users/') and (ARequest.Method = 'PUT') then
  begin
    id := StrToIntDef(Copy(path, 8, Length(path)), 0);
    name := ARequest.ContentFields.Values['name'];
    email := ARequest.ContentFields.Values['email'];
    AResponse.Content := UpdateUser(id, name, email);
  end

  else if (Copy(path, 1, 7) = '/users/') and (ARequest.Method = 'DELETE') then
  begin
    id := StrToIntDef(Copy(path, 8, Length(path)), 0);
    AResponse.Content := DeleteUser(id);
  end

  else
  begin
    AResponse.Code := 404;
    AResponse.Content := '{"error":"not found"}';
  end;
end;

end.
