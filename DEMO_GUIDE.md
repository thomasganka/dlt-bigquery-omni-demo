# DLT → BigQuery → Omni Demo Guide

This demo showcases a complete modern data stack using **Dagster Components**:
- **DLT Components** for data extraction and loading
- **BigQuery** as the cloud data warehouse  
- **DBT Components** for SQL transformations
- **Omni** for business intelligence

## Architecture Overview

```
Salesforce    ┐
              ├─→ @dlt_assets ─→ BigQuery Raw Tables ─→ Enhanced Staging ─→ Business Logic ─→ Omni Dashboards
Stripe        ┘     (DLT Hub)        (raw_salesforce/     (stg_customers,    (customer_360,
                                      raw_stripe)          stg_transactions)   metrics_summary)
```

### DLT Data Flow
- **`salesforce_dlt_assets`**: Extracts accounts, contacts, opportunities → `raw_salesforce.*`
- **`stripe_dlt_assets`**: Extracts charges, customers, subscriptions → `raw_stripe.*`
- **Enhanced Staging**: Depends on DLT raw tables for business logic transformations
- **Omni Integration**: Connects to final analytical tables for BI dashboards

## Component-Based Architecture

This demo uses **Dagster Components** defined in `defs.yaml`:

### DLT Components
- `salesforce_extraction`: Automated Salesforce data extraction
- `stripe_extraction`: Automated Stripe payment data extraction

### DBT Components  
- `dbt_transformations`: Automated DBT model execution for staging and marts

## Assets Structure

### 1. DLT Ingestion Assets (`raw_ingestion` group)
**Real DLT Integration (when dagster-dlt is installed):**
- `salesforce_dlt_assets`: Multi-table Salesforce extraction using @dlt_assets
- `stripe_dlt_assets`: Multi-table Stripe extraction using @dlt_assets  

**Demo Fallback Assets (for demonstration purposes):**
- `raw_salesforce/salesforce__accounts`: Simulated Salesforce accounts
- `raw_salesforce/salesforce__contacts`: Simulated Salesforce contacts
- `raw_stripe/stripe__charges`: Simulated Stripe charges
- `raw_stripe/stripe__customers`: Simulated Stripe customers

### 2. Enhanced Business Logic Assets
#### Enhanced Staging (`staging` group)  
- `stg_customers`: Enhanced customer data with validation (depends on Salesforce DLT assets)
- `stg_transactions`: Enhanced transaction data with business rules (depends on Stripe DLT assets)

#### Business Logic (`marts` group)
- `customer_360_view`: Unified customer view with metrics
- `customer_metrics_summary`: Executive-level aggregations

#### Business Intelligence (`bi_layer` group)
- `omni_customer_dashboard`: Executive dashboard refreshed daily
- `omni_transaction_monitor`: Real-time transaction monitoring

## Data Quality Checks

- **Row count validations** on all major tables
- **Revenue data quality** checks for negative values
- **Data freshness** monitoring for timely updates

## Configuration

Key environment variables needed:
- `GOOGLE_APPLICATION_CREDENTIALS`: Path to GCP service account JSON
- `OMNI_API_KEY`: API key for Omni platform access

## DBT Models

Located in `dbt_models/`:
- **Staging models**: Basic cleaning and standardization
- **Marts models**: Business logic and metrics calculation
- **Schema tests**: Data validation and constraints

## Demo Highlights

1. **Real DLT Integration**: Uses `@dlt_assets` for actual Salesforce and Stripe data extraction
2. **Component-Aware**: Automatically switches between real DLT assets and demo fallbacks
3. **Complex Dependencies**: Enhanced staging assets properly depend on DLT ingestion assets
4. **Rich Metadata**: Column documentation and business context on all assets
5. **Data Quality**: Comprehensive asset checks and validation
6. **Modern Stack**: Production-ready integrations with leading tools
7. **Scalable Architecture**: DLT handles multi-table extraction automatically
8. **Configuration-Driven**: Easy to modify data sources via defs.yaml

## Running the Demo

```bash
# Validate definitions
uv run dg check defs

# Launch Dagster UI  
uv run dg dev

# View asset lineage and execute pipeline
```