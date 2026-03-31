/*
 Questão 01. Crie uma tabela pessoa com os campos ID, nome, sobrenome e idade. Crie uma cláusula de checagem para o campo idade, 
 impedindo que valores menores que 0 sejam adicionados.
 */ 
CREATE TABLE pessoa (
    ID CHAR(10) PRIMARY KEY,
    nome CHAR(100),
    sobrenome CHAR(100),
    idade INT,
    CHECK (idade >= 0)
);


/*
 Questão 02. Altere a tabela pessoa e crie uma restrição utilizando a especificação unique ( A1, A2, …, Am) para os campos ID, nome e sobrenome.
*/
ALTER TABLE pessoa
ADD CONSTRAINT unique_pessoa
UNIQUE (ID, nome, sobrenome);


/*
 Questão 03. Altere a coluna idade da tabela pessoa e garanta que ela não receba valores nulos.
 */
alter table pessoa 
  alter column idade int NOT NULL;


/*
 Questão 04. Crie uma tabela endereco com os campos ID e rua. Adicione o campo endereco na tabela pessoa 
 e crie uma integridade referencial a partir deste campo com a tabela endereco.
 */
create table endereco(
ID CHAR(10) PRIMARY KEY,
rua char(100)
);

ALTER TABLE pessoa
ADD endereco CHAR(10);

ALTER TABLE pessoa
ADD CONSTRAINT endereco_pessoa
FOREIGN KEY (endereco) REFERENCES endereco(ID);