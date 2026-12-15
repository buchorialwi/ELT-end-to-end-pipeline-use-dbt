# ELT end-to-end pipeline menggunakan DBT

* **Transformation & Testing:** dbt Core (`dbt-postgres`)
* **Data Warehouse:** PostgreSQL
* **Environment:** Docker / WSL 2
* **Languages:** SQL, YAML

## tampilan hubungan antara table
![dbt Lineage Graph](images/lineage_graph.png)
```text
[Raw Olist CSVs (seeds/)]
          │
          ▼  dbt seed
[Bronze Layer: Raw Tables in PostgreSQL]
          │
          ▼  dbt run (Silver Models - Materialized as Tables)
[Silver Layer: Pembersihan dan standarisasi (stg_bersih_*)]
          │
          ▼  dbt run (Gold Models - Materialized as Tables)
[Gold Layer: snow schema (dim_*) & Fact Tables (fct_*)]
          │
          ▼  dbt test & dbt docs generate
[Data Quality Validation & Interactive Lineage Graph]
```

### 1. Bronze Layer (`seeds/`) / staging
mengambil 6 data mentah dengan ekstensi csv via `dbt seed`:
* `olist_customers_dataset.csv`
* `olist_order_items_dataset.csv`
* `olist_order_payments_dataset.csv`
* `olist_orders_dataset.csv`
* `olist_products_dataset.csv`
* `olist_sellers_dataset.csv`

### 2. Silver Layer (`models/silver/`) / intermediate
Cleans, deduplicates, standardizes column types, dan validasi data mentah:
* `stg_bersih_customer`
* `stg_bersih_order` 
* `stg_bersih_order_item` 
* `stg_bersih_order_payments`
* `stg_bersih_products_dataset` 
* `stg_bersih_seller` 

### 3. Gold Layer (`models/gold/`) / mart
membuat model snow schema untuk selanjutnya di gunakan sebagaimana mestinya:
* **Dimension Tables:**
  * `dim_customers` - dim customer menjadi sub dimention untuk dim_order
  * `dim_order` 
  * `dim_product`
  * `dim_seller` 
  * `dim_order_payment` 
* **Fact Tables:**
  * `fct_order_items` data di satukan beserta pehitungannya total belanja pertransaksi hingga terakhir / acumulating snapshot


---

## struktur proyek

```text
dbt_saya/
└── dbt_project/
    ├── models/
    │   ├── _groups.yml              # Model group ownership (staging, silver, gold)
    │   ├── silver/
    │   │   ├── schema.yml           # Generic tests & column docs for Silver
    │   │   ├── stg_bersih_customer.sql
    │   │   ├── stg_bersih_order.sql
    │   │   ├── stg_bersih_order_item.sql
    │   │   ├── stg_bersih_order_payments.sql
    │   │   ├── stg_bersih_products_dataset.sql
    │   │   └── stg_bersih_seller.sql
    │   └── gold/
    │       ├── schema.yml           # Generic tests & column docs for Gold
    │       ├── dim_customers.sql
    │       ├── dim_order.sql
    │       ├── dim_order_payment.sql
    │       ├── dim_product.sql
    │       ├── dim_seller.sql
    │       ├── fct_order_items.sql
    │       └── fct_orders.sql
    ├── seeds/                       # Raw Olist CSV files
    ├── tests/                       # Singular SQL business-logic tests
    └── dbt_project.yml              # Materialization & group configurations
```


## Data Quality & Governance

* **Generic Schema Tests (`schema.yml`):** Enforces `unique`, `not_null`, `accepted_values`, and `relationships` (foreign key integrity) melalui silve dan gold layer.
* **Singular Tests (`tests/`):** mengecek apakah nilai ada yang negatif.
* **Model Groups (`_groups.yml`):** membuat kelompok untuk setiap layer silver itu intermediate dan gold itu mart.
---


## How to Run

```
you must add .env file in /dbt_saya
POSTGRES_USER=your_usere
POSTGRES_PASSWORD=your_password
POSTGRES_DB=analytic

if you using docker follow this command from the root directory (/dbt_saya):
# 1. Start the PostgreSQL database and containers in the background
docker compose up -d

# 2. Verify database connection and dbt project setup
docker compose run --rm dbt debug

# 3. Load raw CSV files into PostgreSQL
docker compose run --rm dbt seed

# 4. Build all Silver and Gold models as physical tables
docker compose run --rm dbt run --full-refresh

# 5. Run all generic and singular data quality tests
docker compose run --rm dbt test

# 6. Or run seeds, models, and tests together in one command
docker compose run --rm dbt build

# 7. Generate and serve interactive documentation & lineage graph (http://localhost:8080)
docker compose run --rm dbt docs generate
docker compose run --rm -p 8080:8080 dbt docs serve --host 0.0.0.0 --port 8080

# 8. Stop containers when finished
docker compose down
```

```
you can run using dbt cli from the root directory (/dbt_saya)
activated entrypoint in docker-compose.yml and follow this command:
1. docker compose up -d 
2. docker exec -it dbt-core /bin/bash

after that you can follow command bellow:

# 1. Verify database connection and project setup
dbt debug

# 2. Load raw CSV files into PostgreSQL
dbt seed

# 3. Build all Silver and Gold models as physical tables
dbt run --full-refresh

# 4. Run all generic and singular data quality tests
dbt test

# 5. Or run seeds, models, and tests in a single command
dbt build

# 6. Generate and serve interactive documentation & lineage graph
dbt docs generate
dbt docs serve
```
---

## Author

**Buchori Alwi Nasution**
