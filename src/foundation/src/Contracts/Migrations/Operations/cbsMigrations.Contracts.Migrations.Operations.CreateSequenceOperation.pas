unit cbsMigrations.Contracts.Migrations.Operations.CreateSequenceOperation;

interface

uses
{PROJECT}
  cbsMigrations.Contracts.Migrations.Operations.SequenceOperation;

type
  ICreateSequenceOperation = interface(ISequenceOperation)
    ['{4EEDD3FC-A459-4E47-B68F-710ECEAB0EE6}']
    function GetStartValue: Int64;
    function GetType: string;
    function HasType(const AType: string): ICreateSequenceOperation;
    function HasStartValue(const AStartValue: Int64): ICreateSequenceOperation;
    property StartValue: Int64 read GetStartValue;
    property &Type: string read GetType;
  end;

implementation

end.
