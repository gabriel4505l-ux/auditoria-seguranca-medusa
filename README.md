# Auditoria de Segurança com Kali Linux e Medusa

> **Projeto educacional para portfólio — documentação de laboratório controlado.**
>
> Este repositório apresenta o planejamento técnico, os conceitos, os procedimentos de validação e as recomendações de defesa para um laboratório com Kali Linux, Metasploitable 2 e DVWA. **Nenhum teste foi executado pelo autor deste repositório**: os resultados descritos como exemplos são ilustrativos e devem ser substituídos por evidências reais caso o laboratório seja executado futuramente.

## 1. Objetivo

Estudar como tentativas automatizadas de autenticação podem comprometer serviços com senhas fracas e demonstrar controles que reduzem esse risco. O escopo didático contempla:

- FTP em uma máquina intencionalmente vulnerável;
- formulário de autenticação do DVWA;
- enumeração e avaliação de risco de autenticação SMB;
- análise de resultados e medidas de mitigação.

Todos os testes práticos devem ocorrer somente em máquinas próprias, isoladas e expressamente autorizadas. Não use endereços, contas ou senhas de terceiros.

## 2. Tecnologias e ambiente proposto

| Componente | Finalidade |
|---|---|
| Kali Linux | Estação de auditoria |
| Medusa | Ferramenta de auditoria de autenticação |
| Metasploitable 2 | Alvo intencionalmente vulnerável para laboratório |
| DVWA | Aplicação web deliberadamente vulnerável |
| VirtualBox | Virtualização |
| Nmap | Reconhecimento de serviços |
| GitHub | Versionamento e publicação da documentação |

**Topologia prevista:** duas VMs em uma rede privada Host-Only. O DVWA pode ser disponibilizado em uma VM de laboratório separada ou em uma instalação local isolada. O modo de rede deve impedir exposição dos serviços vulneráveis à rede pública.

## 3. Escopo e limites

Este material é uma documentação de estudo, não um relatório de execução. Não há alegação de que portas foram encontradas, credenciais foram descobertas ou logins foram validados. As seções de resultados contêm modelos e exemplos hipotéticos claramente identificados.

### Fora do escopo

- Qualquer sistema público ou de terceiros;
- reutilização de credenciais reais;
- tentativa de contornar autenticação em serviços sem autorização;
- persistência, exfiltração ou exploração além do necessário ao estudo.

## 4. Conceitos essenciais

### Força bruta

Consiste em testar muitas combinações de credenciais até encontrar uma combinação válida. O risco aumenta quando o serviço permite tentativas ilimitadas, usa senhas fracas ou não monitora falhas de autenticação.

### Password spraying

Em vez de testar muitas senhas contra uma única conta, testa-se uma quantidade pequena de senhas comuns contra várias contas. Essa abordagem pode evitar alguns bloqueios por conta, mas ainda gera sinais detectáveis em logs e sistemas de monitoramento.

### Enumeração de usuários

É a identificação de nomes de contas existentes. Quando um serviço revela se um usuário existe, facilita ataques direcionados. A enumeração deve ser estudada apenas em um laboratório autorizado.

## 5. Metodologia planejada

1. Definir autorização, escopo e endereços privados do laboratório.
2. Configurar as VMs em rede Host-Only, sem expor o alvo à internet.
3. Confirmar conectividade entre as máquinas.
4. Identificar somente os serviços previstos no escopo.
5. Preparar contas e senhas fictícias de laboratório.
6. Avaliar, de forma controlada, a resistência dos mecanismos de autenticação.
7. Registrar eventos, resultados e limitações.
8. Recomendar controles preventivos e repetir a avaliação após as correções.

Detalhes de configuração e critérios de avaliação estão em [`docs/configuracao-e-metodologia.md`](docs/configuracao-e-metodologia.md).

## 6. Cenários estudados

- [FTP — risco de senhas fracas](docs/ftp.md)
- [DVWA — autenticação web](docs/dvwa.md)
- [SMB — enumeração e password spraying](docs/smb.md)
- [Mitigações e recomendações](docs/mitigacoes.md)

## 7. Wordlists didáticas

A pasta [`wordlists/`](wordlists/) contém listas fictícias e pequenas para explicar o formato de arquivos de teste. Não representam senhas reais nem devem ser usadas fora de um laboratório autorizado.

## 8. Resultados e evidências

**Status: documentação conceitual preparada; execução prática não realizada.**

Não foram geradas capturas de tela de máquinas virtuais porque este projeto foi preparado sem instalação ou execução local. A pasta `images/` contém apenas instruções sobre quais evidências podem ser adicionadas futuramente.

| Cenário | O que deve ser observado | Status neste repositório |
|---|---|---|
| FTP | Política de autenticação, falhas e bloqueios | Não executado |
| DVWA | Respostas do formulário e controles contra automação | Não executado |
| SMB | Exposição de informações e política de contas | Não executado |

### Modelo para registrar uma observação futura

- **Data e hora:**
- **Alvo de laboratório:**
- **Serviço:**
- **Procedimento autorizado:**
- **Resultado observado:**
- **Evidência:** `images/nome-da-evidencia.png`
- **Risco identificado:**
- **Recomendação:**

Não preencha este modelo com resultados presumidos.

## 9. Principais recomendações de segurança

- Adotar senhas longas, únicas e bloqueio de senhas conhecidas como comprometidas;
- habilitar limitação progressiva de tentativas e bloqueios temporários proporcionais;
- aplicar MFA sempre que possível;
- monitorar falhas de autenticação e padrões distribuídos entre contas;
- desabilitar serviços e contas desnecessários;
- restringir FTP tradicional e preferir SFTP ou outro protocolo seguro;
- restringir SMB a redes e hosts necessários, aplicar atualizações e desativar versões obsoletas;
- evitar respostas de login que revelem se uma conta existe;
- manter logs centralizados, alertas e processo de resposta a incidentes.

Consulte [`docs/mitigacoes.md`](docs/mitigacoes.md) para a relação entre risco e controle.

## 10. Conclusão

Ataques de tentativa de credenciais exploram principalmente falhas de configuração, senhas previsíveis e ausência de monitoramento. A defesa exige controles em camadas: autenticação forte, limitação de tentativas, redução da superfície de ataque e análise contínua de logs.

Este repositório documenta o aprendizado teórico e o desenho de um laboratório seguro. A execução prática e suas evidências não são reivindicadas.

## 11. Referências

- [Kali Linux — documentação oficial](https://www.kali.org/docs/)
- [Medusa — documentação do projeto](http://www.foofus.net/jmk/medusa/medusa.html)
- [Metasploitable 2 — Rapid7](https://docs.rapid7.com/metasploit/metasploitable-2/)
- [DVWA — repositório oficial](https://github.com/digininja/DVWA)
- [Nmap — documentação oficial](https://nmap.org/book/)
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [OWASP Credential Stuffing Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Credential_Stuffing_Prevention_Cheat_Sheet.html)

## 12. Créditos

Projeto elaborado como atividade de estudo e portfólio para demonstrar compreensão de auditoria de autenticação, riscos de credenciais e medidas de mitigação.
