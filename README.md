Exercício: Mapeamento e Integridade Referencial (SQL)
Este repositório contém a resolução do exercício prático de Banco de Dados, focando em criação de tabelas, chaves estrangeiras e álgebra relacional.

🚀 Tecnologias Utilizadas
Docker (MySQL Container)

DBeaver (Gerenciamento de Banco)

VS Code (Escrita do Script SQL)

📌 Atividades Realizadas
1. Mapeamento de Atributos
Criação das tabelas Autores e Livros com os seguintes atributos:

Autores: id_autor (PK), nome.

Livros: id (PK), titulo, isbn, ano_publicacao e autor_id (FK).

2. Integridade Referencial (Teste de Erro)
Foi realizada uma tentativa de inserir um livro com um autor_id inexistente (ex: 999). O MySQL retornou o erro 1452 (23000), comprovando que a restrição de chave estrangeira impede dados órfãos e garante a integridade do banco.

3. Álgebra Relacional (Simulação SQL)
Foram executados comandos para validar as operações de:

Projeção: Seleção apenas da coluna titulo da tabela Livros.

Seleção: Filtro de livros publicados apenas após o ano de 2020.
![alt text](image.png)

📂 Como rodar o projeto
Certifique-se de que o container MySQL está rodando no Docker.

Execute o script exercicio_biblioteca.sql via terminal ou DBeaver:

PowerShell
Get-Content exercicio_biblioteca.sql | docker exec -i mysql_server mysql -u root -proot AULADB -t