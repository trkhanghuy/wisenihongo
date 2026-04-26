# 📚 Wise Quiz - Hệ Thống Học Tập và Quiz Online

<p align="center">
	<h1 align="center"><b>Wise Quiz</b></h1>
	<p align="center">
		Hệ thống học tập và quiz online mã nguồn mở được xây dựng với công nghệ hiện đại
	</p>
</p>

## 📋 Mục Lục

- [Giới Thiệu](#giới-thiệu)
- [Tính Năng](#tính-năng)
- [Công Nghệ Sử Dụng](#công-nghệ-sử-dụng)
- [Yêu Cầu Hệ Thống](#yêu-cầu-hệ-thống)
- [Hướng Dẫn Cài Đặt](#hướng-dẫn-cài-đặt)
  - [1. Cài Đặt Dependencies](#1-cài-đặt-dependencies)
  - [2. Cấu Hình Database](#2-cấu-hình-database)
  - [3. Cấu Hình Biến Môi Trường](#3-cấu-hình-biến-môi-trường)
  - [4. Khởi Chạy Backend (Spring Boot)](#4-khởi-chạy-backend-spring-boot)
  - [5. Khởi Chạy Frontend (Next.js)](#5-khởi-chạy-frontend-nextjs)
- [Cấu Trúc Project](#cấu-trúc-project)
- [API Documentation](#api-documentation)
- [Troubleshooting](#troubleshooting)

---

## 🎯 Giới Thiệu

WiseQuiz là một hệ thống học tập và quiz online toàn diện, bao gồm:

- **Study Sets**: Quản lý bộ thẻ học tập (flashcards)
- **Quiz System**: Hệ thống quiz với nhiều chế độ
- **Multiplayer Quiz**: Quiz nhiều người chơi với 2 chế độ (Synchronized & Individual)
- **4 Chế Độ Học Tập**: Flashcards, Learn, Test, Match
- **NihonGo**: Module chuyên sâu học Tiếng Nhật

---

## ✨ Tính Năng

### Study Sets & Flashcards
- 📁 Quản lý study sets, flashcards & folders
- 🌟 Đánh dấu flashcard yêu thích
- 🖨 In study set
- 📤 Xuất study set
- 🔁 Kết hợp 2 study sets
- 🎉 Hiệu ứng animation cho flashcards

### Quiz System
- 🎮 Tạo và quản lý quiz
- 📝 Quản lý câu hỏi (multiple choice, true/false)
- 🎯 2 chế độ multiplayer:
  - **Synchronized Mode**: Tất cả người chơi trả lời cùng một câu hỏi
  - **Individual Mode**: Mỗi người chơi có bộ câu hỏi riêng
- 📊 Theo dõi lịch sử và điểm số
- 🔀 Xáo trộn câu hỏi và đáp án

### 4 Chế Độ Học Tập
- **Flashcards**: Xem và lật thẻ để học
- **Learn**: Học tích cực với câu hỏi trắc nghiệm
- **Test**: Kiểm tra kiến thức với nhiều dạng câu hỏi
- **Match**: Ghép đôi term và definition

### 🎌 Module Tiếng Nhật (NihonGo)
- 💮 **Tra Cứu Chiết Tự**: Interactive Kanji viewer với bản đồ phân tách bộ thủ (Radical Graph) tuỳ biến.
- ✍️ **Luyện Viết**: Bảng vẽ HTML5 Canvas luyện viết Kanji.
- 🎴 **Flashcard SRS**: Hệ thống thẻ nhớ thông minh tích hợp thuật toán lặp lại ngắt quãng (SM-2, spaced repetition).
- 📦 **Khoá Học (Courses)**: Gói học tập theo lộ trình cấu trúc chuẩn hoá N5-N1.

### Khác
- 🔐 Xác thực OAuth (Google, GitHub)
- 📣 Optimistic UI
- 📅 Theo dõi hoạt động người dùng
- 🌙 Light/Dark mode
- 👥 Quản lý người dùng và quyền admin
- ⚙️ System Settings (đang phát triển - hiện lưu tạm trong localStorage)

---

## 🛠 Công Nghệ Sử Dụng

### Backend
- **Java 17**
- **Spring Boot 2.7.0**
- **Spring Security** (JWT Authentication)
- **Spring WebSocket** (STOMP)
- **MySQL** (Database chính)
- **JPA/Hibernate** (ORM)
- **Apache POI** (Xử lý Excel)
- **Apache Tika** (Xử lý Word documents)
- **Auth0 JWT** (Token management)

### Frontend
- **Node.js >= 22.10.0**
- **Next.js 16** (React Framework)
- **TypeScript**
- **tRPC** (Type-safe APIs)
- **React Query** (Data fetching)
- **TailwindCSS** (Styling)
- **PostgreSQL** (Tùy chọn - chỉ cho Folders, StarredFlashcard, Activity)
- **Drizzle ORM** (Database ORM)
- **NextAuth.js** (Authentication)
- **Framer Motion** (Animations)
- **pnpm** (Package manager)

**Lưu ý quan trọng:** 
- **Study Sets và Quiz được lưu trong MySQL** (backend Java)
- **PostgreSQL chỉ dùng cho một số tính năng phụ:** Folders, StarredFlashcard, Activity
- Nếu không dùng các tính năng trên, có thể bỏ qua PostgreSQL

### Infrastructure
- **Docker** (Containerization)
- **Turbo** (Monorepo build system)

---

## 💻 Yêu Cầu Hệ Thống

### Bắt Buộc
- **Node.js**: >= 22.10.0
- **pnpm**: ^9.15.4
- **Java**: 17 hoặc cao hơn
- **Maven**: 3.6+ (hoặc sử dụng Maven Wrapper có sẵn)
- **MySQL**: 8.0+ (hoặc MariaDB 10.4+) - **Database chính cho Study Sets và Quiz**
- **XAMPP** (hoặc MySQL standalone) - Khuyến nghị dùng XAMPP

### Tùy Chọn
- **PostgreSQL**: 17+ (chỉ cần nếu dùng tính năng Folders, StarredFlashcard, Activity)
- **Docker** & **Docker Compose** (để chạy PostgreSQL)
- **IntelliJ IDEA Community Edition** (để phát triển backend Java)
- **Visual Studio Code** (để phát triển frontend)
- **Git** (để clone repository)

---

## 🚀 Hướng Dẫn Cài Đặt

> **💡 Lưu ý:** File `.env` đã được cấu hình sẵn với các giá trị mặc định. Bạn chỉ cần setup database và chạy project!

### 1. Cài Đặt Dependencies

#### 1.1. Clone Repository

```bash
git clone <repository-url>
cd quizlet-clone
```

#### 1.2. Cài Đặt Node.js và pnpm

**Trên macOS (với Homebrew):**
```bash
brew install node@22
brew install pnpm
```

**Trên Linux:**
```bash
# Cài đặt Node.js 22
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs

# Cài đặt pnpm
npm install -g pnpm@9.15.4
```

**Trên Windows:**
- Tải và cài đặt Node.js từ [nodejs.org](https://nodejs.org/)
- Cài đặt pnpm: `npm install -g pnpm@9.15.4`

#### 1.3. Cài Đặt Java 17

**Trên macOS:**
```bash
brew install openjdk@17
```

**Trên Linux:**
```bash
sudo apt-get update
sudo apt-get install openjdk-17-jdk
```

**Trên Windows:**
- Tải và cài đặt JDK 17 từ [Oracle](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html) hoặc [Adoptium](https://adoptium.net/)

#### 1.4. Cài Đặt MySQL

**Khuyến nghị: Sử dụng XAMPP (Dễ dàng nhất)**

**Trên Windows:**
1. Tải XAMPP từ [apachefriends.org](https://www.apachefriends.org/)
2. Cài đặt XAMPP
3. Mở XAMPP Control Panel
4. Start MySQL service

**Trên macOS:**
```bash
# Cách 1: Sử dụng XAMPP
# Tải từ: https://www.apachefriends.org/

# Cách 2: Sử dụng Homebrew
brew install mysql
brew services start mysql
```

**Trên Linux:**
```bash
sudo apt-get update
sudo apt-get install mysql-server
sudo systemctl start mysql
sudo systemctl enable mysql
```

**Lưu ý:** XAMPP mặc định:
- **User**: `root`
- **Password**: (để trống)
- **Port**: `3306`

#### 1.5. Cài Đặt Dependencies cho Frontend

```bash
# Cài đặt tất cả dependencies
pnpm install
```

---

### 2. Cấu Hình Database

#### 2.1. Cấu Hình MySQL (Backend - Database Chính)

**Cách 1: Sử dụng XAMPP (Khuyến nghị)**

1. **Mở XAMPP Control Panel và Start MySQL**

2. **Tạo database qua phpMyAdmin:**
   - Truy cập: http://localhost/phpmyadmin
   - Click **New** (Tạo database mới)
   - Database name: `wisequiz`
   - Collation: `utf8mb4_unicode_ci`
   - Click **Create**

3. **Tạo user `hbstudent` (khuyến nghị):**
   - Trong phpMyAdmin, click tab **SQL**
   - Chạy lệnh:
   ```sql
   CREATE USER 'hbstudent'@'localhost' IDENTIFIED BY 'hbstudent';
   GRANT ALL PRIVILEGES ON wisequiz.* TO 'hbstudent'@'localhost';
   FLUSH PRIVILEGES;
   ```

4. **Hoặc tạo database qua command line:**
```bash
# XAMPP MySQL thường ở:
# Windows: C:\xampp\mysql\bin\mysql.exe
# macOS: /Applications/XAMPP/xamppfiles/bin/mysql

mysql -u root
```

5. **Trong MySQL console:**
```sql
CREATE DATABASE wisequiz CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'hbstudent'@'localhost' IDENTIFIED BY 'hbstudent';
GRANT ALL PRIVILEGES ON wisequiz.* TO 'hbstudent'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

6. **Import database schema (tùy chọn):**
```bash
# Với XAMPP, sử dụng đường dẫn đầy đủ
# Windows:
C:\xampp\mysql\bin\mysql.exe -u hbstudent -p wisequiz < wisequiz.sql

# macOS:
/Applications/XAMPP/xamppfiles/bin/mysql -u hbstudent -p wisequiz < wisequiz.sql
```

**Lưu ý:** 
- Nếu không import file SQL, Spring Boot sẽ tự động tạo schema khi khởi động (với `spring.jpa.hibernate.ddl-auto=update`)
- Nếu dùng XAMPP với user `root` và không có password, cần cập nhật `application.properties`:
  ```properties
  spring.datasource.username=root
  spring.datasource.password=
  ```

#### 2.2. Cấu Hình PostgreSQL (Tùy Chọn - Chỉ cho Folders, StarredFlashcard, Activity)

**⚠️ Lưu ý:** PostgreSQL chỉ cần thiết nếu bạn sử dụng các tính năng:
- **Folders** (Tổ chức study sets)
- **StarredFlashcard** (Đánh dấu flashcard yêu thích)
- **Activity** (Theo dõi hoạt động)

**Study Sets và Quiz được lưu trong MySQL, không cần PostgreSQL!**

**Cách 1: Sử dụng Docker (Khuyến nghị)**

```bash
cd packages/db
docker-compose up -d
```

Docker sẽ tự động tạo PostgreSQL container với:
- **Host**: localhost
- **Port**: 5432
- **Database**: main
- **User**: postgres
- **Password**: postgres

**Cách 2: Cài Đặt PostgreSQL Trực Tiếp**

**Trên macOS:**
```bash
brew install postgresql@17
brew services start postgresql@17
```

**Trên Linux:**
```bash
sudo apt-get update
sudo apt-get install postgresql-17
sudo systemctl start postgresql
```

**Tạo database:**
```bash
sudo -u postgres psql
```

```sql
CREATE DATABASE main;
CREATE USER postgres WITH PASSWORD 'postgres';
GRANT ALL PRIVILEGES ON DATABASE main TO postgres;
\q
```

**Nếu không dùng Folders/StarredFlashcard:** Có thể bỏ qua bước này và không cần cấu hình `POSTGRES_URL` trong `.env`.

---

### 3. Cấu Hình Biến Môi Trường

#### 3.1. Tạo File `.env` ở Root Project

```bash
# Tạo file .env
touch .env
```

#### 3.2. Cấu Hình Biến Môi Trường

**File `.env` đã được tạo sẵn với các giá trị mặc định cho development.**

Nếu chưa có file `.env`, tạo file mới và copy nội dung sau:

```env
# ============================================
# DATABASE CONFIGURATION
# ============================================

# PostgreSQL (Tùy chọn - chỉ cần nếu dùng Folders, StarredFlashcard, Activity)
# Nếu không dùng các tính năng này, vẫn cần có giá trị này để pass validation
# Có thể dùng giá trị placeholder hoặc setup PostgreSQL thật
POSTGRES_URL=postgresql://postgres:postgres@localhost:5432/main

# MySQL (cho Backend - tự động từ application.properties)
# Không cần cấu hình ở đây, chỉ cần đảm bảo MySQL đang chạy
# Cấu hình trong: wisequiz/src/main/resources/application.properties

# ============================================
# AUTHENTICATION (NextAuth.js)
# ============================================

# Secret key cho NextAuth (giá trị mặc định cho development - đủ 32 ký tự)
AUTH_SECRET=development-secret-key-min-32-chars-long-for-local-testing-only-123456789

# Google OAuth (placeholder - đủ để pass validation)
AUTH_GOOGLE_ID=placeholder-google-client-id-for-development
AUTH_GOOGLE_SECRET=placeholder-google-client-secret-for-development

# GitHub OAuth (placeholder - đủ để pass validation)
AUTH_GITHUB_ID=placeholder-github-client-id-for-development
AUTH_GITHUB_SECRET=placeholder-github-client-secret-for-development

# Email (placeholder - đủ để pass validation)
AUTH_RESEND_KEY=placeholder-resend-api-key-for-development
AUTH_EMAIL_FROM=noreply@example.com

# ============================================
# API CONFIGURATION
# ============================================

# Backend API URL (Spring Boot)
NEXT_PUBLIC_API_URL=http://localhost:8080

# WebSocket URL
NEXT_PUBLIC_WS_URL=http://localhost:8080/ws

# ============================================
# AWS S3 (placeholder - đủ để pass validation)
# ============================================

NEXT_PUBLIC_S3_REGION=us-east-1
NEXT_PUBLIC_S3_ACCESS_KEY=placeholder-s3-access-key-for-development
NEXT_PUBLIC_S3_SECRET_KEY=placeholder-s3-secret-key-for-development
NEXT_PUBLIC_S3_BUCKET_NAME=placeholder-bucket-name-for-development

# ============================================
# ENVIRONMENT
# ============================================

NODE_ENV=development
PORT=3000
```

**Lưu ý:** 
- File `.env` đã được cấu hình sẵn với các giá trị mặc định cho development
- Các giá trị placeholder đủ để pass validation, nhưng OAuth và S3 sẽ không hoạt động thực tế
- Để sử dụng OAuth thật, cần cấu hình lại các giá trị AUTH_GOOGLE_* và AUTH_GITHUB_*

#### 3.3. Cấu Hình OAuth (Tùy Chọn - Chỉ cần nếu muốn dùng OAuth thật)

**Google OAuth:**
1. Truy cập [Google Cloud Console](https://console.cloud.google.com/)
2. Tạo project mới hoặc chọn project hiện có
3. Vào **APIs & Services** > **Credentials**
4. Tạo **OAuth 2.0 Client ID**
5. Thêm **Authorized redirect URIs**: `http://localhost:3000/api/auth/callback/google`
6. Copy **Client ID** và **Client Secret** vào `.env`

**GitHub OAuth:**
1. Truy cập [GitHub Developer Settings](https://github.com/settings/developers)
2. Tạo **New OAuth App**
3. **Authorization callback URL**: `http://localhost:3000/api/auth/callback/github`
4. Copy **Client ID** và **Client Secret** vào `.env`

#### 3.4. Cấu Hình Backend (Spring Boot)

File `wisequiz/src/main/resources/application.properties` đã được cấu hình sẵn:

```properties
spring.datasource.url=jdbc:mysql://${MYSQL_HOST:localhost}:3306/wisequiz
spring.datasource.username=hbstudent
spring.datasource.password=hbstudent

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.jpa.properties.hibernate.format_sql=true
```

**Nếu dùng XAMPP với user `root` và không có password**, cập nhật `application.properties`:

```properties
spring.datasource.username=root
spring.datasource.password=
```

**Nếu MySQL chạy trên host khác**, set biến môi trường:
```bash
export MYSQL_HOST=your-mysql-host
```

---

### 4. Khởi Chạy Backend (Spring Boot)

#### 4.1. Sử Dụng IntelliJ IDEA Community Edition (Khuyến nghị)

1. **Mở IntelliJ IDEA CE**
2. **File** → **Open** → Chọn thư mục `wisequiz`
3. IntelliJ sẽ tự động detect Maven project và download dependencies
4. **Cấu hình Project SDK:**
   - **File** → **Project Structure** → **Project**
   - **Project SDK**: Java 17
   - **Project language level**: 17
5. **Chạy Backend:**
   - Mở file `QuizApplication.java` trong `src/main/java/com/trkhanghuy/quizperson/`
   - Click phải → **Run 'QuizApplication'**
   - Hoặc tạo Run Configuration:
     - **Run** → **Edit Configurations**
     - **Add New** → **Application**
     - **Main class**: `com.trkhanghuy.quizperson.QuizApplication`
     - **Working directory**: `$MODULE_DIR$`

#### 4.2. Hoặc Sử Dụng Command Line

```bash
cd wisequiz

# Build project (lần đầu)
./mvnw clean install

# Khởi chạy backend
./mvnw spring-boot:run
```

Backend sẽ chạy tại: **http://localhost:8080**

**Kiểm tra backend đã chạy:**
```bash
curl http://localhost:8080/api/quiz
```

---

### 5. Khởi Chạy Frontend (Next.js)

#### 5.1. Sử Dụng Visual Studio Code (Khuyến nghị)

1. **Mở VS Code**
2. **File** → **Open Folder** → Chọn thư mục root `quizlet-clone`
3. **Mở Terminal** trong VS Code (Ctrl+` hoặc **Terminal** → **New Terminal**)

#### 5.2. Quay Lại Root Directory (nếu đang ở thư mục wisequiz)

```bash
cd ..
```

#### 5.3. Push Database Schema (Lần Đầu - Chỉ nếu dùng PostgreSQL)

```bash
# Chỉ cần chạy nếu bạn dùng tính năng Folders/StarredFlashcard/Activity
# Nếu không dùng, có thể bỏ qua bước này
pnpm db:push
```

#### 5.4. Khởi Chạy Frontend

```bash
# Khởi chạy tất cả services (Next.js + tRPC)
pnpm dev

# Hoặc chỉ khởi chạy Next.js
pnpm dev:next
```

Frontend sẽ chạy tại: **http://localhost:3000**

---

## 📁 Cấu Trúc Project

```
quizlet-clone/
├── apps/
│   ├── nextjs/              # Next.js Frontend Application
│   │   ├── src/
│   │   │   ├── app/         # Next.js App Router pages
│   │   │   ├── components/  # React components
│   │   │   ├── hooks/       # Custom React hooks
│   │   │   ├── lib/         # Utilities & API config
│   │   │   └── trpc/        # tRPC setup
│   │   └── package.json
│   ├── expo/                # React Native App (tùy chọn)
│   └── auth-proxy/          # Auth proxy service
├── packages/
│   ├── api/                 # tRPC API routers
│   ├── auth/                # NextAuth.js configuration
│   ├── db/                  # Database schema & client
│   │   ├── src/schema/      # Drizzle ORM schemas
│   │   └── docker-compose.yml
│   ├── ui/                  # Shared UI components
│   └── validators/          # Zod validators
├── wisequiz/                # Spring Boot Backend
│   ├── src/main/java/      # Java source code
│   │   └── com/trkhanghuy/quizperson/
│   │       ├── controller/  # REST controllers
│   │       ├── service/    # Business logic
│   │       ├── model/       # Entity models
│   │       ├── repo/        # JPA repositories
│   │       └── config/      # Spring configuration
│   ├── src/main/resources/
│   │   └── application.properties
│   ├── pom.xml             # Maven dependencies
│   └── mvnw                # Maven wrapper
├── wisequiz.sql            # MySQL database dump
├── package.json            # Root package.json
├── turbo.json             # Turbo monorepo config
└── README.md              # File này
```

---

## 📡 API Documentation

### Backend API (Spring Boot)

Base URL: `http://localhost:8080/api`

#### Authentication
- `POST /api/login` - Đăng nhập
- `POST /api/register` - Đăng ký

#### Quiz
- `GET /api/quiz` - Lấy danh sách quiz
- `GET /api/quiz/{id}` - Lấy chi tiết quiz
- `POST /api/quiz` - Tạo quiz mới
- `PUT /api/quiz/{id}` - Cập nhật quiz
- `DELETE /api/quiz/{id}` - Xóa quiz

#### Study Sets
- `GET /api/studysets` - Lấy danh sách study sets
- `GET /api/studysets/{id}` - Lấy chi tiết study set
- `POST /api/studysets` - Tạo study set mới
- `PUT /api/studysets/{id}` - Cập nhật study set
- `DELETE /api/studysets/{id}` - Xóa study set

#### WebSocket (Quiz Multiplayer)
- Endpoint: `ws://localhost:8080/ws`
- Topics:
  - `/topic/quiz/rooms` - Danh sách rooms
  - `/topic/quiz/room/{roomId}` - Room cụ thể

### Frontend API (tRPC)

Base URL: `http://localhost:3000/api/trpc`

Tất cả API được type-safe thông qua tRPC. Xem chi tiết trong `packages/api/src/router/`.

---

## 🔧 Troubleshooting

### Lỗi: "Cannot connect to MySQL"

**Nguyên nhân:** MySQL chưa khởi động hoặc cấu hình sai.

**Giải pháp:**

**Nếu dùng XAMPP:**
1. Mở **XAMPP Control Panel**
2. Click **Start** cho MySQL service
3. Kiểm tra port 3306 đang chạy

**Nếu dùng MySQL standalone:**
```bash
# Kiểm tra MySQL đang chạy
mysql -u hbstudent -p -e "SELECT 1"

# Nếu lỗi, khởi động MySQL
# macOS:
brew services start mysql

# Linux:
sudo systemctl start mysql

# Windows: Khởi động MySQL service từ Services
```

**Nếu dùng XAMPP với user `root` và không có password:**
- Cập nhật `wisequiz/src/main/resources/application.properties`:
  ```properties
  spring.datasource.username=root
  spring.datasource.password=
  ```

### Lỗi: "Cannot connect to PostgreSQL"

**Nguyên nhân:** PostgreSQL chưa khởi động hoặc Docker container chưa chạy.

**Lưu ý:** Lỗi này chỉ xảy ra nếu bạn sử dụng tính năng Folders, StarredFlashcard, hoặc Activity. Nếu không dùng các tính năng này, có thể bỏ qua PostgreSQL.

**Giải pháp:**
```bash
# Kiểm tra Docker container
docker ps

# Nếu container chưa chạy
cd packages/db
docker-compose up -d

# Kiểm tra kết nối
psql postgresql://postgres:postgres@localhost:5432/main
```

**Nếu không dùng PostgreSQL:** Có thể comment hoặc xóa `POSTGRES_URL` trong file `.env` và bỏ qua lỗi này.

### Lỗi: "Port 8080 already in use"

**Nguyên nhân:** Port 8080 đã được sử dụng bởi process khác.

**Giải pháp:**
```bash
# Tìm process đang dùng port 8080
# macOS/Linux:
lsof -i :8080

# Windows:
netstat -ano | findstr :8080

# Kill process hoặc đổi port trong application.properties
```

### Lỗi: "Port 3000 already in use"

**Nguyên nhân:** Port 3000 đã được sử dụng.

**Giải pháp:**
```bash
# Tìm và kill process
# macOS/Linux:
lsof -i :3000
kill -9 <PID>

# Hoặc đổi port
PORT=3001 pnpm dev
```

### Lỗi: "AUTH_SECRET is missing"

**Nguyên nhân:** Chưa cấu hình AUTH_SECRET trong `.env`.

**Giải pháp:**
```bash
# Tạo AUTH_SECRET
openssl rand -base64 32

# Thêm vào file .env
echo "AUTH_SECRET=<generated-secret>" >> .env
```

### Lỗi: "POSTGRES_URL is missing"

**Nguyên nhân:** Chưa cấu hình POSTGRES_URL trong `.env`.

**Lưu ý:** Chỉ cần POSTGRES_URL nếu bạn sử dụng tính năng Folders, StarredFlashcard, hoặc Activity.

**Giải pháp:**
```bash
# Thêm vào file .env
echo "POSTGRES_URL=postgresql://postgres:postgres@localhost:5432/main" >> .env
```

**Nếu không dùng PostgreSQL:** Có thể bỏ qua lỗi này hoặc cấu hình giá trị placeholder.

### Lỗi: "JWT verification failed"

**Nguyên nhân:** Token không hợp lệ hoặc secret key không khớp.

**Giải pháp:**
- Xóa token cũ trong localStorage
- Đăng nhập lại
- Đảm bảo backend và frontend đang chạy cùng lúc

### Lỗi: "CORS error"

**Nguyên nhân:** Backend chưa cấu hình CORS đúng.

**Giải pháp:**
- Kiểm tra `SecurityConfig.java` đã cấu hình CORS
- Đảm bảo `MyCORSFilter.java` đang hoạt động
- Restart backend

### Lỗi: "Database schema not found"

**Nguyên nhân:** Chưa push schema vào PostgreSQL.

**Lưu ý:** Chỉ cần push schema nếu bạn sử dụng tính năng Folders, StarredFlashcard, hoặc Activity.

**Giải pháp:**
```bash
# Push schema
pnpm db:push

# Hoặc mở Drizzle Studio để kiểm tra
pnpm db:studio
```

**Nếu không dùng PostgreSQL:** Có thể bỏ qua bước này.

---

## 🎓 Hướng Dẫn Sử Dụng

### Tạo Tài Khoản

1. Truy cập `http://localhost:3000`
2. Click **Sign Up** hoặc **Login**
3. Đăng ký với email/password hoặc OAuth (Google/GitHub)

### Tạo Admin User

**Cách 1: Sử dụng SQL (Nếu đã import wisequiz.sql)**

File `wisequiz.sql` đã có sẵn user admin mặc định:
- **Username**: `tihamgai`
- **Email**: `VIP@gmail.com`
- **Password**: (đã được hash, cần reset)

**Cách 2: Thêm Role Admin cho User Hiện Có**

1. **Đăng nhập vào MySQL:**
```bash
mysql -u hbstudent -p wisequiz
```

2. **Tìm user ID:**
```sql
SELECT id, username, email FROM app_user WHERE username = 'your_username';
```

3. **Thêm ROLE_ADMIN:**
```sql
-- Lấy role_id của ROLE_ADMIN (thường là 2)
SELECT id FROM role WHERE rolename = 'ROLE_ADMIN';

-- Thêm role cho user (thay user_id và role_id)
INSERT INTO app_user_roles (app_user_id, roles_id) 
VALUES (your_user_id, 2);
```

4. **Kiểm tra:**
```sql
SELECT u.username, r.rolename 
FROM app_user u
JOIN app_user_roles ur ON u.id = ur.app_user_id
JOIN role r ON ur.roles_id = r.id
WHERE u.username = 'your_username';
```

**Cách 3: Tạo Admin User Mới**

1. Đăng ký user mới qua frontend
2. Thực hiện các bước trong Cách 2 để thêm ROLE_ADMIN

### Tạo Study Set

1. Vào **Study Sets** > **Create New**
2. Nhập title và description
3. Thêm flashcards (term & definition)
4. Lưu study set

### Tạo Quiz

1. Vào **Admin** > **Quiz Management** (cần quyền admin)
2. Click **Create Quiz**
3. Thêm câu hỏi và đáp án
4. Lưu quiz

### Chơi Quiz Multiplayer

1. Vào **Multiplayer**
2. Chọn quiz và mode (Synchronized/Individual)
3. Tạo room hoặc join room
4. Bắt đầu quiz

### Học với Study Sets

1. Vào study set bất kỳ
2. Chọn mode:
   - **Flashcards**: Lật thẻ để học
   - **Learn**: Trả lời câu hỏi trắc nghiệm
   - **Test**: Làm bài kiểm tra
   - **Match**: Ghép đôi term và definition

### Học Tiếng Nhật (NihonGo)

1. Trỏ vào **Tiếng Nhật** trên thanh điều hướng.
2. Từ Nhật Ngữ Hub, bạn có thể trải nghiệm các tính năng:
   - **Thẻ Bài & Chiết Tự**: Khám phá Kanji với bản đồ tách các bộ thủ.
   - **Luyện Viết Kanji**: Kéo thả và luyện chuột thao tác viết chữ.
   - **Khoá Học N5-N1**: Mua và theo dõi tiến độ các lộ trình chuẩn hoá.
   - **Flashcard SRS**: Duyệt thẻ tự động dựa trên thuật toán SM-2.

---

## 📝 License

MIT License - Xem file [LICENSE](LICENSE) để biết thêm chi tiết.

---

## 🤝 Đóng Góp

Mọi đóng góp đều được chào đón! Vui lòng:

1. Fork project
2. Tạo feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Mở Pull Request

---

## 📧 Liên Hệ

Nếu có câu hỏi hoặc vấn đề, vui lòng mở issue trên GitHub.

---

## 🙏 Cảm Ơn

Cảm ơn bạn đã sử dụng Wise Quiz! Chúc bạn học tập hiệu quả! 🎉
