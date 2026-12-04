# Cenário SMB — enumeração e password spraying

## Objetivo

Entender como a exposição de informações de contas e senhas reutilizadas pode aumentar o risco em serviços SMB.

## Conceitos

**Enumeração de usuários:** obtenção de indícios sobre contas existentes. Informações excessivas podem facilitar ataques direcionados.

**Password spraying:** teste de poucas senhas comuns contra várias contas, em vez de muitas senhas contra uma conta. Pode gerar padrão distribuído de falhas e deve ser detectado por monitoramento.

## Procedimento de avaliação

1. Confirmar autorização e escopo do servidor SMB de laboratório.
2. Revisar quais compartilhamentos e informações estão acessíveis.
3. Verificar políticas de senha, bloqueio e auditoria.
4. Avaliar se os logs identificam falhas distribuídas entre várias contas.
5. Não utilizar listas de usuários ou senhas reais.

Este repositório não fornece enumeração de contas nem execução de password spraying. O cenário é apresentado conceitualmente para análise defensiva.

## Resultado

**Não executado.** Nenhuma conta foi enumerada e nenhuma senha foi testada.

## Mitigações

- desabilitar SMBv1;
- aplicar atualizações de segurança;
- restringir SMB por firewall e segmentação;
- limitar privilégios e acessos a compartilhamentos;
- exigir senhas fortes e MFA onde aplicável;
- monitorar falhas distribuídas entre múltiplas contas;
- revisar contas inativas e permissões periodicamente.
