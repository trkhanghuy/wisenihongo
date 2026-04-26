# 🐳 Hướng Dẫn Chạy Nhanh với Docker

Cách này giúp bạn chạy toàn bộ **Backend (Spring Boot)**, **MySQL**, và **PostgreSQL** chỉ với 1 lệnh đơn giản. Đây là cách **gọn nhất** để khởi chạy dự án mà không cần cài đặt môi trường phức tạp (như Java, Maven, hay MySQL thủ công).

## 1. Yêu Cầu
- Đã cài **Docker Desktop** (và bật nó lên).
- Đã cài **Node.js** và **pnpm** (để chạy Frontend).

---

## 2. Cách Chạy

### 🟢 Bước 1: Khởi Động Backend & Database (Docker)
Mở terminal tại thư mục gốc của dự án (`doanwisequiz`) và chạy lệnh:

```bash
docker compose up -d
```

**Điều gì sẽ xảy ra?**
1. **MySQL** (cho backend) và **Postgres** (cho frontend) sẽ tự động được tải về và khởi chạy.
2. **Backend (Spring Boot)** sẽ tự động được build từ source code và khởi chạy.

⏳ _Lần đầu chạy có thể mất vài phút để tải image và build Java._

### 🟢 Bước 2: Chạy Frontend (Next.js)
Vì Frontend phát triển tốt nhất ở môi trường ngoài (để Hot Reload nhanh), hãy mở một **terminal mới** (vẫn ở thư mục gốc) và chạy:

```bash
pnpm install  # (Chỉ cần chạy lần đầu)
pnpm dev
```

---

## 3. Kiểm Tra Kết Quả

Sau khi chạy xong, bạn có thể truy cập:

- **Frontend App**: [http://localhost:3000](http://localhost:3000)
- **Backend API**: [http://localhost:8080/api/quiz](http://localhost:8080/api/quiz)
- **Drizzle Studio** (Quản lý Data UI): [https://local.drizzle.studio](https://local.drizzle.studio) (nếu bạn chạy lệnh `pnpm db:studio` ở terminal khác)

### Thông Tin Database (Nếu cần kết nối tool ngoài)
- **MySQL**:
  - Host: `localhost` | Port: `3306`
  - User: `hbstudent` | Pass: `hbstudent`
  - DB: `wisequiz`
- **PostgreSQL**:
  - Host: `localhost` | Port: `5432`
  - User: `postgres` | Pass: `postgres`
  - DB: `main`

---

## 4. Các Lệnh Thường Dùng

### Dừng và Xóa Containers
Khi không làm việc nữa, để dừng và giải phóng tài nguyên:
```bash
docker compose down
```

### Xem Logs Backend
Nếu muốn xem backend đang chạy gì (hoặc có lỗi gì):
```bash
docker compose logs -f backend
```

### Build Lại Backend
Nếu bạn vừa **sửa code Java** và muốn cập nhật lại backend trong Docker:
```bash
docker compose up -d --build backend
```

---

## ⚠️ Lưu Ý Quan Trọng
1. **Tắt MySQL/Postgres Local**: Nếu máy bạn đang chạy XAMPP hoặc cài sẵn Postgres, hãy **TẮT** chúng đi để tránh lỗi xung đột cổng (`Port 3306/5432 already in use`).
2. **Backend chưa sẵn sàng?**: Backend Java khởi động mất khoảng 15-30s. Nếu Frontend báo lỗi kết nối ngay khi vừa chạy Docker, hãy đợi một chút rồi reload trang.
