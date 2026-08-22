# Olist Database - Task 1

## Objective
Load the Brazilian Olist e-commerce dataset into a relational PostgreSQL database,
run basic queries, and verify relationships between the tables.

## Tools
- Docker Desktop
- PostgreSQL 16
- PowerShell
- Olist CSV dataset

## Database
- Database: `olist`
- PostgreSQL user: `olist`
- Docker container: `olist-postgres`

The database contains 9 tables:
1. olist_customers
2. olist_geolocation
3. olist_orders
4. olist_order_items
5. olist_order_payments
6. olist_order_reviews
7. olist_products
8. olist_sellers
9. product_category_translation

## Dataset loaded
The 9 CSV files were downloaded from the Olist/Kaggle dataset and loaded into PostgreSQL.

Verified row counts:
- customers: 99,441
- geolocation: 1,000,163
- orders: 99,441
- order_items: 112,650
- payments: 103,886
- reviews: 99,224
- products: 32,951
- sellers: 3,095
- category_translation: 71

## Relationships understood
Important identifiers include:
- `order_id`: connects orders with order items, payments, and reviews.
- `customer_id`: connects orders with customers.
- `product_id`: connects order items with products.
- `seller_id`: connects order items with sellers.

## Problem
The dataset can be used to study and later predict whether an order will be delivered late
or on time.

## Verification
A JOIN between `olist_orders` and `olist_customers` was successfully executed and returned
order status, customer city, and customer state.

See `sql/queries.sql` for the verification queries.

## Note
EDA and machine learning are intentionally not part of the required Task 1 submission.
They are later stages of the track.
