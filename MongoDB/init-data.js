// Define o banco de dados (substitui o "use loja_virtual" no script)
db = db.getSiblingDB("loja_virtual");

// Limpa a coleção para garantir um começo limpo
db.produtos.drop();

// Insere APENAS os dados de referência iniciais da aula
db.produtos.insertMany([
  {
    nome: "Smartphone Galaxy A15",
    categoria: "Eletronicos",
    preco: 1299.9,
    marca: "Samsung",
    armazenamento: "128GB",
    cor: "Azul",
  },
  {
    nome: "MongoDB na Pratica",
    categoria: "Livros",
    preco: 79.9,
    autor: "Joao Silva",
    editora: "Tech Books",
    paginas: 320,
  },
  {
    nome: "Camiseta Basica",
    categoria: "Roupas",
    preco: 49.9,
    tamanho: "M",
    cor: "Preta",
    material: "Algodao",
  },
]);
