using Microsoft.EntityFrameworkCore;

namespace FinanceManager.Persistence.DatabaseProviders;

public sealed class PostgresProvider : IDatabaseProvider
{
    private readonly string _connectionString;

    public PostgresProvider(string connectionString)
    {
        _connectionString = connectionString;
    }

    public void Configure(DbContextOptionsBuilder builder)
    {
        builder.UseNpgsql(_connectionString);
    }
}
