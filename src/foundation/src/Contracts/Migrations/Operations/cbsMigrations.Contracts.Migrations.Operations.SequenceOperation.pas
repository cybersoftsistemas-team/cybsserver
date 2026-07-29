unit cbsMigrations.Contracts.Migrations.Operations.SequenceOperation;

interface

uses
{PROJECT}
  cbsMigrations.Contracts.Migrations.Operations.MigrationOperation,
{SPRING}
  Spring;

type
  ISequenceOperation = interface(IMigrationOperation)
    ['{54BD4134-902D-484F-A918-7C4B909AA129}']
    function GetCyclic: Boolean;
    function GetIncrementBy: Integer;
    function GetMaxValue: Nullable<Int64>;
    function GetMinValue: Nullable<Int64>;
    function GetName: string;
    function GetSchema: string;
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

end.
