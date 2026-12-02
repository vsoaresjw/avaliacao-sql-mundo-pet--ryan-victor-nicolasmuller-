# avaliacao-sql-mundo-pet--ryan-victor-nicolasmuller-

Victor Soares
Ryan Uchoa
Nicolas muller

2ds bd neymar

Victor
Ryan
Nicolas M
2DS
Bd neymar

# Situação-Problema: “Operação Estoque Seguro da Mundo Pet”

**Disciplina:** Banco de Dados (SQL / MySQL Workbench)  
**Formato:** grupos de 3 alunos  
**Duração:** 1h30  
**Entrega:** repositório Git enviado ao professor  
**Consulta:** computador liberado (Workbench, editor de texto, Git e anotações das aulas). **É proibido o uso de ferramentas de IA durante a avaliação.**

---

## 1. Contexto

A **Mundo Pet** vende produtos para cães e gatos. O banco atual tem três tabelas (`Clientes`, `Produtos` e `Vendas`), mas não registra categorias nem controla o estoque. A gerente, **Renata Alves**, pediu ao grupo que organize os dados e prepare regras para a campanha de adoção responsável:

> “Já tivemos venda de produto sem estoque, desconto lançado com valor errado e não conseguimos identificar quando o preço de um item foi alterado. Preciso de relatórios para a equipe e de regras que protejam o banco. Vocês têm 90 minutos.”

O grupo deverá evoluir a estrutura, produzir consultas e relatórios, criar views e automatizar regras de negócio com triggers.

---

## 2. Preparação (até 10 minutos)

1. Criem um repositório Git (sugestão: `avaliacao-sql-mundo-pet-<nomes-do-grupo>`).
2. Copiem o arquivo `00_base_MundoPet.sql` para o repositório **sem alterá-lo** e executem-no uma vez no Workbench. Ele cria o banco `MundoPet` e insere dados de exemplo.
3. Criem os arquivos abaixo:

```
README.md
00_base_MundoPet.sql
01_estrutura.sql
02_consultas.sql
03_agregacoes.sql
04_views.sql
05_triggers.sql
06_testes.sql
evidencias/
```

4. Dividam o trabalho. Qualquer integrante poderá ser chamado para explicar qualquer parte.

> **Dicas:** o Workbench pode bloquear `UPDATE` e `DELETE` sem `WHERE` por causa do Safe Updates. Para triggers, usem `DELIMITER`. Os testes que devem ser bloqueados precisam indicar claramente o erro esperado; executem esses casos individualmente ou usem tratamento de erro para que uma rejeição prevista não interrompa os demais testes.

---

## 3. Atividades

### PARTE 1 — Evolução da estrutura (15 pontos): `01_estrutura.sql`

**1.1** Criem a tabela `Categorias` com `Codigo` como chave primária auto incremento e `Nome` obrigatório e único.

**1.2** Usem `ALTER TABLE` para adicionar à tabela `Produtos`:

- `CategoriaId`, inteiro, com chave estrangeira para `Categorias`;
- `Estoque`, inteiro, obrigatório e com valor padrão `0`.

**1.3** Insiram as categorias e associem os produtos pelos códigos indicados. Façam as associações com `UPDATE` e `WHERE`.

| Categoria | Produtos (`Codigo`) |
|---|---|
| Higiene e Limpeza | 1, 6, 7, 8 |
| Alimentação | 2, 3 |
| Acessórios | 4, 5 |
| Brinquedos | 9, 10 |
| Saúde e Bem-estar | 11 |

Definam o estoque inicial como **20 unidades** para cada produto, exceto o produto **2 (Ração Premium), com 3 unidades**, e o produto **6 (Shampoo Filhotes, inativo), com 0**. As vendas que já existem no script-base são históricas e não devem ser descontadas novamente desse estoque inicial.

**1.4** Adicionem `CEP VARCHAR(9)` em `Clientes` e preencham o CEP de dois clientes à escolha do grupo.

### PARTE 2 — Consultas (20 pontos): `02_consultas.sql`

Cada consulta deve ter comentário com o número do item e o que ela responde.

**2.1 (filtros combinados)** Listem código, nome, cidade e data de nascimento dos clientes do estado **SP**, nascidos entre **01/01/1985 e 31/12/1992**, cujo nome começa com **A** ou **C**. Ordenem por nome. Cuidem da precedência entre `AND` e `OR`.

**2.2 (valores nulos)** Listem todos os clientes, mostrando `SEM E-MAIL` quando o e-mail for nulo e `SEM CEP` quando o CEP for nulo.

**2.3 (INNER JOIN)** Exibam um relatório detalhado das vendas com nome do cliente, descrição do produto, data, quantidade, valor unitário praticado e total do item (`Quantidade × ValorVenda`), da venda mais recente para a mais antiga.

**2.4 (LEFT JOIN)** Listem código e nome dos clientes que nunca compraram.

**2.5 (RIGHT JOIN)** Listem os produtos que nunca foram vendidos. A solução deve usar obrigatoriamente `RIGHT JOIN`.

**2.6 (CASE)** Classifiquem todos os clientes, inclusive quem nunca comprou, conforme o total gasto (soma de `Quantidade × ValorVenda`):

| Total gasto | Perfil |
|---|---|
| R$ 0, sem compras | Sem Compras |
| Até R$ 249,99 | Bronze |
| De R$ 250,00 a R$ 599,99 | Prata |
| R$ 600,00 ou mais | Ouro |

### PARTE 3 — Agregações para a gerência (20 pontos): `03_agregacoes.sql`

**3.1** Para cada cliente, mostrem nome, número de vendas registradas, quantidade total de itens, faturamento (soma de `Quantidade × ValorVenda`) e ticket médio por venda. Incluam clientes sem vendas e ordenem do maior para o menor faturamento. Considerem “número de vendas” como a contagem de registros da tabela `Vendas`.

**3.2** Para cada cliente que comprou, mostrem o menor e o maior valor unitário pago (`MIN` e `MAX`).

**3.3** Mostrem o faturamento por categoria, somente para categorias com faturamento superior a **R$ 750,00**. Usem a cláusula adequada para filtrar resultados agregados.

**3.4** Para cada produto vendido, mostrem descrição, preço de tabela atual, valor médio praticado nas vendas e desconto total concedido. Calculem o desconto total por item como `Quantidade × (preço atual do produto − ValorVenda praticado)`.

**3.5** Apresentem o faturamento por mês no ano de **2026**, no formato `AAAA-MM`, em ordem cronológica.

**3.6** Mostrem os três produtos mais vendidos por quantidade, usando `LIMIT`.

### PARTE 4 — Views (10 pontos): `04_views.sql`

**4.1** Criem a view `vwProdutosAtivos` com código, descrição, nome da categoria, preço de venda e estoque, incluindo apenas produtos ativos.

**4.2** Criem a view `vwResumoClientes` com código, nome, quantidade de vendas, total gasto, data da última compra e perfil conforme a regra do item 2.6. Clientes sem compras devem aparecer com total gasto igual a zero.

**4.3** Consultem a `vwResumoClientes` para listar somente os clientes de perfil `Ouro`.

### PARTE 5 — Triggers (25 pontos): `05_triggers.sql`

As regras abaixo devem ser garantidas pelo banco.

**5.1 `trg_Vendas_BeforeInsert`** — `BEFORE INSERT` em `Vendas`:

- Bloqueiem quantidade nula ou menor/igual a zero com mensagem usando `SIGNAL SQLSTATE '45000'`.
- Bloqueiem venda de produto inativo.
- Bloqueiem a venda quando o estoque for menor que a quantidade solicitada.
- Se `ValorVenda` vier nulo ou zero, preencham com o preço atual de `Produtos`.
- Se `DataVenda` vier nula, preencham com a data atual.

**5.2 `trg_Vendas_AfterInsert`** — `AFTER INSERT` em `Vendas`: baixem do estoque a quantidade vendida.

**5.3 `trg_Produtos_AfterUpdate`** — `AFTER UPDATE` em `Produtos`: criem a tabela `HistoricoPrecos` com identificador, código do produto, preço anterior, preço novo e data/hora da alteração. Gravem uma linha somente quando `ValorVenda` mudar. Atualizações de descrição ou de outros campos não devem gerar histórico.

**5.4 `trg_Vendas_AfterDelete`** — `AFTER DELETE` em `Vendas`: criem a tabela `VendasExcluidas`, contendo todos os campos da venda e a data/hora da exclusão. Registrem nela a venda removida e devolvam a quantidade ao estoque. A tabela de log não deve ter chave estrangeira para a venda original.

### PARTE 6 — Testes e análise crítica (5 pontos): `06_testes.sql` e `README.md`

**6.1 Testes:** escrevam comandos que demonstrem o funcionamento das triggers. Cada teste deve ter comentário com o resultado esperado. Incluam pelo menos:

1. Inserção de venda válida com `ValorVenda = NULL`: o preço deve ser preenchido e o estoque diminuído.
2. Tentativa de venda com quantidade zero: deve ser bloqueada.
3. Tentativa de venda do produto inativo: deve ser bloqueada.
4. Tentativa de venda com quantidade superior ao estoque do produto 2: deve ser bloqueada.
5. `UPDATE` do preço de um produto (gera histórico) e `UPDATE` somente da descrição (não gera histórico).
6. `DELETE` da venda criada no teste 1: deve gerar registro em `VendasExcluidas` e devolver o estoque.

Organizem os testes negativos para que o erro esperado esteja identificado e não impeça a execução dos demais testes. Guardem prints dos resultados mais importantes na pasta `evidencias/`.

**6.2 Análise crítica:** respondam no `README.md`, com palavras próprias e em até cinco linhas por item:

- **(a)** Tentem executar `DELETE FROM Clientes WHERE Codigo = 1;`. O que ocorre e por quê? Que alternativas de projeto existem?
- **(b)** Por que executar `TRUNCATE TABLE Vendas` em produção pode causar problemas?
- **(c)** Por que as validações ficam em `BEFORE INSERT` e a baixa do estoque em `AFTER INSERT`? As triggers criadas podem deixar o estoque incorreto após um `UPDATE` em `Vendas`? Expliquem.

---

## 4. Regras de entrega (Git)

- O repositório deve conter os arquivos indicados e a pasta `evidencias/`.
- O `README.md` deve trazer os nomes dos três integrantes, divisão do trabalho, decisões de projeto, respostas da análise crítica e dificuldades ou itens não concluídos.
- Cada integrante deve ter pelo menos dois commits com mensagens significativas. Mensagens como `update` ou `teste` não demonstram o trabalho realizado.
- Façam commits ao concluir cada parte.
- Os scripts devem ser executáveis na ordem `01` a `06` sobre o banco criado pelo script-base. Nos testes de bloqueio, erros `SQLSTATE '45000'` são resultados esperados e devem estar documentados.
- Enviem ao professor o link do repositório dentro do prazo. Somente o conteúdo commitado e enviado será avaliado.

## 5. Distribuição sugerida do tempo

| Etapa | Tempo |
|---|---:|
| Preparação e repositório | 10 min |
| Parte 1 | 10 min |
| Parte 2 | 20 min |
| Parte 3 | 15 min |
| Parte 4 | 8 min |
| Parte 5 | 20 min |
| Parte 6, README, commits e envio | 7 min |

## 6. Critérios de avaliação

| Parte | Pontos |
|---|---:|
| 1. Estrutura | 15 |
| 2. Consultas | 20 |
| 3. Agregações | 20 |
| 4. Views | 10 |
| 5. Triggers | 25 |
| 6. Testes e análise crítica | 5 |
| Git, organização e README | 5 |
| **Total** | **100** |

**Bônus (até 5 pontos):** criem uma trigger `AFTER UPDATE` em `Vendas` que mantenha o estoque correto quando a quantidade de uma venda for alterada. Documentem também as validações necessárias para impedir que a alteração deixe o estoque negativo.
