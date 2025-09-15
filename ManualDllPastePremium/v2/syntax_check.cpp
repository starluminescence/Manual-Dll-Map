// Arquivo de verificação de sintaxe - Advanced DLL Injector
// Este arquivo inclui apenas os headers e definições principais
// para verificar se há erros de sintaxe sem compilar completamente

#include "AdvancedEvasion.h"
#include <iostream>

int main() {
    // Teste básico de sintaxe
    std::wcout << L"[*] Verificacao de sintaxe - OK!\n";
    
    // Testar classes principais
    StringObfuscator::EncryptString(L"test");
    AntiAnalysis::IsVirtualMachine();
    
    // Testar namespace
    auto ntdll = ObfuscatedStrings::NTDLL;
    
    std::wcout << L"[+] Todas as definicoes estao corretas!\n";
    return 0;
}