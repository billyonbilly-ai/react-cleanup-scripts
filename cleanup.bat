@echo off
echo ========================================
echo React Project Cleanup Script
echo ========================================
echo.

REM Check if we're in a React project
if not exist "package.json" (
    echo Error: package.json not found. Are you in a React project directory?
    pause
    exit /b 1
)

REM Create new folder structure
echo Creating folder structure...
mkdir src\assets 2>nul
mkdir src\components 2>nul
mkdir src\contexts 2>nul
mkdir src\pages 2>nul
mkdir src\services 2>nul
mkdir src\styles 2>nul
mkdir src\utils 2>nul

REM Delete default files
echo Cleaning up default files...
del src\App.css 2>nul
del src\index.css 2>nul
del public\vite.svg 2>nul
del src\assets\react.svg 2>nul

REM Create _variables.scss
echo Creating _variables.scss...
(
echo // Add your SCSS variables here
echo // Example:
echo // $primary-color: #646cff;
echo // $font-stack: system-ui, -apple-system, sans-serif;
) > src\styles\_variables.scss

REM Create globals.scss
echo Creating globals.scss...
(
echo @use 'variables' as *;
echo.
echo * {
echo   margin: 0;
echo   padding: 0;
echo   box-sizing: border-box;
echo }
echo.
echo body {
echo   font-family: system-ui, -apple-system, sans-serif;
echo   line-height: 1.5;
echo   -webkit-font-smoothing: antialiased;
echo   -moz-osx-font-smoothing: grayscale;
echo }
) > src\styles\globals.scss

REM Create index.scss
echo Creating index.scss...
echo @use 'styles/globals'; > src\index.scss

REM Create App.scss
echo Creating App.scss...
(
echo .app {
echo   display: flex;
echo   flex-direction: column;
echo   min-height: 100vh;
echo }
) > src\App.scss

REM Create App.jsx
echo Creating App.jsx...
(
echo import './App.scss';
echo.
echo function App^(^) {
echo   return ^(
echo     ^<div className="app"^>
echo       ^<h1^>New React App^</h1^>
echo     ^</div^>
echo   ^);
echo }
echo.
echo export default App;
) > src\App.jsx

REM Update main.jsx to import index.scss
echo Updating main.jsx...
(
echo import { StrictMode } from 'react';
echo import { createRoot } from 'react-dom/client';
echo import './index.scss';
echo import App from './App.jsx';
echo.
echo createRoot^(document.getElementById^('root'^)^).render^(
echo   ^<StrictMode^>
echo     ^<App /^>
echo   ^</StrictMode^>
echo ^);
) > src\main.jsx

REM Create .prettierrc
echo Creating .prettierrc...
(
echo {
echo   "singleQuote": true,
echo   "arrowParens": "avoid"
echo }
) > .prettierrc

REM Update vite.config.js
echo Updating vite.config.js...
(
echo import { defineConfig } from 'vite';
echo import react from '@vitejs/plugin-react';
echo.
echo export default defineConfig^({
echo   plugins: [react^(^)],
echo   css: {
echo     preprocessorOptions: {
echo       scss: {
echo         additionalData: `@use "/src/styles/variables" as *;`,
echo       },
echo     },
echo   },
echo }^);
) > vite.config.js

echo.
echo ========================================
echo Cleanup complete!
echo ========================================
echo.
echo Next steps:
echo 1. Run: npm install -D sass
echo 2. Run: npm run dev
echo.
pause