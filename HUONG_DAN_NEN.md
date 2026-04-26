# 📦 Hướng Dẫn Nén Đồ Án WiseQuiz Để Nộp

## 🎯 Tổng Quan

Hướng dẫn này giúp bạn đóng gói đồ án WiseQuiz để nộp, loại bỏ các file không cần thiết như `node_modules`, `.git`, build artifacts, và logs.

---

## 📋 Danh Sách File/Thư Mục Cần Loại Bỏ

Các file/thư mục sau sẽ **KHÔNG** được đưa vào file nộp:

### 🔴 Dependencies & Build Artifacts
- `node_modules/` - Node.js dependencies (rất lớn, ~500MB+)
- `.next/` - Next.js build output
- `dist/`, `build/` - Build outputs
- `target/` - Maven build output (Java backend)
- `.turbo/` - Turbo cache

### 🔴 Version Control & CI/CD
- `.git/` - Git repository (rất lớn)
- `.github/` - GitHub workflows
- `.gitignore` - Git ignore rules

### 🔴 IDE & Editor Config
- `.vscode/` - VS Code settings
- `.idea/` - IntelliJ IDEA settings
- `*.DS_Store` - macOS system files

### 🔴 Logs & Temporary Files
- `*.log` - Log files
- `hs_err_*.log` - JVM crash logs
- `.env.local` - Local environment variables (chứa secrets)

### 🔴 Cache & Temp
- `.cache/`
- `tmp/`, `temp/`

---

## ✅ Phương Pháp 1: Sử Dụng Script Tự Động (Khuyên Dùng)

### Bước 1: Chạy Script Đóng Gói

```bash
# Từ thư mục gốc của project
chmod +x create-submission.sh
./create-submission.sh
```

Script sẽ:
1. ✅ Tự động loại bỏ các file không cần thiết
2. ✅ Tạo file `wisequiz-submission.zip` 
3. ✅ Hiển thị kích thước file nén
4. ✅ Liệt kê nội dung file zip

### Bước 2: Kiểm Tra File Zip

```bash
# Xem kích thước file
ls -lh wisequiz-submission.zip

# Xem nội dung file zip
unzip -l wisequiz-submission.zip | head -20
```

---

## ✅ Phương Pháp 2: Đóng Gói Thủ Công

### Bước 1: Dọn Dẹp Dependencies

```bash
# Xóa node_modules ở tất cả các package
rm -rf node_modules
rm -rf apps/*/node_modules
rm -rf packages/*/node_modules

# Xóa Maven build output
rm -rf wisequiz/target

# Xóa Next.js build
rm -rf apps/nextjs/.next
rm -rf .next
```

### Bước 2: Tạo File Zip

**Trên macOS/Linux:**
```bash
cd ..
zip -r wisequiz-submission.zip doanwisequiz \
  -x "*/node_modules/*" \
  -x "*/.git/*" \
  -x "*/.next/*" \
  -x "*/target/*" \
  -x "*/.turbo/*" \
  -x "*.log" \
  -x "*.DS_Store" \
  -x "*/.env.local" \
  -x "*/.vscode/*" \
  -x "*/.idea/*"
```

**Trên Windows (PowerShell):**
```powershell
Compress-Archive -Path doanwisequiz -DestinationPath wisequiz-submission.zip -Force
```

---

## 📊 Ước Tính Kích Thước

| Trước khi nén | Sau khi loại bỏ | File ZIP |
|---------------|-----------------|----------|
| ~2-3 GB       | ~50-100 MB      | ~20-40 MB |

---

## 🎓 Nội Dung Đồ Án Sau Khi Nén

File zip sẽ chứa:

```
wisequiz-submission.zip
├── README.md                 # Tài liệu tổng quan
├── SETUP.md                  # Hướng dẫn cài đặt
├── YEU_CAU.md               # Yêu cầu đồ án
├── package.json             # Project config
├── pnpm-workspace.yaml      # Workspace config
│
├── apps/
│   └── nextjs/              # Frontend Next.js
│       ├── src/
│       ├── public/
│       └── package.json
│
├── wisequiz/                # Backend Java Spring Boot
│   ├── src/
│   ├── pom.xml
│   └── ...
│
├── packages/                # Shared packages
│   ├── ui/
│   └── config/
│
└── tooling/                 # Development tools
    └── typescript/
```

---

## ✅ Checklist Trước Khi Nộp

- [ ] Đã xóa tất cả `node_modules`
- [ ] Đã xóa `.git` folder
- [ ] Đã xóa các file `.log`
- [ ] Đã xóa `.env.local` (chứa sensitive data)
- [ ] README.md có đầy đủ thông tin
- [ ] SETUP.md có hướng dẫn cài đặt rõ ràng
- [ ] File zip có kích thước hợp lý (< 50MB)
- [ ] Đã test unzip và kiểm tra nội dung

---

## 🚨 Lưu Ý Quan Trọng

### ⚠️ KHÔNG NÊN Nén Trực Tiếp
- **KHÔNG** nén trực tiếp từ Finder/Explorer (có thể bao gồm hidden files)
- **NÊN** dùng terminal/command line để kiểm soát chính xác

### ⚠️ File Nhạy Cảm
- **TUYỆT ĐỐI KHÔNG** bao gồm `.env.local` (chứa API keys, database passwords)
- Kiểm tra lại file `.env.example` đã được include chưa

### ⚠️ Giảng Viên Cần Có Thể Chạy Được
- Đảm bảo `SETUP.md` có hướng dẫn đầy đủ
- Kèm file `.env.example` với giá trị mẫu
- Ghi rõ các bước cài đặt database

---

## 📝 Thông Tin Bổ Sung Cho Giảng Viên

Tạo file `NỘP_BÀI.md` trong zip với nội dung:

```markdown
# Thông Tin Nộp Bài

## Sinh Viên
- **Họ tên**: [Tên của bạn]
- **MSSV**: [Mã số sinh viên]
- **Lớp**: [Lớp]
- **Email**: [Email]

## Đồ Án
- **Tên đề tài**: WiseQuiz - Multiplayer Quiz Platform
- **Công nghệ**: Next.js (Frontend), Spring Boot (Backend), PostgreSQL

## Hướng Dẫn Chạy Nhanh

### Prerequisites
- Node.js 18+
- Java 17+
- PostgreSQL 14+
- Maven 3.8+

### Quick Start
\`\`\`bash
# 1. Cài đặt dependencies
pnpm install

# 2. Setup database (xem SETUP.md)

# 3. Chạy backend
cd wisequiz
mvn spring-boot:run

# 4. Chạy frontend
cd apps/nextjs
pnpm dev
\`\`\`

## Tài Liệu
- Chi tiết cài đặt: `SETUP.md`
- Tài liệu tổng quan: `README.md`
- Yêu cầu đồ án: `YEU_CAU.md`
```

---

## 🆘 Khắc Phục Sự Cố

### File ZIP quá lớn (> 100MB)
```bash
# Kiểm tra thư mục lớn nhất
du -sh * | sort -hr | head -10

# Có thể còn node_modules nào đó
find . -name "node_modules" -type d
```

### Thiếu file quan trọng
```bash
# Xem nội dung zip
unzip -l wisequiz-submission.zip

# Extract để kiểm tra
unzip wisequiz-submission.zip -d test-extract
```

---

## 📞 Hỗ Trợ

Nếu gặp vấn đề, kiểm tra:
1. Script có quyền execute không? → `chmod +x create-submission.sh`
2. Đã cài đặt `zip` chưa? → `which zip`
3. Disk space đủ không? → `df -h`

---

**✨ Chúc bạn nộp bài thành công!**
