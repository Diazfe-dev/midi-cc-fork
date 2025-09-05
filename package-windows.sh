#!/bin/bash

echo "========================================"
echo "  MIDI CC Controller - Package Creator"
echo "========================================"
echo ""

# Verificar que el ejecutable de Windows existe
if [ ! -f "./bin/mccc.exe" ]; then
    echo "❌ Windows executable not found!"
    echo "Please run './build-windows.sh' first to create mccc.exe"
    exit 1
fi

# Crear directorio de distribución
DIST_DIR="./dist/mccc-windows"
rm -rf ./dist
mkdir -p "$DIST_DIR"

echo "📦 Creating Windows distribution package..."

# Copiar ejecutable
cp ./bin/mccc.exe "$DIST_DIR/"

# Copiar archivos de configuración de ejemplo
cp -r ./bin/config-files-examples "$DIST_DIR/"

# Copiar documentación
cp ./README.md "$DIST_DIR/"
cp ./LICENSE "$DIST_DIR/" 2>/dev/null || echo "Note: LICENSE file not found"

# Crear archivo de instrucciones para Windows
cat > "$DIST_DIR/GETTING-STARTED-WINDOWS.txt" << 'EOF'
MIDI CC Controller - Windows Version
====================================

Thank you for downloading MIDI CC Controller!

QUICK START:
1. Connect your MIDI device to your computer
2. Double-click mccc.exe to run the application
3. Load a layout from the config-files-examples folder

CONFIGURATION FILES:
- The config-files-examples folder contains pre-configured layouts
  for various MIDI devices
- You can create your own layouts following the CSV format examples

SYSTEM REQUIREMENTS:
- Windows 7 or later (64-bit)
- MIDI device or virtual MIDI driver
- No additional software installation required

TROUBLESHOOTING:
- If MIDI devices don't appear: Check device drivers and connections
- If the app doesn't start: Try running as administrator
- For support: Check the README.md file

CREATING CUSTOM LAYOUTS:
1. Look at examples in config-files-examples/
2. Create a CSV file with your MIDI CC mappings
3. Load it using "Load Layout" in the application

Enjoy making music!
EOF

# Crear archivo ZIP para distribución
echo "🗜️  Creating ZIP archive..."
cd ./dist
zip -r "mccc-windows-$(date +%Y%m%d).zip" mccc-windows/
cd ..

echo ""
echo "✅ Package created successfully!"
echo ""
echo "📁 Distribution folder: $DIST_DIR"
echo "📦 ZIP archive: ./dist/mccc-windows-$(date +%Y%m%d).zip"
echo ""
echo "Contents:"
ls -la "$DIST_DIR"
echo ""
echo "🚀 Ready for distribution to Windows users!"
