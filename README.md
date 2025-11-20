# dbt + DuckDB Example Project

This repository contains a simple dbt + DuckDB project used as an example in an article I wrote about getting started with dbt.
It demonstrates how to set up dbt, load a seed file, and build a model using DuckDB as the data warehouse.

## Project Structure
```
my_first_project/
│
├── models/
│   └── customer_summary.sql
│
├── seeds/
│   └── raw_orders.csv
│
└── dbt_project.yml
```

## Setup Instructions
**1. Clone the repository**
```
git clone https://github.com/chosenvincent1/dbt-example.git
cd my_first_project
```

**3. Create and activate a virtual environment**
```
python3 -m venv dbt-venv
source dbt-venv/bin/activate
```

**4. Install dependencies**
```
pip install dbt-core dbt-duckdb
```

**5. Initialize dbt (if not already done)**
```
dbt init my_first_project
```

**6. Add the DuckDB profile**
dbt automatically creates a profiles.yml file at:

~/.dbt/profiles.yml

Make sure it contains something like:
```
my_first_project:
  target: dev
  outputs:
    dev:
      type: duckdb
      path: my_database.duckdb
```
**7. Load the seed data**
```
dbt seed
```

**8. Run the model**
```
dbt run
```

This will create a customer_summary model inside your DuckDB file.

**Optional**: Query the DuckDB database

If you installed DuckDB via Homebrew:
```
duckdb my_database.duckdb
```

Then run:
```
SELECT * FROM customer_summary;
```

## About This Project

This repo is a minimal example designed for educational purposes.
It supports the article tutorial on how to set up dbt with DuckDB, load seed files, and build a simple model.
