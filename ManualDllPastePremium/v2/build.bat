@echo off
echo [*] Advanced DLL Injector - Build Script
echo [*] Sysmon Evasion Edition
echo.

:: Verificar se o Visual Studio está disponível
where cl >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [+] Visual Studio detectado
    set COMPILER=VS
) else (
    where g++ >nul 2>nul
    if %ERRORLEVEL% EQU 0 (
        echo [+] MinGW/GCC detectado
        set COMPILER=GCC
    ) else (
        echo [!] Nenhum compilador encontrado
        echo [!] Instale Visual Studio Build Tools ou MinGW
        pause
        exit /b 1
    )
)

echo.
echo [*] Compilando com %COMPILER%...
echo.

:: Criar diretório de saída
if not exist "bin" mkdir bin
if not exist "C:\temp" mkdir "C:\temp"

:: Compilar o injector
echo [*] Compilando InjectDll.exe...
if "%COMPILER%"=="VS" (
    cl /EHsc /O2 /std:c++17 InjectDll.cpp /link ntdll.lib advapi32.lib kernel32.lib user32.lib /out:bin\InjectDll.exe
) else (
    g++ -std=c++17 -O2 -Wall -o bin\InjectDll.exe InjectDll.cpp -lntdll -ladvapi32 -lkernel32 -luser32
)

if %ERRORLEVEL% NEQ 0 (
    echo [!] Erro na compilação do injector
    pause
    exit /b 1
)
echo [+] InjectDll.exe compilado com sucesso

:: Compilar a DLL de teste
echo [*] Compilando TestDLL.dll...
if "%COMPILER%"=="VS" (
    cl /LD /EHsc /O2 /std:c++17 TestDLL.cpp /def:TestDLL.def /link kernel32.lib user32.lib psapi.lib /out:bin\TestDLL.dll
) else (
    g++ -shared -std=c++17 -O2 -o bin\TestDLL.dll TestDLL.cpp TestDLL.def -lkernel32 -luser32 -lpsapi
)

if %ERRORLEVEL% NEQ 0 (
    echo [!] Erro na compilação da DLL de teste
    pause
    exit /b 1
)
echo [+] TestDLL.dll compilada com sucesso

:: Limpeza de arquivos temporários
echo [*] Limpando arquivos temporários...
del *.obj 2>nul
del *.exp 2>nul
del *.lib 2>nul
del *.pdb 2>nul
del *.ilk 2>nul
del *.o 2>nul

echo.
echo [+] Build concluído com sucesso!
echo.
echo [*] Arquivos gerados:
echo     - bin\InjectDll.exe (Injector principal)
echo     - bin\TestDLL.dll (DLL de teste)
echo.
echo [*] Uso:
echo     bin\InjectDll.exe
echo     bin\InjectDll.exe notepad.exe bin\TestDLL.dll
echo.
echo [*] Log da DLL será salvo em: C:\temp\injection_log.txt
echo.
echo [!] AVISO: Use apenas para fins educacionais e testes autorizados
echo.
pause