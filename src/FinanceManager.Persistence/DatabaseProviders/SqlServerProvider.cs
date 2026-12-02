using Microsoft.EntityFrameworkCore;

namespace FinanceManager.Persistence.DatabaseProviders;

public sealed class SqlServerProvider : IDatabaseProvider
{
    private readonly string _connectionString;

    public SqlServerProvider(string connectionString)
    {
        _connectionString = connectionString;
    }

    public void Configure(DbContextOptionsBuilder builder)
    {
        builder.UseSqlServer(_connectionString);
    }
}
