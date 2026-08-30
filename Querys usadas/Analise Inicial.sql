#PARTE 1 ANALISE INICIAL

# Aqui Tem os comandos que usei para inicar a tabela e entender oque vou fazer

#Comando base pra entender o banco que estou mexendo para ele me mostar apenass 50 linhas
SELECT * FROM dirty_cafe_sales LIMIT 50;


#Contando as colunas que tem na minha tabela
SELECT COUNT(*) FROM dirty_cafe_sales;


#Com o discribe consigo ver as informaçoes da minha coluna na tabela
DESCRIBE dirty_cafe_sales;


#Pegando informações apenas de algumas tabelas por vez 

SELECT `Transaction ID` FROM dirty_cafe_sales LIMIT 100;

SELECT Item FROM dirty_cafe_sales LIMIT 100;

SELECT Quantity FROM dirty_cafe_sales LIMIT 100;

SELECT `Price Per Unit` FROM dirty_cafe_sales LIMIT 100;

SELECT `Total Spent` FROM dirty_cafe_sales LIMIT 100;

SELECT `Payment Method` FROM dirty_cafe_sales LIMIT 100;

SELECT Location FROM dirty_cafe_sales LIMIT 100;

SELECT `Transaction Date` FROM dirty_cafe_sales LIMIT 100;


#SÓ COM ALGUNS COMANDO PUDE VER ALGUMAS INFORMAÇÕES QUE SE REPETEM E ERROS NA TABELA

