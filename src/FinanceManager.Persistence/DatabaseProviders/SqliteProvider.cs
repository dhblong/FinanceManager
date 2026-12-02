using Microsoft.EntityFrameworkCore;

namespace FinanceManager.Persistence.DatabaseProviders;

public sealed class SqliteProvider : IDatabaseProvider
{
    private readonly string _connectionString;

    public SqliteProvider(string connectionString)
    {
        _connectionString = connectionString;
    }

    public void Configure(DbContextOptionsBuilder builder)
    {
        builder.UseSqlite(_connectionString);
    }
}
