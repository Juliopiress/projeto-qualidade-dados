# projeto-qualidade-dados
# 📊 Projeto de Qualidade e Tratamento de Dados

## 📌 Sobre o projeto

Este projeto apresenta um processo prático de **análise, identificação, tratamento e validação de problemas de qualidade em uma base de dados**, utilizando SQL e MySQL.

O objetivo foi trabalhar com uma base que apresentava diferentes tipos de inconsistências e aplicar técnicas de análise e tratamento para melhorar a qualidade das informações.

Além do tratamento dos dados, o projeto foi organizado de forma a manter a **rastreabilidade do processo**, permitindo comparar a base original, os registros que apresentavam problemas e a base após o tratamento.

---

## 🎯 Objetivo

O principal objetivo deste projeto é demonstrar, na prática, um processo de **Data Quality**, passando pelas seguintes etapas:

* Análise inicial da base;
* Identificação de inconsistências;
* Identificação de valores ausentes;
* Identificação de registros duplicados;
* Padronização dos dados;
* Tratamento dos registros inconsistentes;
* Separação dos dados que apresentavam problemas;
* Validação dos dados após o tratamento;
* Documentação de todo o processo utilizando SQL.

A proposta não foi apenas modificar os dados, mas também entender os problemas encontrados e criar uma forma de acompanhar o processo de tratamento.

---

## 🛠️ Tecnologias utilizadas

* **MySQL** — armazenamento, consulta e tratamento dos dados;
* **SQL** — análise, identificação e tratamento das inconsistências;
* **Git** — versionamento dos scripts;
* **GitHub** — documentação e disponibilização do projeto.

---

# 📂 Estrutura do projeto

```text
projeto-qualidade-dados/
│
├── README.md
│
├── dados/
│   ├── dados_originais.csv
│   ├── dados_com_problemas.csv
│   └── dados_tratados.csv
│
├── sql/
│   ├── 01_analise_inicial.sql
│   ├── 02_identificacao_dos_problemas.sql
│   ├── 03_tratamento_de_colunas.sql
│   └── 04_tratamento_dos_dados.sql
│
└── imagens/
    ├── antes_tratamento.png
    └── depois_tratamento.png
```

---

# 🔎 1. Análise inicial

A primeira etapa consistiu em analisar a estrutura da base e compreender os dados antes de realizar qualquer alteração.

Foram realizadas consultas para verificar:

* Quantidade de registros;
* Estrutura das colunas;
* Tipos de dados;
* Valores nulos;
* Valores vazios;
* Valores inconsistentes;
* Registros duplicados;
* Padronização dos campos.

Exemplo:

```sql
SELECT * FROM dirty_cafe_sales LIMIT 50;
```

Também foram utilizadas consultas de contagem para compreender o volume de dados:

```sql
SELECT COUNT(*) FROM dirty_cafe_sales;
```

Também foi usado comando para descrever as informações de cada coluna:

```sql
DESCRIBE dirty_cafe_sales;
```


Essa etapa foi importante para estabelecer uma visão inicial da qualidade da base.

---

# 🚨 2. Identificação dos problemas

Após a análise inicial, foram identificados diferentes tipos de problemas de qualidade.

Os principais pontos analisados foram:

| Problema              | Descrição                                        |
| --------------------- | ------------------------------------------------ |
| Valores ausentes      | Campos sem informação                            |
| Duplicidades          | Registros ou valores repetidos                   |
| Inconsistências       | Informações fora do padrão esperado              |
| Tipos inadequados     | Dados armazenados em formato inadequado          |
| Falta de padronização | Informações representadas de maneiras diferentes |

---

# 🔁 3. Identificação de dados duplicados

Para identificar possíveis duplicidades, foram utilizadas consultas com `GROUP BY` e `HAVING`.

Exemplo:

```sql
SELECT COUNT(Item) as 'Qtd Rep', Item
FROM dirty_cafe_sales
GROUP BY Item
HAVING COUNT(*) > 1;
```

Essa consulta permite identificar valores que aparecem mais de uma vez na base e **fiz ele em todas as colunas!**.

A análise de duplicidades foi importante para verificar a **unicidade das informações** e evitar que registros repetidos comprometessem análises posteriores.

---

# ❌ 4. Identificação de valores ausentes

Também foram realizadas consultas para identificar registros que possuíam valores `NULL` `ERROR` `UNKNOWN` ou campos sem informação de forma detalhada

Exemplo:

```sql
SELECT Item, COUNT(*) AS Qtd
FROM dirty_cafe_sales
WHERE Item  IN ('ERROR', 'UNKNOWN','')
GROUP BY Item;
```

Os registros identificados foram analisados antes da definição do tratamento.

---

# 🧹 5. Tratamento dos dados

Após identificar os problemas, foi iniciado o processo de tratamento.

Os procedimentos utilizados dependeram do tipo de inconsistência encontrada.

Entre as operações realizadas estão:

* Renomear colunas
* Atualização de valores;
* Padronização de informações;
* Conversão de tipos de dados;
* Tratamento de valores ausentes;
* Separação de registros problemáticos;
* Remoção de registros que não deveriam permanecer na base tratada.

Exemplo de atualização das colunas :
``` sql
ALTER TABLE dirty_cafe_sales
MODIFY COLUMN Total_Spent INT;

```

Exemplo de separação dos dados criação tabela erros **Padronizando os erros para NOT_CONFIRMED!** para depois apagar:

``` sql
CREATE TABLE error_cafe_sales AS
SELECT
    CASE
        WHEN Item IS NULL
          OR TRIM(Item) = ''
          OR UPPER(TRIM(Item)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Item
    END AS Item,

    CASE
        WHEN Quantity IS NULL
          OR TRIM(Quantity) = ''
          OR UPPER(TRIM(Quantity)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Quantity
    END AS Quantity,
```
Exemplo de exclusão depois que padronizei todos os erros
``` sql
DELETE FROM error_cafe_sales
WHERE Item != 'NOT_CONFIRMED'
  AND Total_Spent != 'NOT_CONFIRMED'
  AND Payment_Method != 'NOT_CONFIRMED'
  AND Location != 'NOT_CONFIRMED'
  AND Transaction_Date IS NOT NULL
  AND Transaction_ID != 'NOT_CONFIRMED';
```


Exemplo de exclusão dos erros da tabela suja:

``` sql
DELETE FROM dirty_cafe_sales
  
  WHERE TRIM(Item) = '' 
  OR TRIM(Item) = 'ERROR'
  OR (Item) = 'UNKNOWN'
```
Exemplo da criação da tabela tratada:

``` sql
 ALTER TABLE `estudos_slq`.`dirty_cafe_sales` 
 RENAME TO  `estudos_slq`.`clean_cafe_sale`;
```

Antes de executar alterações definitivas, os registros foram consultados para verificar quais dados seriam afetados.

---

# 📦 6. Separação dos dados com problemas

Uma das estratégias utilizadas no projeto foi manter os registros que apresentavam problemas em uma tabela separada.

A ideia foi evitar simplesmente apagar essas informações sem manter um histórico do que foi encontrado.

Dessa forma, o projeto possui uma separação entre:

### 🗃️ Base original

Contém os dados antes do processo de tratamento.

### ⚠️ Dados com problemas

Contém os registros identificados durante a análise que apresentavam alguma inconsistência.

### ✅ Base tratada

Contém os dados após a aplicação das regras de tratamento.

Essa estrutura facilita a comparação e aumenta a rastreabilidade do processo.

---

# 🔄 7. Transformação dos dados

Durante o tratamento também foram analisados campos que estavam armazenados em formatos inadequados.

Quando necessário, foram utilizadas funções de conversão de tipos, como `CAST` após isso foi feito o `UPDATE`  

Exemplo:

```sql
CAST(Transaction_Date AS DATE)
```

Além disso foi feita uma nova coluna de ID pois a outra os dados não estavam claros

Exemplo:

``` sql
SET @contador = 0;

--Aqui realizando um update na tabelas como o comando de contador 

UPDATE dirty_cafe_sales
SET ID_Transaction = (@contador:= @contador +1);
```


A conversão foi utilizada para adequar os dados ao tipo esperado e facilitar consultas e análises posteriores.

---

# 🔬 8. Validação após o tratamento

A etapa de tratamento não encerra o processo.

Após as alterações, foram executadas novas consultas para verificar se os problemas identificados anteriormente foram realmente solucionados.

Por exemplo, para validar duplicidades:

```sql
SELECT Item, COUNT(*) AS itens
FROM clean_cafe_sales
GROUP BY Item
HAVING COUNT(*) > 1;
```

E para validar valores ausentes:

```sql
SELECT COUNT(*) AS quantidade
FROM clean_cafe_sales
WHERE Quantity IS NULL;
```

O objetivo dessa etapa foi comparar os resultados **antes e depois do tratamento**.

---

# 📊 9. Métricas de qualidade

Para acompanhar a evolução da qualidade da base, foram consideradas métricas relacionadas aos problemas encontrados.

| Indicador            |       Antes |      Depois |
| -------------------- | ----------: | ----------: |
| Dados inconsistentes |     6.911   |     299     |
| Registros tratados   |    10.000   |     3.089   |

> Os valores serão preenchidos de acordo com os resultados obtidos durante a execução das consultas.

---

# 📁 10. Organização dos scripts SQL

Os scripts foram separados por etapa para facilitar a leitura e a reprodução do processo.

### `01_analise_inicial.sql`

Contém as consultas utilizadas para compreender a estrutura e o conteúdo inicial da base.

### `02_identificacao_dos_problemas`

Contém as consultas utilizadas para localizar:

* Duplicidades;
* Valores ausentes;
* Valores inconsistentes;
* Outros problemas identificados.

### `03_tratamento_das_colunas.sql`

Contém os comandos responsáveis pelas alterações e tratamentos realizados nas colunas.

### `04_tratamento_dos_dados`

Contém as consultas utilizadas para verificar a qualidade dos dados após o tratamento.

Essa separação permite acompanhar o projeto seguindo uma sequência lógica:

```text
ANÁLISE
   ↓
IDENTIFICAÇÃO
   ↓
TRATAMENTO
   ↓
VALIDAÇÃO
```

---

# 📈 11. Resultado

Após a execução das etapas de análise e tratamento, a base passou por uma nova validação.

O resultado esperado do processo é uma base com maior nível de:

* **Completude** — redução de informações ausentes;
* **Consistência** — dados seguindo padrões definidos;
* **Unicidade** — redução ou eliminação de duplicidades;
* **Integridade** — informações adequadas ao contexto da base;
* **Padronização** — dados armazenados em formatos apropriados.

Os resultados quantitativos podem ser consultados nas consultas de validação disponíveis na pasta `sql/`.

---

# 🧠 12. O que este projeto demonstra

Este projeto demonstra conhecimentos práticos em:

* Consultas SQL;
* `SELECT`;
* `WHERE`;
* `GROUP BY`;
* `HAVING`;
* `COUNT`;
* `UPDATE`;
* `DELETE`;
* `CASE`;
* `CAST`;
* `OR`
* `DESCRIBE`
* `AND`
* Identificação de valores nulos;
* Identificação de duplicidades;
* Tratamento de dados;
* Validação pós-tratamento;
* Organização e documentação de processos de qualidade de dados.

Mais importante do que executar comandos SQL, o projeto demonstra a aplicação de um processo estruturado de **identificação, tratamento e validação de problemas de qualidade de dados**.

---

# 📌 Conclusão

O projeto foi desenvolvido com o objetivo de aplicar conceitos de qualidade de dados em uma situação prática.

O processo foi estruturado para preservar a rastreabilidade entre os dados originais, os registros que apresentavam problemas e os dados após o tratamento.

A utilização de scripts SQL separados por etapa também permite reproduzir e compreender o processo de tratamento de forma organizada.

```text
Dados Originais
      ↓
Análise
      ↓
Identificação dos Problemas
      ↓
Tratamento
      ↓
Dados Tratados
      ↓
Validação
      ↓
Métricas de Qualidade
```

Este projeto representa uma aplicação prática dos conceitos de **SQL, análise de dados e qualidade de dados**, com foco na identificação e correção de inconsistências e na validação dos resultados.

