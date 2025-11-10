# 💡 Esercitazione SQL – Subquery con Funzione Aggregata nel WHERE

## 🧩 Descrizione

Questa esercitazione mostra come utilizzare una **subquery aggregata** all’interno della clausola `WHERE` per confrontare ogni record con un valore medio calcolato sull’intero set di dati.  
L’obiettivo è trovare **tutti i prodotti con un prezzo superiore alla media dei prezzi** di tutti i prodotti.

---

## 🧱 Struttura della query

```sql
/* Trova i prodotti con prezzo superiore alla media */
SELECT
    productid,
    product,
    price
FROM
    products
WHERE
    price > (
        SELECT AVG(price) AS AvgP
        FROM products
    );
```

🧠 Cosa fa la query
-Campo Descrizione
-productid Identificativo univoco del prodotto
-product Nome del prodotto
-price Prezzo del prodotto

🔍 La subquery calcola la media complessiva dei prezzi (AVG(price)) della tabella products.
La query esterna restituisce solo i prodotti con un prezzo maggiore della media.

📘 Concetti chiave

Subquery nel WHERE: consente di confrontare ogni riga della query principale con un valore calcolato in una sottoquery.

Funzione aggregata AVG(): calcola la media dei valori di una colonna.

Filtraggio condizionale dinamico: il confronto è basato su un valore calcolato, non fisso.
