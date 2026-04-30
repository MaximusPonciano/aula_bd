## 1. Como subir o ambiente (Docker)

Certifique-se de ter o Docker e o Docker Compose instalados na sua máquina.

## Passo 1:Limpe qualquer volume antigo para garantir que o banco inicie limpo e sem conflitos:
```bash
docker-compose down -v
```
## Passo 2: Suba o container construindo a imagem com as novas configurações do Dockerfile:

```bash
docker-compose up -d --build
```
## Passo 3: Acesse o terminal interativo do MongoDB (mongosh) por dentro do container:

```bash
docker exec -it mongo-test mongosh -u admin -p admin123 --authenticationDatabase admin
```
# 2. Preparando os Dados Iniciais
Dentro do terminal do MongoDB (mongosh), certifique-se de estar no banco da aula e carregue o script de inicialização para popular os primeiros dados:

```bash
use loja_virtual
load("/docker-entrypoint-initdb.d/init-data.js")
```
(Se o console retornar true, os dados base foram importados com sucesso!)

# 3. Executando o CRUD no Terminal
Após carregar os dados iniciais, copie e cole os comandos abaixo diretamente no terminal para realizar os exercícios práticos da aula:

## C - CREATE (Inserir produtos)
```bash
db.produtos.insertOne({
  nome: "Notebook Ultra X",
  categoria: "Eletronicos",
  preco: 3899.90,
  marca: "Lenovo",
  memoria_ram: "16GB",
  processador: "Intel i7"
});

db.produtos.insertMany([
  {
    nome: "Tenis Runner Pro",
    categoria: "Calcados",
    preco: 299.90,
    tamanho: 42,
    cor: "Branco",
    marca: "Olympikus"
  }
]);
```
## R - READ (Fazer Consultas)
```bash
// Listar todos os produtos formatados
db.produtos.find().pretty();

// Produtos com preço maior que 100
db.produtos.find({ preco: { $gt: 100 } });

// Apenas produtos da categoria "Eletronicos"
db.produtos.find({ categoria: "Eletronicos" });

// Trazer apenas nome e preco (Projeção)
db.produtos.find({}, { nome: 1, preco: 1, _id: 0 });
```
## U - UPDATE (Atualizar Dados)
```bash
// Atualizar o preço de um produto específico
db.produtos.updateOne(
  { nome: "Smartphone Galaxy A15" },
  { $set: { preco: 1199.90 } }
);

// Adicionar o campo 'estoque' para todos os produtos
db.produtos.updateMany(
  {},
  { $set: { estoque: 10 } }
);

// Marcar produtos da categoria "Roupas" como em promoção
db.produtos.updateMany(
  { categoria: "Roupas" },
  { $set: { promocao: true } }
);
```
## D - DELETE (Remover Dados)
```bash
// Deletar um produto específico
db.produtos.deleteOne({ nome: "Tenis Runner Pro" });

// Deletar todos os produtos de uma categoria
db.produtos.deleteMany({ categoria: "Livros" });
```