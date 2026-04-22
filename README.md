# 📊 Análise de Dados - E-commerce Olist

## 📌 Sobre o projeto

Este projeto tem como objetivo analisar dados de um e-commerce brasileiro (Olist), utilizando SQL para extrair insights sobre faturamento, comportamento de vendas e distribuição geográfica.

A análise foi realizada com foco em responder perguntas de negócio relevantes, auxiliando na compreensão do desempenho da operação.

---

## 🛠️ Tecnologias utilizadas

- SQL (MySQL)
- Excel (visualização de dados)
- Git e GitHub

---

```bash
## 📂 Estrutura do projeto

olist-ecommerce-analysis/
│
├── assets/        # Gráficos gerados
├── data/          # Base de dados (CSV)
├── sql/           # Scripts SQL
└── README.md
```

---

## 📊 Base de dados

Os dados utilizados são públicos e foram obtidos no Kaggle:

🔗 https://www.kaggle.com/olistbr/brazilian-ecommerce

---

## ❓ Perguntas de negócio

1. Qual foi o faturamento total da operação?  
2. Qual foi o ticket médio por pedido?  
3. Como faturamento e quantidade de pedidos evoluíram ao longo dos meses em 2017?  
4. Quais são as categorias de produtos mais vendidas?  
5. Quais estados concentram o maior faturamento?  

---

## 📈 Principais análises

### 🔹 Faturamento total

O faturamento total da operação foi de **R$ 13.410.174,42**, representando o valor total gerado pelas vendas no período analisado.

---

### 🔹 Ticket médio

O ticket médio por pedido foi de aproximadamente **R$ 137,86**, indicando o valor médio gasto por compra.

---

### 🔹 Evolução do faturamento em 2017

![Faturamento Mensal](assets/grafico_faturamento_2017.png)

O faturamento apresentou crescimento consistente ao longo de 2017, com pico em novembro (R$ 996.155,39), indicando forte impacto da Black Friday. Em dezembro, observa-se uma queda, comportamento típico após períodos promocionais.

---

### 🔹 Categorias mais vendidas

![Categorias](assets/top_categorias.png)

As categorias **Cama, Mesa e Banho** e **Beleza e Saúde** lideram o volume de vendas, indicando forte demanda por produtos de uso cotidiano e bem-estar.

---

### 🔹 Faturamento por estado

![Faturamento por Estado](assets/faturamento_estados.png)

Observa-se forte concentração do faturamento em poucos estados, com destaque para **São Paulo**, que lidera com ampla vantagem. A análise evidencia maior concentração na região Sudeste.

---

## 🧠 Conclusões

- O faturamento apresenta crescimento consistente ao longo do tempo.
- A Black Friday tem grande impacto nas vendas.
- A maior parte das vendas está concentrada em poucas categorias.
- Existe forte concentração geográfica do faturamento, principalmente na região Sudeste.

---

## 📌 Considerações finais

Este projeto demonstra habilidades em:

- Manipulação e análise de dados com SQL  
- Interpretação de métricas de negócio  
- Criação de visualizações para suporte à análise  
- Organização e documentação de projetos  

---
