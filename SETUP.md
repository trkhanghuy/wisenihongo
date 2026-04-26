# 🚀 Hướng Dẫn Setup Project Wise Quiz

> **Lưu ý:** Đây là hướng dẫn nhanh để chạy project. Xem `README.md` để biết chi tiết đầy đủ.

## 📋 Yêu Cầu Hệ Thống

### Bắt Buộc
- **Node.js**: >= 22.10.0
- **pnpm**: ^9.15.4
- **Java**: 17 hoặc cao hơn
- **Maven**: 3.6+ (hoặc sử dụng Maven Wrapper có sẵn - `mvnw`)
- **MySQL**: 8.0+ (khuyến nghị dùng **XAMPP**)

### Tùy Chọn
- **PostgreSQL**: 17+ (chỉ cần nếu dùng tính năng Folders, StarredFlashcard, Activity)
- **Docker** (để chạy PostgreSQL nếu cần)

---

## 🔧 Bước 1: Cài Đặt Dependencies

### 1.1. Cài Node.js và pnpm

**macOS (Homebrew):**
```bash
brew install node@22
brew install pnpm
```

**Linux:**
```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs
npm install -g pnpm@9.15.4
```

**Windows:**
- Tải Node.js từ [nodejs.org](https://nodejs.org/)
- Cài pnpm: `npm install -g pnpm@9.15.4`

### 1.2. Cài Java 17

**macOS:**
```bash
brew install openjdk@17
```

**Linux:**
```bash
sudo apt-get update
sudo apt-get install openjdk-17-jdk
```

**Windows:**
- Tải JDK 17 từ [Oracle](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html) hoặc [Adoptium](https://adoptium.net/)

### 1.3. Cài MySQL (XAMPP - Khuyến nghị)

**Windows:**
1. Tải XAMPP từ [apachefriends.org](https://www.apachefriends.org/)
2. Cài đặt và mở XAMPP Control Panel
3. Click **Start** cho MySQL service

**macOS:**
- Tải XAMPP từ [apachefriends.org](https://www.apachefriends.org/)
- Hoặc: `brew install mysql && brew services start mysql`

**Linux:**
```bash
sudo apt-get update
sudo apt-get install mysql-server
sudo systemctl start mysql
```

### 1.4. Cài Dependencies cho Project

```bash
# Trong thư mục root của project
pnpm install
```

---

## 🗄️ Bước 2: Cấu Hình Database

### 2.1. Tạo Database MySQL

**Cách 1: Qua phpMyAdmin (XAMPP)**
1. Mở XAMPP Control Panel, Start MySQL
2. Truy cập: http://localhost/phpmyadmin
3. Click **New** (Tạo database mới)
4. Database name: `wisequiz`
5. Collation: `utf8mb4_unicode_ci`
6. Click **Create**

**Cách 2: Qua Command Line**
```bash
# Với XAMPP, đường dẫn MySQL:
# Windows: C:\xampp\mysql\bin\mysql.exe
# macOS: /Applications/XAMPP/xamppfiles/bin/mysql

mysql -u root
```

Trong MySQL console:
```sql
CREATE DATABASE wisequiz CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
EXIT;
```

### 2.2. Tạo User (Tùy chọn - khuyến nghị)

```sql
CREATE USER 'hbstudent'@'localhost' IDENTIFIED BY 'hbstudent';
GRANT ALL PRIVILEGES ON wisequiz.* TO 'hbstudent'@'localhost';
FLUSH PRIVILEGES;
```

**Lưu ý:** Nếu dùng XAMPP với user `root` và không có password, có thể bỏ qua bước này.

---

## ⚙️ Bước 3: Cấu Hình Backend

### 3.1. Cấu Hình MySQL Connection

Mở file: `wisequiz/src/main/resources/application.properties`

**Nếu dùng XAMPP với user `root` (không password):**
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/wisequiz
spring.datasource.username=root
spring.datasource.password=
```

**Nếu dùng user `hbstudent`:**
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/wisequiz
spring.datasource.username=hbstudent
spring.datasource.password=hbstudent
```

### 3.2. Kiểm Tra Cấu Hình Khác

File `application.properties` đã được cấu hình sẵn:
```properties
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
```

**Lưu ý:** `ddl-auto=update` sẽ tự động tạo tables khi chạy backend lần đầu.

---

## 🔐 Bước 4: Cấu Hình Environment Variables

### 4.1. Kiểm Tra File `.env`

File `.env` đã được tạo sẵn ở root project với các giá trị placeholder.

**Nếu chưa có file `.env`, tạo mới:**
```bash
touch .env
```

### 4.2. Nội Dung File `.env` (Mẫu)

```env
# PostgreSQL (Tùy chọn - chỉ cần nếu dùng Folders, StarredFlashcard, Activity)
POSTGRES_URL=postgresql://postgres:postgres@localhost:5432/main

# Authentication
AUTH_SECRET=development-secret-key-min-32-chars-long-for-local-testing-only-123456789
AUTH_GOOGLE_ID=placeholder-google-client-id-for-development
AUTH_GOOGLE_SECRET=placeholder-google-client-secret-for-development
AUTH_GITHUB_ID=placeholder-github-client-id-for-development
AUTH_GITHUB_SECRET=placeholder-github-client-secret-for-development
AUTH_RESEND_KEY=placeholder-resend-api-key-for-development
AUTH_EMAIL_FROM=noreply@example.com

# API Configuration
NEXT_PUBLIC_API_URL=http://localhost:8080
NEXT_PUBLIC_WS_URL=http://localhost:8080/ws

# AWS S3 (Placeholder)
NEXT_PUBLIC_S3_REGION=us-east-1
NEXT_PUBLIC_S3_ACCESS_KEY=placeholder-s3-access-key-for-development
NEXT_PUBLIC_S3_SECRET_KEY=placeholder-s3-secret-key-for-development
NEXT_PUBLIC_S3_BUCKET_NAME=placeholder-bucket-name-for-development

# Environment
NODE_ENV=development
PORT=3000
```

**Lưu ý:** Các giá trị trên là placeholder cho development. Không cần thay đổi nếu chỉ test local.

---

## 🚀 Bước 5: Chạy Project

### 5.1. Chạy Backend (Spring Boot)

**Cách 1: Sử dụng IntelliJ IDEA (Khuyến nghị)**
1. Mở IntelliJ IDEA
2. **File** → **Open** → Chọn thư mục `wisequiz`
3. Đợi IntelliJ download dependencies
4. Mở file `QuizApplication.java`
5. Click phải → **Run 'QuizApplication'**

**Cách 2: Command Line**
```bash
cd wisequiz
./mvnw spring-boot:run
```

Backend sẽ chạy tại: **http://localhost:8080**

**Kiểm tra backend đã chạy:**
```bash
curl http://localhost:8080/api/quiz
```

### 5.2. Chạy Frontend (Next.js)

**Mở terminal mới:**
```bash
# Quay lại root directory
cd /path/to/quizlet-clone

# Chạy frontend
pnpm dev
```

Frontend sẽ chạy tại: **http://localhost:3000**

---

## ✅ Bước 6: Kiểm Tra

1. **Backend:**
   - Truy cập: http://localhost:8080/api/quiz
   - Nếu thấy JSON response → Backend OK ✅

2. **Frontend:**
   - Truy cập: http://localhost:3000
   - Nếu thấy trang chủ → Frontend OK ✅

3. **Database:**
   - Kiểm tra MySQL đang chạy (XAMPP Control Panel)
   - Kiểm tra database `wisequiz` đã được tạo

---

## 🐛 Troubleshooting

### Lỗi: "Cannot connect to MySQL"

**Giải pháp:**
1. Kiểm tra MySQL đang chạy (XAMPP Control Panel)
2. Kiểm tra port 3306 không bị chiếm
3. Kiểm tra `application.properties` có đúng username/password không

### Lỗi: "Port 8080 already in use"

**Giải pháp:**
```bash
# Tìm process đang dùng port 8080
# macOS/Linux:
lsof -i :8080
kill -9 <PID>

# Windows:
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Lỗi: "Port 3000 already in use"

**Giải pháp:**
```bash
# macOS/Linux:
lsof -i :3000
kill -9 <PID>

# Hoặc đổi port:
PORT=3001 pnpm dev
```

### Lỗi: "pnpm: command not found"

**Giải pháp:**
```bash
npm install -g pnpm@9.15.4
```

### Lỗi: "Java version not found"

**Giải pháp:**
- Kiểm tra Java version: `java -version`
- Phải là Java 17 hoặc cao hơn
- Cài đặt Java 17 nếu chưa có

### Lỗi: "Database 'wisequiz' doesn't exist"

**Giải pháp:**
- Tạo database theo Bước 2.1
- Hoặc đổi tên database trong `application.properties`

---

## 📝 Lưu Ý Quan Trọng

1. **MySQL phải chạy trước khi start backend**
2. **Backend phải chạy trước khi start frontend**
3. **File `.env` phải ở root directory**
4. **Nếu dùng XAMPP, user mặc định là `root` (không password)**
5. **Spring Boot sẽ tự động tạo tables lần đầu chạy** (với `ddl-auto=update`)

---

## 🎓 Tạo Admin User (Tùy chọn)

Sau khi chạy project, đăng ký user mới qua frontend, sau đó thêm role admin:

```sql
-- Đăng nhập MySQL
mysql -u root wisequiz

-- Tìm user ID
SELECT id, username, email FROM app_user WHERE username = 'your_username';

-- Thêm ROLE_ADMIN (thay your_user_id)
INSERT INTO app_user_roles (app_user_id, roles_id) 
VALUES (your_user_id, 2);
```

---

## 📚 Tài Liệu Tham Khảo

- Xem `README.md` để biết chi tiết đầy đủ
- API Documentation: http://localhost:8080/api
- Frontend: http://localhost:3000

---

## 🆘 Cần Giúp Đỡ?

Nếu gặp vấn đề, kiểm tra:
1. Tất cả dependencies đã cài đặt chưa
2. MySQL đang chạy chưa
3. Port 8080 và 3000 có bị chiếm không
4. File `.env` có đúng format không
5. `application.properties` có cấu hình đúng không

---

**Chúc bạn setup thành công! 🎉**

