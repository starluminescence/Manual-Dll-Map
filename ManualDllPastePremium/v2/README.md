# Advanced DLL Injector - Sysmon Evasion Edition

## 🔒 Visão Geral

Este projeto implementa um injetor de DLL avançado projetado especificamente para evitar a detecção pelo **Microsoft Sysmon** e outras soluções de monitoramento de segurança. O código utiliza múltiplas técnicas de evasão e métodos alternativos de injeção para contornar os principais eventos monitorados pelo Sysmon.

## 🎯 Eventos do Sysmon Evitados

| Event ID | Descrição | Técnica de Evasão Implementada |
|----------|-----------|--------------------------------|
| **1** | Process Create | Process Hollowing |
| **7** | Image Load (DLLs) | Manual DLL Mapping |
| **8** | CreateRemoteThread | NtCreateThreadEx, SetWindowsHookEx |
| **10** | Process Access | APIs Nativas (Nt*), Ofuscação |

## 🛠️ Técnicas Implementadas

### 1. **Múltiplos Métodos de Injeção**
- **NtCreateThreadEx**: API não documentada menos detectável que CreateRemoteThread
- **SetWindowsHookEx**: Injeção via hooks de janela
- **Manual DLL Mapping**: Carregamento manual sem LoadLibrary
- **Process Hollowing**: Substituição completa do processo

### 2. **Técnicas Anti-Análise**
- Detecção de máquinas virtuais
- Identificação de sandboxes
- Verificações anti-debugging avançadas
- Análise de timing para detectar instrumentação

### 3. **Ofuscação Avançada**
- Criptografia multicamada de strings (XOR + ROT + XOR)
- Carregamento dinâmico de APIs
- Ofuscação de imports críticos
- Delays aleatórios para confundir análise temporal

## 📁 Estrutura do Projeto

```
premium/
├── InjectDll.cpp           # Injector principal
├── AdvancedEvasion.h       # Classes de evasão avançada
├── TestDLL.cpp             # DLL de exemplo para testes
├── TestDLL.def             # Definições de exportação da DLL
├── build.bat               # Script de compilação automática
├── Makefile                # Makefile para compilação
├── README.md               # Este arquivo
└── EVASION_TECHNIQUES.md   # Documentação técnica detalhada
```

## 🚀 Compilação e Uso

### ⚠️ ERROS CORRIGIDOS

Todos os erros de compilação foram identificados e corrigidos! Veja `README_FIXES.md` para detalhes completos.

### Compilação Automática (RECOMENDADO)

```batch
# Execute o novo script de compilação
.\compile.bat
```

### Compilação Original (se disponível)

```batch
# Execute o script de build original
.\build.bat
```

### Compilação Manual

#### Visual Studio
```batch
# Injector
cl /EHsc /O2 /std:c++17 InjectDll.cpp /link ntdll.lib advapi32.lib kernel32.lib user32.lib /out:InjectDll.exe

# DLL de teste
cl /LD /EHsc /O2 /std:c++17 TestDLL.cpp /def:TestDLL.def /link kernel32.lib user32.lib psapi.lib /out:TestDLL.dll
```

#### MinGW/GCC
```bash
# Injector
g++ -std=c++17 -O2 -o InjectDll.exe InjectDll.cpp -lntdll -ladvapi32 -lkernel32 -luser32

# DLL de teste
g++ -shared -std=c++17 -O2 -o TestDLL.dll TestDLL.cpp TestDLL.def -lkernel32 -luser32 -lpsapi
```

### Uso

```batch
# Uso básico (alvo padrão: notepad.exe)
InjectDll.exe

# Especificar processo e DLL customizados
InjectDll.exe "target.exe" "C:\\path\\to\\payload.dll"

# Exemplo com DLL de teste
InjectDll.exe notepad.exe TestDLL.dll
```

## 🔍 Funcionalidades da DLL de Teste

A `TestDLL.dll` inclusa demonstra:

- ✅ Log de atividades em `C:\temp\injection_log.txt`
- ✅ Enumeração de módulos carregados
- ✅ Informações de memória e sistema
- ✅ Funções exportadas para testes
- ✅ Suporte a hooks de janela

## 🛡️ Técnicas de Evasão Detalhadas

### Anti-Debugging
```cpp
// Múltiplas verificações de debugging
bool IsBeingDebugged() {
    // IsDebuggerPresent()
    // CheckRemoteDebuggerPresent()
    // Verificação de timing
    // Análise de heap flags
    // PEB.BeingDebugged
}
```

### Detecção de VM/Sandbox
```cpp
// Verificações de ambiente virtualizado
bool IsVirtualMachine() {
    // Registros de VirtualBox/VMware
    // Número de processadores
    // Quantidade de memória
    // Arquivos do sistema
}
```

### Ofuscação de Strings
```cpp
// Criptografia multicamada
class StringObfuscator {
    // XOR + Rotação + XOR
    static std::vector<BYTE> EncryptString(const std::wstring& str);
    static std::wstring DecryptString(const std::vector<BYTE>& encrypted);
};
```

## 📊 Comparação com Métodos Tradicionais

| Aspecto | Método Tradicional | Este Projeto |
|---------|-------------------|-------------|
| **Detecção CreateRemoteThread** | ❌ Detectado | ✅ Evitado (NtCreateThreadEx) |
| **Detecção LoadLibrary** | ❌ Detectado | ✅ Evitado (Manual Mapping) |
| **Análise Estática** | ❌ Strings visíveis | ✅ Strings ofuscadas |
| **Debugging** | ❌ Vulnerável | ✅ Protegido |
| **VM/Sandbox** | ❌ Executa normalmente | ✅ Detecta e aborta |

## ⚠️ Limitações Conhecidas

1. **EDR Avançados**: Soluções enterprise podem detectar algumas técnicas
2. **Kernel Callbacks**: Não evita monitoramento a nível de kernel
3. **Behavioral Analysis**: Análise comportamental pode ainda detectar
4. **Updates**: Sysmon é constantemente atualizado com novas detecções

## 🔧 Melhorias Futuras

### Técnicas Planejadas
- [ ] **Syscalls Diretos**: Bypass completo das APIs Win32
- [ ] **Heaven's Gate**: Transição 32-bit para 64-bit
- [ ] **Atom Bombing**: Injeção via tabela de átomos
- [ ] **ALPC Injection**: Advanced Local Procedure Call
- [ ] **Thread Execution Hijacking**: Sequestro de threads
- [ ] **Module Stomping**: Substituição de módulos

### Melhorias de Evasão
- [ ] **PPID Spoofing**: Falsificação do processo pai
- [ ] **Token Manipulation**: Manipulação de tokens
- [ ] **ETW Bypass**: Evasão do Event Tracing for Windows
- [ ] **AMSI Bypass**: Contorno do Antimalware Scan Interface

## 🧪 Ambiente de Teste Recomendado

### Sistema Operacional
- Windows 10/11 (64-bit)
- Windows Server 2016/2019/2022

### Ferramentas de Monitoramento
- Microsoft Sysmon v13+
- Process Monitor (ProcMon)
- Process Hacker
- API Monitor

### Configuração do Sysmon
```xml
<!-- Configuração recomendada para testes -->
<Sysmon schemaversion="4.30">
  <EventFiltering>
    <ProcessCreate onmatch="include"/>
    <ProcessTerminate onmatch="include"/>
    <ImageLoad onmatch="include"/>
    <CreateRemoteThread onmatch="include"/>
    <ProcessAccess onmatch="include"/>
  </EventFiltering>
</Sysmon>
```

## 📚 Recursos Educacionais

### Documentação Técnica
- [EVASION_TECHNIQUES.md](EVASION_TECHNIQUES.md) - Análise técnica detalhada
- [Sysmon Documentation](https://docs.microsoft.com/en-us/sysinternals/downloads/sysmon)
- [Windows Internals](https://docs.microsoft.com/en-us/sysinternals/learn/windows-internals)

### Artigos Relacionados
- [Process Injection Techniques](https://attack.mitre.org/techniques/T1055/)
- [Defense Evasion](https://attack.mitre.org/tactics/TA0005/)
- [Malware Analysis](https://www.malware-traffic-analysis.net/)

## 🔐 Considerações de Segurança

### Uso Ético
- ✅ Pesquisa em segurança
- ✅ Testes de penetração autorizados
- ✅ Desenvolvimento de defesas
- ❌ Atividades maliciosas
- ❌ Uso não autorizado

### Responsabilidade Legal
Os usuários são **totalmente responsáveis** por garantir que o uso deste código esteja em conformidade com:
- Leis locais e internacionais
- Políticas organizacionais
- Termos de serviço de sistemas
- Regulamentações de segurança

## 🤝 Contribuições

Contribuições são bem-vindas! Por favor:

1. Fork o projeto
2. Crie uma branch para sua feature
3. Commit suas mudanças
4. Push para a branch
5. Abra um Pull Request

### Áreas de Contribuição
- Novas técnicas de evasão
- Melhorias de performance
- Documentação
- Testes e validação
- Correções de bugs

## 📄 Licença

Este projeto é fornecido "como está" para fins **educacionais e de pesquisa** apenas. Não há garantias de qualquer tipo.

## 🙏 Agradecimentos

- Comunidade de pesquisa em segurança
- Desenvolvedores do Sysmon
- Projetos open-source relacionados
- Pesquisadores em malware analysis

---

**⚠️ AVISO IMPORTANTE**: Este código deve ser usado apenas para fins educacionais, pesquisa em segurança e testes autorizados. O uso inadequado pode violar leis e regulamentações. Os autores não se responsabilizam pelo uso indevido deste código.