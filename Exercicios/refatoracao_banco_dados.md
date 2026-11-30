# Exercício — Refatoração de Banco de Dados

**Nível de dificuldade:** Alto — uso de IA permitido e recomendado.
Este exercício exige reprojetar um modelo de dados inteiro (não apenas escrever
consultas), por isso está classificado no nível em que o uso de IA é liberado.
Ainda assim, a correção não avalia o código pronto, e sim se você **entendeu
o problema** e **consegue justificar** as decisões tomadas — por isso o
questionário no final é parte obrigatória da entrega.

---

## Contexto

A tabela abaixo foi extraída do banco de dados de uma loja fictícia. Ela
funciona, não dá erro ao executar, mas foi projetada sem nenhuma preocupação
com normalização. Com o tempo, esse tipo de modelagem gera dados
inconsistentes, duplicados e difíceis de manter.

```sql
CREATE TABLE pedido_loja (
    id              SERIAL,
    data_pedido     VARCHAR(20),
    nome_cliente    VARCHAR(100),
    cpf_cliente     VARCHAR(20),
    endereco_cliente VARCHAR(200),
    telefone_cliente VARCHAR(20),
    nome_vendedor   VARCHAR(100),
    loja_vendedor   VARCHAR(100),
    produtos        TEXT,
    valor_total     VARCHAR(20),
    desconto        NUMERIC,
    forma_pagamento VARCHAR(50),
    observacao      TEXT
);

INSERT INTO pedido_loja
(data_pedido, nome_cliente, cpf_cliente, endereco_cliente, telefone_cliente,
 nome_vendedor, loja_vendedor, produtos, valor_total, desconto, forma_pagamento, observacao)
VALUES
('01/06/2024', 'Ana Souza',      '123.456.789-00', 'Rua A, 10',  '21988887777',
 'Carlos Lima', 'Loja Centro',  'Caderno x2 - 10.00; Caneta x5 - 2.50',       'R$ 32,50', 0,   'Pix',    NULL),

('01/06/2024', 'ana souza',      '12345678900',    'Rua A, 10',  '2198888-7777',
 'Carlos Lima', 'loja centro',  'Mochila x1 - 120.00',                       '120.00',   10,  'Cartão', 'cliente trocou endereço'),

('02/06/2024', 'Beatriz Alves',  '987.654.321-00', 'Rua B, 20',  '21977776666',
 'Carlos Lima', 'Loja Centro',  'Caderno x1 - 10.00; Lápis x3 - 1.00; Borracha x2 - 1.50', 'R$ 16,00', 0, 'Dinheiro', NULL),

('03/06/2024', 'Carlos Pereira', NULL,             'Rua C, 30',  '21966665555',
 'Fernanda Dias','Loja Norte',  'Mochila x1 - 120.00; Estojo x1 - 25.00',    '145,00',   5,   'Pix',    NULL),

('03/06/2024', 'Ana Souza',      '123.456.789-00', 'Rua A, 15',  '21988887777',
 'Fernanda Dias','Loja norte',  'Caneta x10 - 2.50',                        '20.00',    0,   'Cartão', 'valor_total não bate com os itens'),

('04/06/2024', 'Diego Martins',  '111.222.333-44', 'Rua D, 40',  '21955554444',
 'Carlos Lima', 'Loja Centro',  'Caderno x3 - 10.00; Caneta x2 - 2.50',      'R$ 35,00', 0,   'Pix',    NULL);
```

### Problemas que você vai encontrar (não é uma lista fechada — procure outros)

- Dados de cliente e de vendedor **repetidos em cada pedido**, em vez de
  referenciados (mesmo cliente aparece com nome, CPF e telefone grafados de
  formas diferentes em linhas diferentes).
- A coluna `produtos` guarda **vários itens em um único campo de texto**.
- `valor_total` é texto, com formatos inconsistentes (`R$ 32,50`, `120.00`,
  `16,00`), e em uma linha nem corresponde à soma dos itens.
- Não existe nenhuma chave primária ou estrangeira declarada — `id` nem é PK.
- Há linha com `cpf_cliente` nulo e linhas que deveriam representar a mesma
  pessoa/loja, mas não há nada que garanta isso.

## O que fazer

1. Identifique as violações de forma normal presentes nesse modelo (1FN, 2FN
   e 3FN) e explique brevemente cada uma com suas próprias palavras.
2. Projete um novo modelo relacional corrigido, com as tabelas que forem
   necessárias, chaves primárias e estrangeiras coerentes, e tipos de dado
   adequados para cada coluna.
3. Escreva o **DDL** (`CREATE TABLE`) do novo modelo.
4. Escreva os comandos para **migrar** os dados da tabela `pedido_loja` acima
   para o novo modelo (os dados têm inconsistências de propósito — decida e
   documente como tratar cada caso: CPFs com e sem pontuação, nomes com
   capitalização diferente, o pedido cujo total não bate, o CPF nulo etc.).
5. Escreva ao menos duas consultas que comprovem que a migração funcionou
   (ex.: contagem de registros, total de pedidos por cliente).

**Não existe um único gabarito certo.** O que será avaliado é se a modelagem
final está normalizada e coerente, e se as decisões sobre os dados
inconsistentes foram justificadas — não se você reproduziu uma solução
específica.

### Entrega

- Arquivo `.sql` com: DDL do novo modelo, script de migração e as consultas
  de verificação.
- As respostas do questionário abaixo.

---

## Questionário sobre uso de IA (obrigatório)

O uso de IA é permitido neste exercício. Para que isso seja avaliado de forma
justa, responda:

1. **Qual(is) modelo(s) de IA você usou?** (nome e, se souber, a versão —
   ex.: ChatGPT GPT-4o, Claude Sonnet, Gemini, Copilot etc.)
2. **Como você usou a IA para resolver o problema?** Descreva o processo:
   o que você pediu, o que a IA sugeriu, o que você aceitou direto e o que
   precisou corrigir ou questionar.
3. **Qual foi a sua dificuldade para *entender* o problema antes de pedir
   ajuda da IA?** (baixa / média / alta) Justifique em 2–3 frases — essa
   resposta importa mais do que o código final.
4. **Você conseguiria explicar, sem consultar a IA de novo, por que a sua
   modelagem final está correta?** Justifique.
