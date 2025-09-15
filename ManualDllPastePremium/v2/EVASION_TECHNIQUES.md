# Advanced DLL Injector - Técnicas de Evasão do Sysmon

## Visão Geral

Este projeto implementa múltiplas técnicas avançadas de injeção de DLL projetadas para evitar a detecção pelo Sysmon e outras soluções de monitoramento de segurança.

## Técnicas de Evasão Implementadas

### 1. Evasão do Event ID 8 (CreateRemoteThread)

**Problema:** O Sysmon monitora `CreateRemoteThread` e `NtCreateThreadEx` para detectar injeções de código.

**Soluções Implementadas:**
- **NtCreateThreadEx:** Uso da API não documentada em vez de `CreateRemoteThread`
- **SetWindowsHookEx:** Injeção via hooks de janela (menos suspeita)
- **Manual DLL Mapping:** Carregamento manual sem usar `LoadLibrary`
- **Process Hollowing:** Substituição completa do processo

### 2. Evasão do Event ID 7 (Image Load)

**Problema:** O Sysmon detecta DLLs sendo carregadas via `LdrLoadDll` e `LoadLibraryExW`.

**Solução:** Manual DLL Mapping
- Carregamento manual da DLL sem usar APIs do sistema
- Resolução manual de imports e relocations
- Execução direta do DllMain

### 3. Evasão do Event ID 10 (Process Access)

**Problema:** Monitoramento de `NtOpenProcess`, `OpenProcess`, `NtReadVirtualMemory`, `NtWriteVirtualMemory`.

**Soluções:**
- Uso de APIs nativas (Nt*) em vez de APIs Win32
- Carregamento dinâmico de funções
- Ofuscação de strings de API

### 4. Evasão do Event ID 1 (Process Create)

**Problema:** Detecção de criação de processos suspensos.

**Solução:** Process Hollowing
- Criação de processo legítimo suspenso
- Substituição do código original
- Execução do payload no contexto do processo legítimo

## Técnicas Anti-Análise

### 1. Detecção de Ambiente Hostil

```cpp
// Verificação de máquina virtual
bool IsVirtualMachine();

// Detecção de sandbox
bool IsSandbox();

// Verificação de debugging
bool IsBeingDebugged();
```

### 2. Ofuscação de Strings

```cpp
// Criptografia multicamada: XOR + ROT + XOR
class StringObfuscator {
    static std::vector<BYTE> EncryptString(const std::wstring& str);
    static std::wstring DecryptString(const std::vector<BYTE>& encrypted);
};
```

### 3. Carregamento Dinâmico de APIs

- Todas as APIs críticas são carregadas dinamicamente
- Strings de API são ofuscadas
- Uso de `GetProcAddress` para evitar imports estáticos

### 4. Técnicas de Confusão Temporal

- Delays aleatórios entre operações
- Múltiplas tentativas com técnicas diferentes
- Verificações de timing para detectar debugging

## Estrutura do Código

### Arquivos Principais

1. **InjectDll.cpp** - Arquivo principal com lógica de injeção
2. **AdvancedEvasion.h** - Classes e funções de evasão avançada

### Classes Principais

1. **StringObfuscator** - Ofuscação de strings
2. **AntiAnalysis** - Detecção de ambiente hostil
3. **ManualDLLMapper** - Mapeamento manual de DLL
4. **ProcessHollowing** - Implementação de process hollowing

## Técnicas por Event ID do Sysmon

| Event ID | Descrição | Técnica de Evasão |
|----------|-----------|-------------------|
| 1 | Process Create | Process Hollowing |
| 5 | Process Terminate | N/A |
| 6 | Driver Loaded | N/A |
| 7 | Image Load | Manual DLL Mapping |
| 8 | CreateRemoteThread | NtCreateThreadEx, Hooks, Manual Mapping |
| 9 | RawAccessRead | N/A |
| 10 | Process Access | APIs Nativas, Ofuscação |
| 11 | FileCreate | N/A |
| 12-14 | Registry Events | N/A |

## Uso

### Compilação

```bash
# Visual Studio
cl /EHsc InjectDll.cpp /link ntdll.lib advapi32.lib

# MinGW
g++ -o InjectDll.exe InjectDll.cpp -lntdll -ladvapi32
```

### Execução

```bash
# Uso básico (notepad.exe como alvo)
InjectDll.exe

# Especificar processo e DLL
InjectDll.exe "target.exe" "C:\\path\\to\\payload.dll"
```

## Limitações e Considerações

### Limitações Atuais

1. **Process Hollowing:** Implementação básica, pode ser expandida
2. **Manual DLL Mapping:** Não resolve todas as dependências complexas
3. **Detecção de VM:** Métodos básicos, pode ser melhorado

### Considerações de Segurança

1. **Uso Ético:** Este código deve ser usado apenas para fins educacionais e testes de segurança autorizados
2. **Detecção:** Soluções EDR avançadas podem ainda detectar algumas técnicas
3. **Atualizações:** O Sysmon e outras soluções são constantemente atualizados

## Melhorias Futuras

### Técnicas Adicionais

1. **Atom Bombing:** Injeção via tabela de átomos
2. **ALPC Injection:** Uso de Advanced Local Procedure Call
3. **Thread Execution Hijacking:** Sequestro de threads existentes
4. **Module Stomping:** Substituição de módulos carregados

### Melhorias de Evasão

1. **Syscalls Diretos:** Bypass completo das APIs Win32
2. **Heaven's Gate:** Transição 32-bit para 64-bit
3. **PPID Spoofing:** Falsificação do processo pai
4. **Token Manipulation:** Manipulação de tokens de segurança

## Referências

- [Sysmon Documentation](https://docs.microsoft.com/en-us/sysinternals/downloads/sysmon)
- [Windows Internals](https://docs.microsoft.com/en-us/sysinternals/learn/windows-internals)
- [Malware Analysis Techniques](https://www.malware-traffic-analysis.net/)
- [Red Team Tactics](https://attack.mitre.org/)

## Aviso Legal

Este código é fornecido apenas para fins educacionais e de pesquisa em segurança. O uso inadequado pode violar leis locais e internacionais. Os usuários são responsáveis por garantir que o uso esteja em conformidade com todas as leis aplicáveis.