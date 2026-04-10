@echo off
echo ==============================================
echo       RENZY BOUTIQUE - START EVERYTHING
echo ==============================================
echo.

echo [1/3] Starting Django REST API (Backend Data)...
start "Renzy API (Port 8000)" cmd /c "cd back\storapi && python manage.py runserver 8000"

echo [2/3] Starting Django Admin Dashboard...
start "Renzy Admin (Port 8001)" cmd /c "cd back\storeproj && python manage.py runserver 8001"

echo [3/3] Starting React Frontend...
start "Renzy Storefront (Port 3000)" cmd /c "cd store-app && npm start"

echo.
echo All servers are starting in separate windows!
echo It may take a moment for the React server to open your browser.
echo.
echo URLs:
echo - Customer Storefront:  http://localhost:3000
echo - Admin Dashboard:      http://127.0.0.1:8001
echo - REST API Base:        http://127.0.0.1:8000/api
echo.
pause
