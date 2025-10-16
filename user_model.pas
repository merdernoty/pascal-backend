unit user_model;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, Classes;

type
  TUser = record
    Id: Integer;
    Name: string;
    Email: string;
  end;

var
  Users: array of TUser;
  NextId: Integer;

procedure InitUsers;
function GetAllUsers: string;
function CreateUser(Name, Email: string): string;
function UpdateUser(Id: Integer; Name, Email: string): string;
function DeleteUser(Id: Integer): string;

implementation

procedure InitUsers;
begin
  SetLength(Users, 0);
  NextId := 1;
end;

function GetAllUsers: string;
var
  i: Integer;
  resultStr: string;
begin
  resultStr := '[';
  for i := 0 to High(Users) do
  begin
    resultStr := resultStr + Format('{"id":%d,"name":"%s","email":"%s"}', [Users[i].Id, Users[i].Name, Users[i].Email]);
    if i < High(Users) then
      resultStr := resultStr + ',';
  end;
  resultStr := resultStr + ']';
  Result := resultStr;
end;

function CreateUser(Name, Email: string): string;
var
  newUser: TUser;
begin
  newUser.Id := NextId;
  Inc(NextId);
  newUser.Name := Name;
  newUser.Email := Email;

  SetLength(Users, Length(Users) + 1);
  Users[High(Users)] := newUser;

  Result := Format('{"id":%d,"name":"%s","email":"%s"}', [newUser.Id, newUser.Name, newUser.Email]);
end;

function UpdateUser(Id: Integer; Name, Email: string): string;
var
  i: Integer;
begin
  for i := 0 to High(Users) do
    if Users[i].Id = Id then
    begin
      Users[i].Name := Name;
      Users[i].Email := Email;
      Result := '{"status":"updated"}';
      Exit;
    end;
  Result := '{"error":"not found"}';
end;

function DeleteUser(Id: Integer): string;
var
  i, j: Integer;
begin
  for i := 0 to High(Users) do
    if Users[i].Id = Id then
    begin
      for j := i to High(Users) - 1 do
        Users[j] := Users[j + 1];
      SetLength(Users, Length(Users) - 1);
      Result := '{"status":"deleted"}';
      Exit;
    end;
  Result := '{"error":"not found"}';
end;

end.
