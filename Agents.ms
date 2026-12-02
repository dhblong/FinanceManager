# AGENTS.md

> Project: Finance Manager
>
> Nền tảng:
> - .NET 11
> - WPF
> - MVVM
> - EF Core
> - Clean Architecture
> - DDD Lite
> - Multi Database Support
>
> Mục tiêu:
> Xây dựng ứng dụng quản lý tài chính cá nhân gồm Thu nhập, Chi tiêu, Nợ và Báo cáo.

---

# 1. Kiến Trúc Tổng Thể

## Nguyên Tắc

- MVVM Strict
- Clean Architecture
- DDD Lite
- Dependency Injection
- Soft Delete
- Async First
- Repository Pattern
- Unit Of Work
- Adapter Pattern cho Database

---

# 2. Cấu Trúc Solution

```text
FinanceManager.sln

src/

├── FinanceManager.App
├── FinanceManager.Presentation
├── FinanceManager.Controllers
├── FinanceManager.Application
├── FinanceManager.Domain
├── FinanceManager.Persistence
├── FinanceManager.Infrastructure
├── FinanceManager.Reporting
├── FinanceManager.Shared
└── FinanceManager.Update
```

---

# 3. Dependency Rules

```text
Presentation
    ↓
Controllers
    ↓
Application
    ↓
Domain

Persistence
    ↓
Infrastructure
```

## Quy Tắc

### Domain

Không được tham chiếu:

- WPF
- EF Core
- Infrastructure
- UI

### Presentation

Không chứa:

- SQL
- Repository
- DbContext
- Business Logic

### Controller

Có nhiệm vụ điều phối Use Case.

### Application

Chứa toàn bộ Business Logic.

### Persistence

Chứa:

- EF Core
- Migration
- Database Adapter

---

# 4. Công Nghệ Bắt Buộc

## UI

```text
WPF
CommunityToolkit.Mvvm
```

---

## ORM

```text
Entity Framework Core
```

---

## Logging

```text
Serilog
```

---

## Validation

```text
FluentValidation
```

---

## Mapping

```text
AutoMapper
```

---

# 5. Database Strategy

Ứng dụng phải hỗ trợ:

```text
SQLite
SQL Server LocalDB
PostgreSQL
```

Thông qua Adapter Pattern.

---

## Interface

```csharp
public interface IDatabaseProvider
{
    void Configure(DbContextOptionsBuilder builder);
}
```

---

## Implementations

```csharp
SqliteProvider
SqlServerProvider
PostgresProvider
```

---

# 6. Module Nghiệp Vụ

## Modules

```text
Category
Income
Expense
Debt
Report
Setting
```

---

# 7. Category Module

## Quy Tắc

Danh mục được phân cấp tối đa:

```text
2 cấp
```

Ví dụ:

```text
Thu nhập
 ├─ Lương
 ├─ Thưởng

Chi tiêu
 ├─ Ăn uống
 ├─ Đi lại
```

---

## Entity

```csharp
public class Category
{
    Guid Id;

    string Name;

    Guid? ParentId;

    CategoryType Type;

    bool IsDeleted;

    DateTime CreatedAt;
    DateTime UpdatedAt;
}
```

---

# 8. Income Module

## Aggregate Root

```text
Income
```

---

## Entity

```csharp
public class Income
{
    Guid Id;

    decimal Amount;

    Guid CategoryId;

    DateTime IncomeDate;

    string? Note;
}
```

---

# 9. Expense Module

## Aggregate Root

```text
Expense
```

---

## Entity

```csharp
public class Expense
{
    Guid Id;

    decimal Amount;

    Guid CategoryId;

    DateTime ExpenseDate;

    string? Note;
}
```

---

# 10. Debt Module

Đây là module phức tạp nhất.

---

## LoanType

```csharp
public enum LoanType
{
    Borrow,
    Lend
}
```

---

## Debt

```csharp
public class Debt
{
    Guid Id;

    string PersonName;

    decimal OriginalAmount;

    decimal RemainingAmount;

    LoanType Type;

    DateTime StartDate;

    DateTime DueDate;
}
```

---

## Debt Payment

```csharp
public class DebtPayment
{
    Guid Id;

    Guid DebtId;

    decimal Amount;

    DateTime PaymentDate;

    string? Note;
}
```

---

## Aggregate

```text
Debt
 └── DebtPayments
```

---

# 11. Quan Hệ Domain

```mermaid
graph TD

Category --> Income
Category --> Expense

Debt --> DebtPayment

Income --> Report
Expense --> Report
Debt --> Report
```

---

# 12. Soft Delete

Mọi Entity phải hỗ trợ Soft Delete.

---

## Interface

```csharp
public interface ISoftDelete
{
    bool IsDeleted { get; set; }
}
```

---

## Global Query Filter

```csharp
builder.HasQueryFilter(x => !x.IsDeleted);
```

---

# 13. Audit Fields

Tất cả Entity phải có:

```csharp
CreatedAt
UpdatedAt
DeletedAt

CreatedBy
UpdatedBy
DeletedBy
```

---

# 14. Repository Pattern

## Interface

```csharp
public interface IRepository<T>
{
    Task<T?> GetByIdAsync(Guid id);

    Task<List<T>> ListAsync();

    Task AddAsync(T entity);

    Task UpdateAsync(T entity);

    Task DeleteAsync(T entity);
}
```

---

# 15. Unit Of Work

## Interface

```csharp
public interface IUnitOfWork
{
    Task CommitAsync();

    Task RollbackAsync();
}
```

---

# 16. Presentation Layer

## Thư Mục

```text
Views
ViewModels
Converters
Behaviors
Resources
Styles
```

---

## Rule

ViewModel không được:

```text
Gọi DbContext
Gọi SQL
Gọi Repository
```

ViewModel chỉ được gọi:

```text
Controller
```

---

# 17. Controller Layer

## Chứa

```text
CategoryController
IncomeController
ExpenseController
DebtController
ReportController
```

---

## Rule

Controller điều phối:

```text
UseCases
Services
Validators
```

Controller không truy cập UI.

---

# 18. Application Layer

## Chứa

```text
Commands
Queries
Services
DTOs
Validators
Interfaces
```

---

## Ví Dụ

```text
CreateIncomeCommand
UpdateIncomeCommand
DeleteIncomeCommand

CreateDebtCommand
DeleteDebtCommand
```

---

# 19. Persistence Layer

## Chứa

```text
AppDbContext

Configurations

Migrations

Repositories

Database Providers
```

---

# 20. Logging

Sử dụng:

```text
Serilog
```

---

## Log Folder

```text
logs/
```

Ví dụ:

```text
logs/log-2026-12-02.txt
```

---

# 21. Backup

Ứng dụng phải hỗ trợ:

```text
Backup Database
Restore Database
```

---

## Folder

```text
backup/
```

---

## File Name

```text
finance_yyyyMMdd.zip
```

---

# 22. Auto Update

## Project

```text
FinanceManager.Update
```

---

## Flow

```mermaid
flowchart TD

A[Start App]
B[Check Version]
C[Download Package]
D[Verify Package]
E[Install]
F[Restart]

A --> B
B --> C
C --> D
D --> E
E --> F
```

---

# 23. Coding Standards

## Async

Bắt buộc:

```csharp
async/await
```

Không sử dụng:

```csharp
.Result
.Wait()
```

---

## Nullable

```xml
<Nullable>enable</Nullable>
```

---

## Implicit Usings

```xml
<ImplicitUsings>enable</ImplicitUsings>
```

---

## Namespace

```text
FinanceManager.*
```

---

# 24. Sprint Kế Hoạch

## Sprint 1

```text
Solution Setup
Dependency Injection
Logging
Database
```

---

## Sprint 2

```text
Category Module
CRUD
Tree View
Soft Delete
```

---

## Sprint 3

```text
Income Module
```

---

## Sprint 4

```text
Expense Module
```

---

## Sprint 5

```text
Debt Module
```

---

## Sprint 6

```text
Debt Payment Module
```

---

## Sprint 7

```text
Dashboard
Report
Statistics
```

---

## Sprint 8

```text
Backup
Restore
Excel Export
PDF Export
```

---

## Sprint 9

```text
Auto Update
Settings
Optimization
```

---

## Sprint 10

```text
Testing
Release
Documentation
```

---

# 25. AI Agent Rules

AI Agent phải tuân thủ các quy tắc sau:

1. Không đặt Business Logic trong ViewModel.
2. Không truy cập Database từ View.
3. Không gọi DbContext từ Presentation.
4. Mọi CRUD phải đi qua Repository.
5. Mọi Transaction phải thông qua UnitOfWork.
6. Mọi thao tác I/O phải Async.
7. Mọi Entity phải hỗ trợ Soft Delete.
8. Domain không được phụ thuộc UI.
9. Domain không được phụ thuộc EF Core.
10. Ưu tiên CommunityToolkit.Mvvm.
11. Ưu tiên EF Fluent Configuration.
12. Không dùng Data Annotation khi có thể dùng Fluent API.
13. Mọi Service phải đăng ký DI.
14. Mọi migration được quản lý tập trung trong Persistence.
15. Support SQLite, SQL Server LocalDB và PostgreSQL.
16. Không hardcode Connection String.
17. Không viết code-behind ngoại trừ xử lý UI đặc biệt.
18. Ưu tiên Unit Test cho Application Layer.
19. Ưu tiên SOLID, KISS, DRY.
20. Code phải dễ mở rộng cho Multi Database và Cloud Sync trong tương lai.

---

# 26. Mục Tiêu Cuối Cùng

Ứng dụng phải đạt:

- Dễ bảo trì
- Dễ mở rộng
- Hỗ trợ nhiều Database
- Tách biệt UI và Business
- Tương thích AI Code Generation
- Có thể nâng cấp thành Client/Server trong tương lai
- Có thể bổ sung Mobile App và Cloud Sync mà không phá vỡ Domain hiện tại

Ghi chú quan trọng:
+ Không biết phải hỏi
+ Không tự suy diễn bussiness
+ Xưng hô anh/em với nhau cho dễ thương