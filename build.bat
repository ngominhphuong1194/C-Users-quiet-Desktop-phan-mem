@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Build QuanLyBom.exe ===
where py >nul 2>nul && (set PY=py -3) || (set PY=python)
%PY% -m venv .venv_build || goto :loi
call .venv_build\Scripts\activate.bat
python -m pip install --upgrade pip || goto :loi
pip install -r requirements.txt pyinstaller || goto :loi
set SEED=
if exist 01_BOM_2027.xlsx (set SEED=--add-data "01_BOM_2027.xlsx;.") else echo CANH BAO: khong co 01_BOM_2027.xlsx - lan chay dau se hoi chon file BOM.
pyinstaller --noconfirm --clean --onefile --windowed --name QuanLyBom --paths . %SEED% --exclude-module tkinter ui\main_window.py || goto :loi
echo.
echo === Tu kiem tra file EXE (du lieu thu nam o thu muc tam, khong dung vao du lieu that) ===
set QUANLYBOM_DATA=%TEMP%\qlb_selftest_%RANDOM%
set QT_QPA_PLATFORM=offscreen
start /wait "" dist\QuanLyBom.exe --selftest
set QT_QPA_PLATFORM=
if exist "%QUANLYBOM_DATA%\selftest.txt" (type "%QUANLYBOM_DATA%\selftest.txt") else (echo KHONG CO KET QUA SELFTEST & goto :loi)
echo.
find "OK" "%QUANLYBOM_DATA%\selftest.txt" >nul || goto :loi
echo.
echo THANH CONG. File EXE: %~dp0dist\QuanLyBom.exe
echo Du lieu that nam o: %LOCALAPPDATA%\QuanLyBom
pause & exit /b 0
:loi
echo.
echo BUILD HOAC TU KIEM TRA THAT BAI - xem thong bao phia tren.
pause & exit /b 1
