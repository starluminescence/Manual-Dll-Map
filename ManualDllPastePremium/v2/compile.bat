@echo off
echo [*] Advanced DLL Injector - Compilacao Manual
echo [*] Sysmon Evasion Edition
echo.

:: Criar diretorio de saida
if not exist "bin" mkdir bin
if not exist "C:\temp" mkdir "C:\temp"

echo [*] Tentando compilar com Visual Studio (cl.exe)...
echo.

:: Tentar compilar o injector com Visual Studio
cl /EHsc /O2 /std:c++17 /I. InjectDll.cpp /link ntdll.lib advapi32.lib kernel32.lib user32.lib psapi.lib /out:bin\InjectDll.exe 2>nul

if %ERRORLEVEL% EQU 0 (
    echo [+] InjectDll.exe compilado com sucesso usando Visual Studio!
    
    :: Compilar a DLL de teste
    echo [*] Compilando TestDLL.dll...
    cl /LD /EHsc /O2 /std:c++17 TestDLL.cpp /def:TestDLL.def /link kernel32.lib user32.lib psapi.lib /out:bin\TestDLL.dll 2>nul
    
    if %ERRORLEVEL% EQU 0 (
        echo [+] TestDLL.dll compilado com sucesso!
    ) else (
        echo [!] Erro na compilacao da TestDLL.dll
    )
    
    echo.
    echo [+] Compilacao concluida! Arquivos em bin\
    echo [*] Para testar: bin\InjectDll.exe
    goto :end
)

echo [!] Visual Studio nao encontrado ou erro na compilacao
echo [*] Tentando compilar com MinGW (g++.exe)...
echo.

:: Tentar compilar com MinGW
g++ -std=c++17 -O2 -Wall -I. -o bin\InjectDll.exe InjectDll.cpp -lntdll -ladvapi32 -lkernel32 -luser32 -lpsapi 2>nul

if %ERRORLEVEL% EQU 0 (
    echo [+] InjectDll.exe compilado com sucesso usando MinGW!
    
    :: Compilar a DLL de teste
    echo [*] Compilando TestDLL.dll...
    g++ -shared -std=c++17 -O2 -o bin\TestDLL.dll TestDLL.cpp TestDLL.def -lkernel32 -luser32 -lpsapi 2>nul
    
    if %ERRORLEVEL% EQU 0 (
        echo [+] TestDLL.dll compilado com sucesso!
    ) else (
        echo [!] Erro na compilacao da TestDLL.dll
    )
    
    echo.
    echo [+] Compilacao concluida! Arquivos em bin\
    echo [*] Para testar: bin\InjectDll.exe
    goto :end
)

echo [!] MinGW nao encontrado ou erro na compilacao
echo.
echo [!] ERRO: Nenhum compilador funcional encontrado!
echo [*] Instale uma das opcoes:
echo [*] 1. Visual Studio Build Tools (recomendado)
echo [*] 2. MinGW-w64
echo [*] 3. Visual Studio Community
echo.
echo [*] Ou compile manualmente com:
echo [*] cl /EHsc /O2 /std:c++17 InjectDll.cpp /link ntdll.lib advapi32.lib kernel32.lib user32.lib psapi.lib
echo [*] ou
echo [*] g++ -std=c++17 -O2 -o InjectDll.exe InjectDll.cpp -lntdll -ladvapi32 -lkernel32 -luser32 -lpsapi

:end
echo.
pause