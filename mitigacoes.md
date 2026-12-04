# Medidas de mitigação

| Risco | Controle recomendado | Como validar defensivamente |
|---|---|---|
| Senhas fracas | Política de senhas longas e bloqueio de senhas comprometidas | Revisar política e amostras de configuração, sem coletar segredos |
| Tentativas ilimitadas | Limitação progressiva, atraso e bloqueio temporário | Confirmar configuração e eventos de bloqueio |
| Password spraying | Detecção de falhas distribuídas entre contas | Revisar regras de alerta e logs de autenticação |
| Enumeração de usuários | Respostas genéricas e redução de informações expostas | Comparar mensagens para usuário válido e inválido |
| FTP sem criptografia | Migrar para SFTP/FTPS | Verificar protocolo e configuração criptográfica |
| SMB exposto | Firewall, segmentação e desativação de SMBv1 | Revisar regras de rede e versão habilitada |
| Falta de visibilidade | Logs centralizados e alertas | Simular evento benigno e confirmar recebimento do alerta |

## Plano de melhoria priorizado

1. **Imediato:** remover serviços desnecessários e restringir exposição de rede.
2. **Curto prazo:** aplicar MFA, política de senhas e limitação de tentativas.
3. **Contínuo:** monitorar logs, revisar contas e manter sistemas atualizados.

## Indicadores defensivos

- volume de falhas de autenticação por conta e origem;
- número de contas distintas atingidas por falhas em uma janela curta;
- quantidade de bloqueios e desbloqueios;
- serviços legados detectados;
- tempo entre evento suspeito e alerta.
