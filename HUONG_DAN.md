# Quản lý bơm – hướng dẫn

## 1. Nơi lưu dữ liệu (quan trọng)
Cơ sở dữ liệu **không** nằm cạnh file EXE nữa mà ở thư mục dữ liệu riêng của người dùng Windows:

    %LOCALAPPDATA%\QuanLyBom\          (ví dụ C:\Users\<tên bạn>\AppData\Local\QuanLyBom)
      quanlybom.db      dữ liệu chính (SQLite)
      saoluu\           bản sao lưu tự động mỗi ngày (giữ 30 bản gần nhất) + bản tự lưu trước mỗi lần Khôi phục
      nhatky.log        nhật ký lỗi (gửi file này khi cần báo lỗi)

Mở nhanh: nhấn Win+R, gõ `%LOCALAPPDATA%\QuanLyBom`, Enter.
Thư mục này luôn ghi được và **không bị ảnh hưởng khi bạn thay file EXE bằng bản mới** – chỉ cần chép đè QuanLyBom.exe.
Có thể đổi vị trí bằng biến môi trường `QUANLYBOM_DATA`.

**Dữ liệu từ bản cũ:** lần đầu chạy, nếu có `quanlybom.db` nằm cạnh file chạy cũ, phần mềm tự chép sang thư mục mới (không xóa bản gốc).
Nếu bản cũ ở thư mục khác: chạy phần mềm, vào menu *Dữ liệu > Khôi phục* và chọn file `quanlybom.db` cũ.

## 2. Tạo file EXE
Trên máy Windows có Python 3.10–3.12: bấm đúp `build.bat`. Script tạo môi trường riêng, build `dist\QuanLyBom.exe` (một file, đã gồm Python, PySide6, openpyxl, SQLite và file `01_BOM_2027.xlsx` dùng cho lần chạy đầu), rồi **tự kiểm tra EXE** (mở, ghi, đóng, mở lại) và in OK/LỖI.
Không có Python? Đẩy thư mục này lên một **kho GitHub riêng tư** và chạy workflow *Build EXE* (Actions): máy Windows của GitHub build, test và cho tải `QuanLyBom.exe`.

## 3. Chạy thử từ mã nguồn
`chay_thu.bat` (cài thư viện rồi chạy). Test không cần giao diện:
- `python tests/test_db.py 01_BOM_2027.xlsx` – tầng SQLite, sao lưu/khôi phục
- `python tests/ui_logic_test.py 01_BOM_2027.xlsx` – luồng Thêm/Sửa/Xóa/Phiếu/Checklist/Xuất (dùng PySide6 giả lập)
- `python tests/compare.py` – đối chiếu công thức với Excel (cần LibreOffice)
