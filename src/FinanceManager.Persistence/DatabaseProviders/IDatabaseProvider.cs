using Microsoft.EntityFrameworkCore;

namespace FinanceManager.Persistence.DatabaseProviders;

public interface IDatabaseProvider
{
    void Configure(DbContextOptionsBuilder builder);
}
