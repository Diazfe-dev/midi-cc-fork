# Instrucciones de Compilación para Windows

## Compilación cruzada desde Fedora Linux

Este documento explica cómo compilar la aplicación MIDI CC Controller para Windows mientras desarrollas en Fedora Linux.

### Requisitos Previos

1. **Instalar el compilador cruzado MinGW-w64:**
   ```bash
   sudo dnf install mingw64-gcc mingw64-gcc-c++ mingw64-winpthreads-static
   ```

2. **Instalar FLTK para Windows:**
   ```bash
   sudo dnf install mingw64-fltk mingw64-fltk-static
   ```

### Compilación para Windows

1. **Ejecutar el script de compilación para Windows (recomendado):**
   ```bash
   ./build-windows-static.sh
   ```
   Esto crea un ejecutable completamente estático sin dependencias de DLL externas.

2. **Compilación alternativa (puede requerir DLLs):**
   ```bash
   ./build-windows.sh
   ```

3. **Los scripts harán:**
   - Verificar las dependencias requeridas
   - Compilar de forma cruzada la aplicación para Windows x64
   - Crear `mccc-static.exe` (o `mccc.exe`) en el directorio `./bin/`
   - Usar enlazado estático para minimizar dependencias

### Dependencias Utilizadas

- **FLTK**: Biblioteca GUI (enlazada estáticamente desde paquetes MinGW de Fedora)
- **RtMidi**: Biblioteca MIDI (código fuente incluido en el proyecto)
- **APIs de Windows**: 
  - API Multimedia de Windows (`winmm`) para MIDI
  - Bibliotecas estándar de Windows (`gdi32`, `user32`, etc.)

### Despliegue

Después de una compilación exitosa:

1. Copia `mccc-static.exe` (o `mccc.exe`) a tu máquina Windows
2. Copia la carpeta `config-files-examples/` al mismo directorio
3. Ejecuta el ejecutable directamente - no se necesitan DLLs adicionales
4. La aplicación se ejecutará como una aplicación GUI de Windows (sin ventana de consola)

### Soporte de Plataforma

- **Objetivo**: Windows 7+ (64-bit)
- **Arquitectura**: x86_64
- **Dependencias**: Solo DLLs del sistema (siempre presentes en Windows)
- **Ventana de Consola**: Oculta (aplicación GUI con flag `-mwindows`)

### Solución de Problemas

**La compilación falla con "MinGW-w64 cross-compiler not found":**
- Instala los paquetes requeridos como se muestra en Requisitos Previos

**Errores de enlazado con FLTK:**
- Asegúrate de que `mingw64-fltk` y `mingw64-fltk-static` estén instalados
- El script usa las bibliotecas MinGW del sistema, no las incluidas

**MIDI no funciona en Windows:**
- La aplicación usa la API Multimedia de Windows (`winmm`)
- Asegúrate de que los dispositivos MIDI estén conectados correctamente y los drivers instalados

**Errores de DLLs faltantes en Windows:**
- Usa `./build-windows-static.sh` en lugar de `./build-windows.sh`
- El build estático incluye todas las dependencias necesarias

### Detalles de los Scripts de Compilación

#### `build-windows-static.sh` (RECOMENDADO):
- Usa el compilador cruzado `x86_64-w64-mingw32-g++`
- Compila con `-D__WINDOWS_MM__` para soporte MIDI de Windows
- Enlaza completamente estático con flag `-static`
- Usa `-mwindows` para ocultar la ventana de consola
- Incluye flags de optimización (`-O2`)
- **Resultado**: Ejecutable autónomo sin dependencias externas

#### `build-windows.sh` (PROBLEMÁTICO):
- Mismo compilador pero enlazado dinámico
- Requiere DLLs externas: `libfltk.dll`, `libwinpthread-1.dll`, `libstdc++-6.dll`
- **Problema**: Estas DLLs no están disponibles en sistemas Windows estándar

### Estructura de Archivos Después de la Compilación

```
bin/
├── mccc-static.exe             # Ejecutable de Windows (estático) ✅
├── mccc.exe                    # Ejecutable de Windows (dinámico) ❌
├── mccc                        # Ejecutable de Linux (desde build.sh)
└── config-files-examples/      # Ejemplos de configuración
    ├── behringer-pro-vs-mini/
    ├── gs-music-apollo/
    ├── korg-volca-bass/
    └── waldorf-blofeld/
```

### Empaquetado para Distribución

Para crear un paquete listo para distribuir:

```bash
./package-windows.sh
```

Este script:
- Verifica que el ejecutable de Windows existe
- Crea un directorio `./dist/mccc-windows/`
- Copia el ejecutable, configuraciones y documentación
- Genera un archivo ZIP con fecha para distribución
- Incluye instrucciones para usuarios finales

### Comparación de Métodos de Compilación

| Script | Tamaño | DLLs Externas | Funciona en Windows | Ventana Terminal |
|--------|--------|---------------|---------------------|------------------|
| `build-windows.sh` | ~1.6MB | ❌ Requiere 3 DLLs | ❌ No | ❌ Aparece |
| `build-windows-static.sh` | ~14MB | ✅ Solo DLLs sistema | ✅ Sí | ✅ Oculta |

### Recomendaciones

1. **Para desarrollo**: Usa ambos builds para comparar
2. **Para distribución**: Usa **SIEMPRE** `build-windows-static.sh`
3. **Para usuarios finales**: Usa `package-windows.sh` para crear paquetes completos

### ¿Por qué el build normal no funciona en Windows?

El `build-windows.sh` genera un ejecutable que depende de:
- `libfltk.dll` - No está en Windows por defecto
- `libwinpthread-1.dll` - Biblioteca de threading de MinGW
- `libstdc++-6.dll` - Runtime de C++ de GCC

Estas DLLs son específicas del entorno MinGW y no están disponibles en sistemas Windows estándar, por eso el ejecutable falla al iniciarse.

El `build-windows-static.sh` incluye todo el código necesario dentro del ejecutable, haciéndolo completamente autónomo.
