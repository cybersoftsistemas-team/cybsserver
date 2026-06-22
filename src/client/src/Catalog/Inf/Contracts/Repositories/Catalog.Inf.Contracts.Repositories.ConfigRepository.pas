unit Catalog.Inf.Contracts.Repositories.ConfigRepository;

interface

uses
{PROJECT}
  Catalog.Inf.Entities,
  Shared.Inf.Contracts.Repositories.Repository;

type
  IConfigRepository = interface(IRepository<TConfigEntity>)
    ['{28687C4E-7A7F-4355-BCCD-4C86639AAA6F}']
    function GetConfig: TConfigEntity;
  end;

implementation

end.
