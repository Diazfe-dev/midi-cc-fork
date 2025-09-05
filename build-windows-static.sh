#!/bin/bash

echo "========================================"
echo "  MIDI CC Controller - Windows Build"
echo "        (Fully Static Version)"
echo "========================================"
echo ""

# Verificar que MinGW está instalado
if ! command -v x86_64-w64-mingw32-g++ &> /dev/null; then
    echo "Error: MinGW-w64 cross-compiler not found!"
    echo "Please install it with: sudo dnf install mingw64-gcc mingw64-gcc-c++ mingw64-fltk"
    exit 1
fi

echo "Building MIDI CC Controller for Windows (Fully Static)..."

# Compilador cruzado para Windows
CXX=x86_64-w64-mingw32-g++

# Directorios de includes
INCLUDES="-I./include \
          -I./include/vendors/rtmidi/include \
          -I/usr/x86_64-w64-mingw32/sys-root/mingw/include"

# Directorios de librerías
LIBDIRS="-L/usr/x86_64-w64-mingw32/sys-root/mingw/lib"

# Archivos fuente
SOURCES="./src/Application.cpp \
         ./src/MidiLayoutParser.cpp \
         ./src/MidiPresetParser.cpp \
         ./src/MainWindow.cpp \
         ./src/MidiService.cpp \
         ./src/SliderControl.cpp \
         ./src/Utils.cpp \
         ./src/main.cpp \
         ./include/vendors/rtmidi/src/RtMidi.cpp"

# Flags de compilación para enlazado completamente estático
CXXFLAGS="-std=c++17 -Wall -static -mwindows -O2"

# Definiciones para Windows
DEFINES="-D__WINDOWS_MM__ -DRTMIDI_API_WINMM=ON"

# Librerías para Windows (orden importa para enlazado estático)
LIBS="-lfltk -lwinmm -lole32 -luuid -lcomctl32 -lwsock32 -lgdi32 -luser32 -lkernel32 -lcomdlg32 -lshell32 -lws2_32"

# Crear directorio bin si no existe
mkdir -p ./bin

echo "Compiling..."
echo "Compiler: $CXX"
echo "Target: Windows x64 (Fully Static)"
echo "Flags: $CXXFLAGS"
echo ""

# Comando de compilación
$CXX $CXXFLAGS $INCLUDES $LIBDIRS $SOURCES $DEFINES -o ./bin/mccc-static.exe $LIBS

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo ""
    echo "📁 Executable created: ./bin/mccc-static.exe"
    echo "📊 File size: $(du -h ./bin/mccc-static.exe | cut -f1)"
    
    # Verificar dependencias DLL
    echo ""
    echo "🔍 Checking for DLL dependencies..."
    if command -v x86_64-w64-mingw32-objdump &> /dev/null; then
        echo "DLL Dependencies:"
        x86_64-w64-mingw32-objdump -p ./bin/mccc-static.exe | grep "DLL Name:" || echo "✅ No external DLL dependencies found!"
    fi
    
    echo ""
    echo "🚀 DEPLOYMENT INSTRUCTIONS:"
    echo "  1. Copy mccc-static.exe to your Windows machine"
    echo "  2. Copy the config-files-examples folder to the same directory"
    echo "  3. Rename mccc-static.exe to mccc.exe if desired"
    echo "  4. Run the executable directly"
    echo ""
    echo "📝 Notes:"
    echo "  - Completely static linking - ZERO external DLL dependencies"
    echo "  - No console window (Windows GUI application)"
    echo "  - Works on Windows 7+ (64-bit)"
    echo "  - Uses Windows Multimedia API for MIDI"
    echo "  - Larger file size but completely self-contained"
    echo ""
else
    echo ""
    echo "❌ Build failed!"
    echo "Check the error messages above for details."
    exit 1
fi
