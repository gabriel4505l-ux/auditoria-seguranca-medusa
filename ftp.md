# Cenário FTP — análise de risco

## Objetivo

Compreender por que autenticação FTP com senhas fracas e transmissão sem proteção adequada representa risco.

## Contexto

FTP tradicional não protege credenciais e conteúdo por criptografia por padrão. Em um laboratório, o serviço pode ser avaliado quanto à necessidade de autenticação, política de senhas, exposição de acesso anônimo e registro de falhas.

## Procedimento de avaliação

1. Confirmar que o serviço faz parte do escopo autorizado.
2. Verificar a configuração do serviço e se o acesso anônimo está desabilitado quando não for necessário.
3. Usar apenas contas fictícias previamente criadas para o laboratório.
4. Observar se há limitação de tentativas, atraso progressivo, bloqueio e registro de falhas.
5. Registrar evidências sem incluir senhas em texto claro.

Não execute tentativas automatizadas contra sistemas externos. Este repositório não contém uma execução Medusa nem resultados reais.

## Resultado

**Não executado.** Nenhuma credencial foi testada ou validada neste projeto.

## Mitigações

- Preferir SFTP ou FTPS corretamente configurado;
- desabilitar acesso anônimo quando desnecessário;
- exigir senhas fortes e únicas;
- limitar tentativas e monitorar falhas;
- restringir o serviço por firewall e rede;
- desativar o FTP quando não houver necessidade operacional.
