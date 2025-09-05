# Build Instructions for Windows

## Cross-compilation from Fedora Linux

This document explains how to build the MIDI CC Controller application for Windows while developing on Fedora Linux.

### Prerequisites

1. **Install MinGW-w64 cross-compiler:**
   ```bash
   sudo dnf install mingw64-gcc mingw64-gcc-c++ mingw64-winpthreads-static
   ```

2. **Install FLTK for Windows:**
   ```bash
   sudo dnf install mingw64-fltk mingw64-fltk-static
   ```

### Building for Windows

1. **Run the Windows build script (recommended):**
   ```bash
   ./build-windows-static.sh
   ```
   This creates a fully static executable with no external DLL dependencies.

2. **Alternative build (may require DLLs):**
   ```bash
   ./build-windows.sh
   ```

3. **The scripts will:**
   - Check for required dependencies
   - Cross-compile the application for Windows x64
   - Create `mccc-static.exe` (or `mccc.exe`) in the `./bin/` directory
   - Use static linking to minimize dependencies

### Dependencies Used

- **FLTK**: GUI library (statically linked from Fedora MinGW packages)
- **RtMidi**: MIDI library (source code included in project)
- **Windows APIs**: 
  - Windows Multimedia API (`winmm`) for MIDI
  - Standard Windows libraries (`gdi32`, `user32`, etc.)

### Deployment

After a successful build:

1. Copy `mccc-static.exe` (or `mccc.exe`) to your Windows machine
2. Copy the `config-files-examples/` folder to the same directory
3. Run the executable directly - no additional DLLs needed
4. The application will run as a Windows GUI application (no console window)

### Platform Support

- **Target**: Windows 7+ (64-bit)
- **Architecture**: x86_64
- **Dependencies**: Only system DLLs (always present in Windows)
- **Console Window**: Hidden (GUI application with `-mwindows` flag)

### Troubleshooting

**Build fails with "MinGW-w64 cross-compiler not found":**
- Install the required packages as shown in Prerequisites

**Linking errors with FLTK:**
- Ensure `mingw64-fltk` and `mingw64-fltk-static` are installed
- The script uses system MinGW libraries, not the bundled ones

**MIDI doesn't work on Windows:**
- The application uses Windows Multimedia API (`winmm`)
- Ensure MIDI devices are properly connected and drivers installed

### Build Script Details

The `build-windows.sh` script:
- Uses `x86_64-w64-mingw32-g++` cross-compiler
- Compiles with `-D__WINDOWS_MM__` for Windows MIDI support
- Links statically to avoid DLL dependencies
- Includes optimization flags (`-O2`)

### File Structure After Build

```
bin/
├── mccc.exe                    # Windows executable
├── mccc                        # Linux executable (from build.sh)
└── config-files-examples/      # Configuration examples
    ├── behringer-pro-vs-mini/
    ├── gs-music-apollo/
    ├── korg-volca-bass/
    └── waldorf-blofeld/
```
