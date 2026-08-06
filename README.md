# Automated PostgreSQL Backup & Disaster Recovery Solution

Este repositório apresenta uma solução real de infraestrutura e administração de banco de dados (DBA) focada em automação de rotinas de backup, tolerância a falhas e segurança da informação.

O projeto consiste em um Script de Automação em Shell (`backup_render.sh`) que realiza o backup lógico de um banco de dados PostgreSQL hospedado em nuvem (Render) para um servidor local Linux (Ubuntu), gerenciado por um agendador de tarefas nativo e totalmente blindado contra vazamento de credenciais.

## 🛠️ Tecnologias e Recursos Utilizados
* **Banco de Dados:** PostgreSQL
* **Ambiente de Nuvem:** Render Cloud PostgreSQL
* **Sistema Operacional:** Linux Ubuntu (Ambiente de Scripts)
* **Ferramenta de Extração:** `pg_dump` (Formato Customizado `.bak`)
* **Automação e Agendamento:** Cron Utility (Crontab executado diariamente às 19:00)
* **Segurança:** Variáveis de ambiente locais via arquivo `.env`

## ⚙️ Arquitetura de Segurança e Resiliência
1. **Zero Hardcoded Credentials:** O script não armazena usuários ou senhas diretamente no código. Ele faz o carregamento dinâmico em memória usando `source` a partir de um arquivo `.env` local trancado, o qual está devidamente listado no `.gitignore`.
2. **Idempotência de Diretórios:** O script utiliza checagem automática e criação dinâmica de pastas (`mkdir -p`). Se o ambiente receptor não possuir a pasta de destino para logs, o script cria a estrutura em tempo de execução sem interromper o processo ou gerar falhas.
3. **Consolidação de Logs (`2>&1`):** Redirecionamento completo de canais de saída padrão (stdout) e erro padrão (stderr) para um arquivo consolidado (`relatorio.txt`), permitindo auditorias precisas de sucesso ou falha.

## 💾 Teste Prático de Disaster Recovery (Validado)
Para homologação desta rotina, foi simulado um cenário real de desastre em ambiente local:
* O banco de dados PostgreSQL foi derrubado manualmente via console do Ubuntu.
* O arquivo gerado de extensão `.bak` extraído da nuvem foi utilizado como fonte primária de recuperação.
* O ambiente foi reestabelecido com sucesso e o banco de dados retornou à produção local sem perda de consistência.

## 🚀 Como Executar Este Projeto

### 1. Clonar o Repositório
```bash
git clone https://github.com
cd dba-portfolio-backup
```

### 2. Configurar as Variáveis de Ambiente
Crie um arquivo chamado `.env` na raiz do projeto:
```bash
nano .env
```
Adicione suas credenciais da Render (este arquivo será ignorado pelo Git):
```text
DB_USER="seu_usuario_render"
DB_PASSWORD="sua_senha_render"
DB_HOST="seu_://render.com"
DB_NAME="nome_do_seu_banco"
```

### 3. Dar Permissão e Executar
```bash
chmod +x scripts/backup_render.sh
./scripts/backup_render.sh
```

### 4. Agendamento Automático (Crontab)
Para programar a rotina para rodar de forma automática todos os dias às 19:00, configure o agendador do Linux:
```bash
crontab -e
```
Adicione a seguinte instrução no final do arquivo:
```text
00 19 * * * /bin/bash /home/jacks/dba-portfolio-backup/scripts/backup_render.sh
```

