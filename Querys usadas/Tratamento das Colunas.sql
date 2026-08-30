#TRATAMENTO DOS DADOS 


#Aqui estou mudando o nome dá minha tabela 
ALTER TABLE dirty_cafe_sales
CHANGE `Transaction Date` Transaction_Date TEXT;

#Vendo os valores destintos da coluna Total_Spent
SELECT DISTINCT Total_Spent FROM dirty_cafe_sales;


#Alterando a coluna Transaction_date para o formato de data tradicional pois veio em text
ALTER TABLE dirty_cafe_sales
MODIFY COLUMN Transaction_Date DATE;


#Aqui estou modificando minha coluna de total_spent para o formato int
ALTER TABLE dirty_cafe_sales
MODIFY COLUMN Total_Spent INT;


#Aqui vou colocar uma tabela de id 
ALTER TABLE dirty_cafe_sales
ADD COLUMN ID_Transaction INT ;


#Aqui esstou adicionando  o valor com o contador para cada id que vais ser unico
SET @contador = 0;

#Aqui realizando um update na tabelas como o comando de contador 
UPDATE dirty_cafe_sales
SET ID_Transaction = (@contador:= @contador +1);


#Verificando se existem campos nulos na minha nova coluna de ID
SELECT COUNT(*)  FROM dirty_cafe_sales
WHERE ID_Transaction IS NULL;


#Adicionando a primary key a tabela que criei
ALTER TABLE dirty_cafe_sales
ADD PRIMARY KEY (ID_Transaction);


#Mudando o Nome da tabela para clean_cafe_sales
ALTER TABLE dirty_cafe_sales
RENAME TO clean_cafe_sales;



