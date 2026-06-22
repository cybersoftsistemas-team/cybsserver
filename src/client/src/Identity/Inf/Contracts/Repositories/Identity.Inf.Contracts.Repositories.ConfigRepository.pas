unit Identity.Inf.Contracts.Repositories.ConfigRepository;

interface

uses
{PROJECT}
  Identity.Inf.Entities,
  Shared.Inf.Contracts.Repositories.Repository;

type
  IConfigRepository = interface(IRepository<TConfigEntity>)
    ['{55755DA7-BF71-4131-B042-AE82B98DD756}']
    function GetConfig: TConfigEntity;
  end;

implementation

end.

