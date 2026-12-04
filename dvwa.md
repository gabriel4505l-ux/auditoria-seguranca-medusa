# Cenário DVWA — autenticação web

## Objetivo

Estudar os riscos de formulários de login que não limitam tentativas e não monitoram automação.

## O que observar

- mensagens de erro genéricas ou que revelem a existência de usuários;
- limitação de tentativas e atrasos;
- proteção de sessão e cookies;
- presença de MFA;
- registro de falhas e alertas;
- comportamento da aplicação diante de entradas inválidas.

## Procedimento de avaliação

1. Utilizar somente uma instância DVWA própria e isolada.
2. Manter a aplicação em nível de segurança adequado ao exercício didático.
3. Criar contas e credenciais fictícias.
4. Avaliar manualmente o comportamento do login e os controles de proteção.
5. Registrar respostas e logs, removendo qualquer segredo das capturas.

A automação de tentativas em formulários deve permanecer restrita ao DVWA local, com autorização e limites definidos. Não há requisições, sessões ou logins executados neste projeto.

## Resultado

**Não executado.** Os comportamentos descritos são itens de avaliação, não resultados observados.

## Mitigações

- limitar tentativas por conta e origem, com critérios adaptativos;
- aplicar atraso progressivo e detecção de automação;
- usar MFA;
- empregar mensagens de erro que não confirmem a existência de contas;
- proteger sessões e cookies;
- monitorar e alertar sobre padrões anormais.
