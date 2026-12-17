# Medidas de mitigação contra ataques de força bruta

Documento complementar ao README principal, detalhando como prevenir os cenários
testados neste laboratório (FTP, formulário web e SMB).

## 1. Política de senhas
- Exigir senhas longas (frases-senha), únicas por sistema e fora de listas de senhas comuns/vazadas.
- Bloquear senhas previsíveis (nome da empresa, sequências, datas) na criação/troca.

## 2. Autenticação multifator (MFA)
- MFA em VPN, e-mail, sistemas críticos e acessos administrativos neutraliza o valor de uma senha descoberta.

## 3. Limitação de tentativas
- Bloqueio progressivo de conta e rate limiting por IP em formulários de login.
- CAPTCHA ou desafios adicionais após poucas falhas.
- Em serviços de rede, ferramentas como fail2ban para banir IPs com muitas falhas.

## 4. Redução de superfície
- Desativar serviços legados (FTP sem criptografia, SMBv1, Telnet) ou restringi-los por firewall/VPN.
- Trocar todas as credenciais padrão de fábrica.
- Evitar enumeração: respostas genéricas de erro ("usuário ou senha inválidos") e restrição de consultas anônimas (SMB null session).

## 5. Monitoramento e resposta
- Alertas para picos de falhas de login, spraying (muitos usuários, poucas senhas) e logins fora do padrão.
- Revisão periódica de contas inativas e de privilégios (menor privilégio).

## 6. Conscientização
- Treinamento e simulações internas (ex.: campanhas de phishing) reduzem o fator humano explorado por esses ataques.
