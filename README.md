# Ecommerce Analytics

An independent data analytics portfolio project examining order performance, revenue, customer retention, product categories, regional sales, and delivery satisfaction using the Brazilian Olist e-commerce dataset.

**Tools:** PostgreSQL · SQL · Python · Pandas · NumPy · Matplotlib · Seaborn · SciPy · Jupyter Notebook

## Business findings

These figures are descriptive results from the supplied notebook's saved execution on the historical Olist dataset.

| Metric | Result |
|---|---:|
| Orders recorded | 99,441 |
| Delivered orders | 96,478 |
| Delivered product revenue (BRL) | 13,221,498.11 |
| Mean product revenue per delivered order (BRL) | 137.04 |
| Unique delivered customers | 93,358 |
| Repeat customers | About 3% |
| Repeat customer share of revenue | 5.51% |
| Mean review score | 4.16 / 5 |

- Customer retention is an opportunity to investigate: most customers placed only one delivered order during the observed period.
- Revenue is concentrated in leading products and categories; monitor concentration and diversify where commercially appropriate.
- Delivery performance and review scores show an association in the exploratory notebook. This does not establish causation; missing delivery timestamps should be handled separately before drawing operational conclusions.
- Use customer segmentation to design and evaluate retention initiatives, rather than treating the historical segments as proven predictors.

## Analysis gallery

The following charts were recovered from the original notebook's saved outputs. Monetary amounts are Brazilian reais (BRL); dollar symbols in the original chart labels are not USD conversions.

### Order value trend
![Average order value trend](images/aov_trend.png)

### Revenue performance
![Revenue performance](images/revenue_performance.png)

### Category concentration
![Category concentration](images/category_concentration.png)

### Regional performance
![Regional performance](images/regional_performance.png)

### Customer segmentation (RFM)
![RFM customer segments](images/rfm_segments.png)

### Delivery and customer satisfaction
![Delivery satisfaction](images/delivery_satisfaction.png)

## Repository guide

| File | Purpose |
|---|---|
| [Python_Analysis.ipynb](Python_Analysis.ipynb) | Original exploratory analysis, with cached outputs cleared for publication |
| [olist_db.sql](olist_db.sql) | Original SQL exploration and draft view definition |
| [Database_Creation.ipynb](Database_Creation.ipynb) | Original database notebook placeholder (empty) |
| [setup_db.py](setup_db.py) | Supplemental CSV ingestion script |
| [analytical_views.sql](analytical_views.sql) | Supplemental analytical views for the notebook |
| [requirements.txt](requirements.txt) | Python dependencies |
| [data/README.md](data/README.md) | Dataset acquisition instructions |
| [images/](images/) | Six original analytical chart exports |

## Reproduction

1. Download the nine original CSVs from [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), subject to its terms. Place them in the local `data/` directory.
2. Create an empty PostgreSQL database and a Python virtual environment.
3. Install dependencies: `python -m pip install -r requirements.txt`.
4. Copy `.env.example` to `.env` and supply your local database credentials.
5. Run `python setup_db.py`.
6. Open `Python_Analysis.ipynb` in Jupyter or VS Code using the environment and run the cells in order.

The supplemental loader and views were added to provide a starting point for reproduction and have not been tested against a live PostgreSQL instance. The original SQL file ends in an incomplete CTE; use the supplementary views instead of executing the entire original script. The original analysis is preserved, not a newly executed validation. Data coverage, selection and missing values limit generalization.

Private credentials, virtual environments, raw customer/review CSVs and cached record-level notebook outputs are excluded from the public repository. The aggregate charts retain the original presentation.

## Data attribution

Olist, *Brazilian E-Commerce Public Dataset by Olist*, via Kaggle. This is an independent educational portfolio project, not an official Olist report.
