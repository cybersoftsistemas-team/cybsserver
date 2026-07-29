unit cbsMigrations.Migrations.Operations.SequenceOperation;

interface

uses
{PROJECT}
  cbsMigrations.Contracts.Migrations.Operations.SequenceOperation,
  cbsMigrations.Migrations.Operations.MigrationOperation,
{SPRING}
  Spring;

type
  TSequenceOperation = class(TMigrationOperation, ISequenceOperation)
  private
    FCyclic: Boolean;
    FIncrementBy: Integer;
    FMaxValue: Nullable<Int64>;
    FMinValue: Nullable<Int64>;
    FName: string;
    FSchema: string;
    function GetCyclic: Boolean;
    function GetIncrementBy: Integer;
    function GetMaxValue: Nullable<Int64>;
    function GetMinValue: Nullable<Int64>;
    function GetName: string;
    function GetSchema: string;
  protected
    procedure DoPrepare; override;
  public
    constructor Create(const AName: string; const ASchema: string);
    function HasCyclic(const ACyclic: Boolean): ISequenceOperation;
    function HasIncrementBy(const AIncrementBy: Integer): ISequenceOperation;
    function HasMaxValue(const AMaxValue: Int64): ISequenceOperation;
    function HasMinValue(const AMinValue: Int64): ISequenceOperation;
    function IsCyclic: ISequenceOperation;
    property Cyclic: Boolean read GetCyclic;
    property IncrementBy: Integer read GetIncrementBy;
    property MaxValue: Nullable<Int64> read GetMaxValue;
    property MinValue: Nullable<Int64> read GetMinValue;
    property Name: string read GetName;
    property Schema: string read GetSchema;
  end;

implementation

{ TSequenceOperation }

constructor TSequenceOperation.Create(const AName: string; const ASchema: string);
begin
  inherited Create;
  FIncrementBy := 1;
  FName := AName;
  FSchema := ASchema;
end;

function TSequenceOperation.GetCyclic: Boolean;
begin
  Result := FCyclic;
end;

function TSequenceOperation.GetIncrementBy: Integer;
begin
  Result := FIncrementBy;
end;

function TSequenceOperation.GetMaxValue: Nullable<Int64>;
begin
  Result := FMaxValue;
end;

function TSequenceOperation.GetMinValue: Nullable<Int64>;
begin
  Result := FMinValue;
end;

function TSequenceOperation.GetName: string;
begin
  Result := FName;
end;

function TSequenceOperation.GetSchema: string;
begin
  Result := FSchema;
end;

function TSequenceOperation.HasCyclic(const ACyclic: Boolean): ISequenceOperation;
begin
  FCyclic := ACyclic;
  Result := Self;
end;

function TSequenceOperation.HasIncrementBy(const AIncrementBy: Integer): ISequenceOperation;
begin
  FIncrementBy := AIncrementBy;
  Result := Self;
end;

function TSequenceOperation.HasMaxValue(const AMaxValue: Int64): ISequenceOperation;
begin
  FMaxValue := AMaxValue;
  Result := Self;
end;

function TSequenceOperation.HasMinValue(const AMinValue: Int64): ISequenceOperation;
begin
  FMinValue := AMinValue;
  Result := Self;
end;

function TSequenceOperation.IsCyclic: ISequenceOperation;
begin
  Result := HasCyclic(True);
end;

procedure TSequenceOperation.DoPrepare;
begin
  // This method can be overwritten by inherited classes.
end;

end.
