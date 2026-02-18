@echo off
chcp 65001 > nul
cls
echo ========================================================
echo      [TJ Sandbox] 윈도우 부팅 및 네트워크 대기 중...
echo      (잠시만 기다려주세요. 자동으로 시작됩니다.)
echo ========================================================
timeout /t 4 > nul

:: 네트워크 안정화 대기
echo 네트워크 연결 대기 중...
:waitnet
ping -n 1 google.com >nul 2>&1
if errorlevel 1 (
    timeout /t 2 >nul
    goto waitnet
)
echo 네트워크 연결 확인 완료!
echo.

:: [1/3] Chocolatey 설치
echo [1/3] Chocolatey 패키지 관리자 설치 중...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"

:: 환경변수 즉시 반영
set "PATH=%ALLUSERSPROFILE%\chocolatey\bin;%PATH%"

:: 설치 확인
where choco >nul 2>&1
if errorlevel 1 (
    echo [오류] Chocolatey 설치 실패!
    pause
    exit /b 1
)
echo Chocolatey 설치 완료!
echo.

:: [2/3] 프로그램 일괄 설치 (확인 프롬프트 없이)
echo [2/3] 프로그램 일괄 설치 시작!
echo ---------------------------------------------------
::choco install -y googlechrome
choco install -y vscode
::choco install -y nodejs-lts
::choco install -y python3
choco install -y bandizip
choco install -y notepadplusplus
::choco install -y microsoft-windows-terminal
choco install -y git

:: [3/3] 환경변수 최종 반영
echo.
echo [3/3] 환경변수 갱신 중...
call refreshenv

echo.
echo ========================================================
echo [설치 완료] 모든 과정이 성공적으로 끝났습니다.
echo 창을 닫지 않고 대기합니다. (에러 확인용)
echo ========================================================
pause