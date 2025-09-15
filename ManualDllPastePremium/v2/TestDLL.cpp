// TestDLL.cpp - DLL de exemplo para testes de injeção
// Esta DLL demonstra funcionalidades básicas após a injeção

#include <windows.h>
#include <iostream>
#include <fstream>
#include <string>
#include <ctime>
#include <Psapi.h>

// Função de log para registrar atividades
void LogActivity(const std::string& message) {
    std::ofstream logFile("C:\\temp\\injection_log.txt", std::ios::app);
    if (logFile.is_open()) {
        time_t now = time(0);
        char timeStr[26]; // Tamanho padrão para ctime_s
        ctime_s(timeStr, sizeof(timeStr), &now);
        std::string timeString(timeStr);
        timeString.pop_back(); // Remove '\n'

        
        logFile << "[" << timeString << "] " << message << std::endl;
        logFile.close();
    }
}

// Função principal da DLL - executada quando injetada
void MainPayload() {
    // Log da injeção bem-sucedida
    LogActivity("DLL injetada com sucesso!");
    
    // Obter informações do processo atual
    DWORD processId = GetCurrentProcessId();
    char processName[MAX_PATH];
    GetModuleFileNameA(nullptr, processName, MAX_PATH);
    
    std::string logMessage = "Executando no processo: " + std::string(processName) + " (PID: " + std::to_string(processId) + ")";
    LogActivity(logMessage);
    
    // Demonstrar algumas funcionalidades
    LogActivity("Iniciando funcionalidades de demonstração...");
    
    // 1. Enumerar módulos carregados
    HMODULE hModules[1024];
    DWORD cbNeeded;
    if (EnumProcessModules(GetCurrentProcess(), hModules, sizeof(hModules), &cbNeeded)) {
        int moduleCount = cbNeeded / sizeof(HMODULE);
        LogActivity("Módulos carregados: " + std::to_string(moduleCount));
        
        for (int i = 0; i < min(5, moduleCount); i++) {
            char moduleName[MAX_PATH];
            if (GetModuleFileNameExA(GetCurrentProcess(), hModules[i], moduleName, sizeof(moduleName))) {
                LogActivity("  - " + std::string(moduleName));
            }
        }
    }
    
    // 2. Informações de memória
    MEMORYSTATUSEX memStatus;
    memStatus.dwLength = sizeof(memStatus);
    if (GlobalMemoryStatusEx(&memStatus)) {
        LogActivity("Memória total: " + std::to_string(memStatus.ullTotalPhys / (1024 * 1024)) + " MB");
        LogActivity("Memória disponível: " + std::to_string(memStatus.ullAvailPhys / (1024 * 1024)) + " MB");
    }
    
    // 3. Informações do sistema
    SYSTEM_INFO sysInfo;
    GetSystemInfo(&sysInfo);
    LogActivity("Processadores: " + std::to_string(sysInfo.dwNumberOfProcessors));
    LogActivity("Arquitetura: " + std::to_string(sysInfo.wProcessorArchitecture));
    
    LogActivity("Demonstração concluída. DLL permanece ativa.");
}

// Thread separada para executar o payload
DWORD WINAPI PayloadThread(LPVOID lpParam) {
    // Aguardar um pouco para garantir que a injeção foi concluída
    Sleep(1000);
    
    try {
        MainPayload();
    }
    catch (...) {
        LogActivity("Erro durante execução do payload");
    }
    
    return 0;
}

// Função de hook para SetWindowsHookEx (se necessário)
LRESULT CALLBACK HookProc(int nCode, WPARAM wParam, LPARAM lParam) {
    if (nCode >= 0) {
        // Log da ativação do hook
        static bool hookActivated = false;
        if (!hookActivated) {
            LogActivity("Hook ativado via SetWindowsHookEx");
            hookActivated = true;
            
            // Executar payload em thread separada
            CreateThread(nullptr, 0, PayloadThread, nullptr, 0, nullptr);
        }
    }
    
    return CallNextHookEx(nullptr, nCode, wParam, lParam);
}

// Ponto de entrada da DLL
BOOL APIENTRY DllMain(HMODULE hModule, DWORD ul_reason_for_call, LPVOID lpReserved) {
    switch (ul_reason_for_call) {
    case DLL_PROCESS_ATTACH:
        {
            LogActivity("DLL_PROCESS_ATTACH - DLL anexada ao processo");
            
            // Desabilitar notificações de thread para melhor performance
            DisableThreadLibraryCalls(hModule);
            
            // Executar payload em thread separada para não bloquear o carregamento
            CreateThread(nullptr, 0, PayloadThread, nullptr, 0, nullptr);
        }
        break;
        
    case DLL_THREAD_ATTACH:
        LogActivity("DLL_THREAD_ATTACH - Nova thread criada");
        break;
        
    case DLL_THREAD_DETACH:
        LogActivity("DLL_THREAD_DETACH - Thread finalizada");
        break;
        
    case DLL_PROCESS_DETACH:
        LogActivity("DLL_PROCESS_DETACH - DLL sendo descarregada");
        break;
    }
    
    return TRUE;
}

// Funções exportadas (opcionais)
extern "C" {
    // Função de teste exportada
    __declspec(dllexport) void TestFunction() {
        LogActivity("TestFunction chamada");
        MessageBoxA(nullptr, "DLL injetada com sucesso!", "Test DLL", MB_OK | MB_ICONINFORMATION);
    }
    
    // Função para obter informações
    __declspec(dllexport) DWORD GetInjectedProcessId() {
        return GetCurrentProcessId();
    }
    
    // Função de limpeza
    __declspec(dllexport) void Cleanup() {
        LogActivity("Função de limpeza chamada");
    }
}