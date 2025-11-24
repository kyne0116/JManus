@echo off
chcp 65001 >nul 2>&1
cls
echo ========================================
echo JManus Spring Boot Starter
echo ========================================
echo.
echo Setting UTF-8 encoding...
echo Current code page: 65001 (UTF-8)
echo.
mvn spring-boot:run
pause
