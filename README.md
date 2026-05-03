
# 🛒 Advanced SQL Customer Analytics Engine (Olist)

## 📌 Overview
Production-grade analytics engine built on the Olist Brazilian E-Commerce dataset (100K+ orders, 2016–2018).

## ⚙️ Tech Stack
SQLite • Python • Pandas • Seaborn • Jupyter

## 🧠 Analytics Modules
- Revenue trend analysis (CTEs + LAG)
- Product category ranking (RANK/DENSE_RANK)
- Seller performance scoring (NTILE, PERCENT_RANK)
- Delivery SLA analysis
- RFM segmentation (Champions / At Risk / Lost)
- Cohort retention matrix
- Customer lifetime value (LTV)

## 📊 Dataset
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## 🚀 Execution Flow
python load_data.py  
python run_all_analyses.py  
python generate_screenshots.py  

## 📁 Output
- SQLite database (olist.db)
- Analytical views
- Charts in /screenshots
