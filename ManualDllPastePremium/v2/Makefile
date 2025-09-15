# Advanced DLL Injector - Makefile
# Sysmon Evasion Edition

# Compiler settings
CXX = g++
CXXFLAGS = -std=c++17 -O2 -Wall -Wextra
LDFLAGS = -lntdll -ladvapi32 -lkernel32 -luser32

# Visual Studio settings (alternative)
VS_CXX = cl
VS_CXXFLAGS = /EHsc /O2 /std:c++17
VS_LDFLAGS = ntdll.lib advapi32.lib kernel32.lib user32.lib

# Target executable
TARGET = InjectDll.exe
SOURCES = InjectDll.cpp
HEADERS = AdvancedEvasion.h

# Default target
all: $(TARGET)

# Build with MinGW/GCC
$(TARGET): $(SOURCES) $(HEADERS)
	@echo "[*] Compilando com MinGW/GCC..."
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCES) $(LDFLAGS)
	@echo "[+] Compilação concluída: $(TARGET)"

# Build with Visual Studio
vs: $(SOURCES) $(HEADERS)
	@echo "[*] Compilando com Visual Studio..."
	$(VS_CXX) $(VS_CXXFLAGS) $(SOURCES) /link $(VS_LDFLAGS) /out:$(TARGET)
	@echo "[+] Compilação concluída: $(TARGET)"

# Debug build
debug: CXXFLAGS += -g -DDEBUG
debug: $(TARGET)
	@echo "[+] Build de debug concluído"

# Release build (optimized)
release: CXXFLAGS += -DNDEBUG -s
release: $(TARGET)
	@echo "[+] Build de release concluído"

# Clean build artifacts
clean:
	@echo "[*] Limpando arquivos de build..."
	-del /Q $(TARGET) *.obj *.pdb *.ilk 2>nul || true
	-rm -f $(TARGET) *.o *.obj *.pdb *.ilk 2>/dev/null || true
	@echo "[+] Limpeza concluída"

# Install dependencies (placeholder)
install-deps:
	@echo "[*] Verificando dependências..."
	@echo "[!] Certifique-se de ter o Windows SDK instalado"
	@echo "[!] Para MinGW: pacman -S mingw-w64-x86_64-gcc"
	@echo "[!] Para Visual Studio: instale o Build Tools"

# Test build
test: $(TARGET)
	@echo "[*] Executando testes básicos..."
	@echo "[!] Certifique-se de ter o notepad.exe em execução"
	@echo "[!] Execute: $(TARGET) notepad.exe C:\\path\\to\\test.dll"

# Help
help:
	@echo "Advanced DLL Injector - Makefile"
	@echo "Targets disponíveis:"
	@echo "  all      - Build padrão (MinGW/GCC)"
	@echo "  vs       - Build com Visual Studio"
	@echo "  debug    - Build de debug"
	@echo "  release  - Build otimizado"
	@echo "  clean    - Limpar arquivos de build"
	@echo "  test     - Executar testes"
	@echo "  help     - Mostrar esta ajuda"
	@echo ""
	@echo "Uso:"
	@echo "  make all"
	@echo "  make vs"
	@echo "  make clean"

# Phony targets
.PHONY: all vs debug release clean install-deps test help