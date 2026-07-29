unit cbsMigrations.Migrations.Operations.CreateSequenceOperation;

interface

uses
{PROJECT}
  cbsMigrations.Contracts.Migrations.Operations.CreateSequenceOperation,
  cbsMigrations.Migrations.Operations.SequenceOperation;

type
  TCreateSequenceOperation = class(TSequenceOperation, ICreateSequenceOperation)
  private
    FStartValue: Int64;
    FType: string;
    function GetStartValue: Int64;
    function GetType: string;
  public
    constructor Create(const AName: string; const ASchema: string);
    function HasStartValue(const AStartValue: Int64): ICreateSequenceOperation;
    function HasType(const AType: string): ICreateSequenceOperation;
    property StartValue: Int64 read GetStartValue;
    property &Type: string read GetType;
  end;

implementation

{ TCreateSequenceOperation }

constructor TCreateSequenceOperation.Create(const AName: string; const ASchema: string);
begin
  inherited Create(AName, ASchema);
  FStartValue := 0;
end;

function TCreateSequenceOperation.GetStartValue: Int64;
begin
  Result := FStartValue;
end;

function TCreateSequenceOperation.GetType: string;
begin
  Result := FType;
end;

function TCreateSequenceOperation.HasStartValue(const AStartValue: Int64): ICreateSequenceOperation;
begin
  FStartValue := AStartValue;
  Result := Self;
end;

function TCreateSequenceOperation.HasType(const AType: string): ICreateSequenceOperation;
begin
  FType := AType;
  Result := Self;
end;

end.
