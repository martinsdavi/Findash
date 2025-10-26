# ProjetoX — MySQL + PHP backend

Atualizei o projeto para usar MySQL como banco de dados e adicionei um backend em PHP (PDO).
Arquivos adicionados:

- `mysql_schema.sql` — DDL para MySQL (cria database `projetoX` e tabelas: users, categorias, transacoes, objetivos, config)
- `php/config.php` — template de configuração (edite com suas credenciais MySQL)
- `php/init_db.php` — script CLI em PHP para aplicar `mysql_schema.sql` e inserir dados de exemplo
- `php/api.php` — API REST mínima (listar/criar categorias, transações e objetivos)

Observação: os arquivos HTML/JS do front-end permanecem no diretório raiz do projeto e podem consumir os endpoints da API.

Requisitos
- MySQL 5.7+ ou 8.x em execução
- PHP 7.4+ (extensão PDO MySQL habilitada)

Passos (Windows PowerShell)

1) Instale/configure o MySQL localmente e tenha um usuário com permissões para criar banco/tabelas.

2) Edite `php/config.php` e ajuste `db_host`, `db_port`, `db_name`, `db_user`, `db_pass`.

3) Execute o script de inicialização (CLI PHP):

```powershell
php php/init_db.php
```

Esse script tentará criar o database/tabelas conforme `mysql_schema.sql` e inserir dados de exemplo. Revise a saída para confirmar sucesso.

4) Rodar servidor de desenvolvimento (será usado para servir arquivos estáticos e a API):

```powershell
# a partir da raiz do projeto
php -S 127.0.0.1:8000
```

Com o servidor rodando, abra no navegador:

http://127.0.0.1:8000/dashboard.html

Exemplos de endpoints

- GET  /php/api.php/categorias
- GET  /php/api.php/transacoes
- GET  /php/api.php/transacoes?user_id=1
- POST /php/api.php/transacoes  (JSON body)
- GET  /php/api.php/objetivos
- POST /php/api.php/objetivos   (JSON body)

Exemplo POST (usar curl ou fetch):

```json
POST /php/api.php/transacoes
{
  "user_id": 1,
  "categoria_id": 3,
  "descricao": "Compra X",
  "valor": -50.0,
  "data": "2025-10-26",
  "payee": "Loja"
}
```

Segurança e próximos passos
- Mantenha `php/config.php` fora de repositórios públicos e use variáveis de ambiente em produção.
- Posso adicionar autenticação (login/registro), validação mais robusta dos dados e integração do front-end (`script.js`) com a API. Quer que eu atualize o front-end para consumir automaticamente os endpoints? 
