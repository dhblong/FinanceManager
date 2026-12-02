# Finance Manager

Finance Manager là ứng dụng desktop quản lý tài chính cá nhân, được xây dựng bằng .NET 11 và WPF. Mục tiêu của dự án là giúp người dùng theo dõi thu nhập, chi tiêu, các khoản nợ và xem báo cáo tài chính trong một ứng dụng.

> **Trạng thái hiện tại:** Dự án mới có solution và cấu trúc khung. Các màn hình, luồng xử lý và nghiệp vụ bên dưới là định hướng theo đặc tả; hiện chưa được triển khai.

## Chức năng dự kiến

- Quản lý danh mục thu nhập và chi tiêu, hỗ trợ danh mục cha/con tối đa hai cấp.
- Ghi nhận thu nhập và chi tiêu theo danh mục, ngày và ghi chú.
- Theo dõi khoản vay và cho vay, bao gồm các lần thanh toán.
- Tổng hợp dữ liệu thu nhập, chi tiêu và nợ để lập báo cáo.
- Hỗ trợ SQLite, SQL Server LocalDB và PostgreSQL.
- Định hướng bổ sung cài đặt, sao lưu/khôi phục và cập nhật ứng dụng.

## Use case dự kiến

```mermaid
flowchart LR
    User([Người dùng])

    subgraph FinanceManager["Finance Manager"]
        Categories([Quản lý danh mục])
        Income([Quản lý thu nhập])
        Expense([Quản lý chi tiêu])
        Debt([Quản lý khoản vay và cho vay])
        Payment([Ghi nhận thanh toán nợ])
        Reports([Xem báo cáo])
        Export([Xuất Excel / PDF])
        Settings([Quản lý cài đặt])
        Database([Chọn loại cơ sở dữ liệu])
        Backup([Sao lưu / khôi phục dữ liệu])
        Update([Kiểm tra cập nhật])
    end

    User --> Categories
    User --> Income
    User --> Expense
    User --> Debt
    User --> Payment
    User --> Reports
    User --> Export
    User --> Settings
    User --> Database
    User --> Backup
    User --> Update
```

Sơ đồ thể hiện phạm vi use case theo đặc tả, không phải chức năng đã hoàn thành.

## Chu trình người dùng dự kiến

1. **Mở ứng dụng** và chọn hoặc cấu hình cơ sở dữ liệu phù hợp.
2. **Chuẩn bị danh mục** thu nhập và chi tiêu để phân loại các giao dịch.
3. **Ghi nhận thu nhập, chi tiêu** với số tiền, danh mục, ngày và ghi chú tùy chọn.
4. **Theo dõi các khoản nợ**: tạo khoản vay/cho vay và ghi nhận các lần thanh toán.
5. **Xem báo cáo** tổng hợp từ dữ liệu thu nhập, chi tiêu và nợ.
6. **Quản lý cài đặt và dữ liệu**; các luồng sao lưu/khôi phục được định hướng bổ sung sau.

Các bước trên mô tả hành trình mục tiêu, không hàm ý rằng ứng dụng hiện đã có những màn hình hoặc chức năng này.

## Kiến trúc

Solution áp dụng Clean Architecture, MVVM và DDD Lite. Các project nằm trong `src/`:

| Project | Vai trò dự kiến |
| --- | --- |
| `FinanceManager.App` | Entry point và composition root của ứng dụng WPF |
| `FinanceManager.Presentation` | Views, ViewModels và thành phần giao diện |
| `FinanceManager.Controllers` | Điều phối use case giữa Presentation và Application |
| `FinanceManager.Application` | Use case, DTO, validator, service và interface |
| `FinanceManager.Domain` | Mô hình và quy tắc cốt lõi của domain |
| `FinanceManager.Persistence` | EF Core, cấu hình lưu trữ và database providers |
| `FinanceManager.Infrastructure` | Thành phần hạ tầng như logging và adapter |
| `FinanceManager.Reporting` | Thành phần phục vụ báo cáo và xuất dữ liệu |
| `FinanceManager.Shared` | Thành phần dùng chung |
| `FinanceManager.Update` | Project dành cho chức năng cập nhật ứng dụng |

Presentation không truy cập trực tiếp database. Domain không phụ thuộc WPF hay EF Core. Solution hướng tới hỗ trợ soft delete, audit fields, Repository và Unit of Work.

## Chạy ứng dụng

Yêu cầu .NET 11 SDK và Windows Desktop Runtime. Từ thư mục gốc solution, chạy:

```powershell
dotnet run --project .\src\FinanceManager.App\FinanceManager.App.csproj
```

## Công nghệ

- .NET 11, WPF, MVVM
- Entity Framework Core
- CommunityToolkit.Mvvm
- FluentValidation, AutoMapper
- Serilog
- SQLite, SQL Server LocalDB, PostgreSQL (định hướng hỗ trợ qua database providers)
