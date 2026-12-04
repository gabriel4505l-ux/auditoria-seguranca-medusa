# Configuração e metodologia do laboratório

## Finalidade

Descrever como um laboratório autorizado poderia ser organizado. Este documento não comprova que as VMs foram instaladas ou que os testes foram realizados.

## Arquitetura prevista

- VM de auditoria: Kali Linux;
- VM de alvo: Metasploitable 2;
- aplicação web: DVWA em ambiente de laboratório;
- rede: Host-Only, privada e sem encaminhamento de portas para a internet.

A rede Host-Only permite comunicação entre o host e as VMs sem disponibilizar diretamente o alvo na rede externa. A configuração deve ser revisada antes de ligar qualquer VM vulnerável.

## Controles antes de testar

1. Confirmar que o proprietário autorizou os testes.
2. Registrar os IPs privados e os serviços incluídos no escopo.
3. Confirmar que não há bridge ou encaminhamento público para o alvo.
4. Usar somente contas e senhas fictícias.
5. Criar snapshot para recuperação.
6. Definir limite baixo de tentativas e interromper se houver instabilidade.
7. Guardar evidências sem expor senhas.

## Coleta e documentação

Para cada observação, registrar data, serviço, configuração relevante, comportamento observado, evidência e recomendação. Diferenciar claramente fatos observados de hipóteses.

## Critérios de sucesso

- O escopo está documentado e isolado;
- os serviços em avaliação são conhecidos;
- os controles de autenticação são identificados;
- os logs permitem detectar falhas repetidas;
- as recomendações são específicas e verificáveis.

## Limitações

Sem execução em VMs, não é possível afirmar quais portas estão abertas, quais contas existem, se uma senha funciona ou como a aplicação responde. Esses dados dependem do ambiente real.
