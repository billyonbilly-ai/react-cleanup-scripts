# React Cleanup Scripts

Clean up a fresh React + Vite project into a production-ready structure.

## Windows

1. Create `cleanup.bat` in your project root
2. Copy code from `cleanup.bat` and paste into the file
3. Run: `cleanup.bat`
4. Install SCSS: `npm install -D sass`
5. Delete `cleanup.bat`
6. Start coding: `npm run dev`

## Mac/Linux

1. Create `cleanup.sh` in your project root
2. Copy code from `cleanup.sh` and paste into the file
3. Make executable: `chmod +x cleanup.sh`
4. Run: `./cleanup.sh`
5. Install SCSS: `npm install -D sass`
6. Delete `cleanup.sh`
7. Start coding: `npm run dev`

## What It Does

**Creates:**

- Folders: `assets/`, `components/`, `contexts/`, `pages/`, `services/`, `styles/`, `utils/`
- Clean `App.jsx`, `App.scss`, `index.scss`, SCSS partials
- `.prettierrc` config
- Updated `vite.config.js` with SCSS auto-import

**Removes:**

- Default CSS files and demo SVGs
