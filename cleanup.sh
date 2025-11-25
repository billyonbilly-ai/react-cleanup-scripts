#!/bin/bash

echo "========================================"
echo "React Project Cleanup Script"
echo "========================================"
echo ""

# Check if we're in a React project
if [ ! -f "package.json" ]; then
    echo "Error: package.json not found. Are you in a React project directory?"
    exit 1
fi

# Create new folder structure
echo "Creating folder structure..."
mkdir -p src/assets
mkdir -p src/components
mkdir -p src/contexts
mkdir -p src/pages
mkdir -p src/services
mkdir -p src/styles
mkdir -p src/utils

# Delete default files
echo "Cleaning up default files..."
rm -f src/App.css
rm -f src/index.css
rm -f public/vite.svg
rm -f src/assets/react.svg

# Create _variables.scss
echo "Creating _variables.scss..."
cat > src/styles/_variables.scss << 'EOF'
// Add your SCSS variables here
// Example:
// $primary-color: #646cff;
// $font-stack: system-ui, -apple-system, sans-serif;
EOF

# Create globals.scss
echo "Creating globals.scss..."
cat > src/styles/globals.scss << 'EOF'
@use 'variables' as *;

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: system-ui, -apple-system, sans-serif;
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}
EOF

# Create index.scss
echo "Creating index.scss..."
echo "@use 'styles/globals';" > src/index.scss

# Create App.scss
echo "Creating App.scss..."
cat > src/App.scss << 'EOF'
.app {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}
EOF

# Create App.jsx
echo "Creating App.jsx..."
cat > src/App.jsx << 'EOF'
import './App.scss';

function App() {
  return (
    <div className="app">
      <h1>New React App</h1>
    </div>
  );
}

export default App;
EOF

# Update main.jsx
echo "Updating main.jsx..."
cat > src/main.jsx << 'EOF'
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import './index.scss';
import App from './App.jsx';

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>
);
EOF

# Create .prettierrc
echo "Creating .prettierrc..."
cat > .prettierrc << 'EOF'
{
  "singleQuote": true,
  "arrowParens": "avoid"
}
EOF

# Update vite.config.js
echo "Updating vite.config.js..."
cat > vite.config.js << 'EOF'
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  css: {
    preprocessorOptions: {
      scss: {
        additionalData: `@use "/src/styles/variables" as *;`,
      },
    },
  },
});
EOF

echo ""
echo "========================================"
echo "Cleanup complete!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Run: npm install -D sass"
echo "2. Run: npm run dev"
echo ""