from pathlib import Path
import dagster as dg
from .defs.assets import (
    # DLT ingestion assets (either real DLT assets or demo fallbacks)
    salesforce_dlt_assets,
    stripe_dlt_assets,
    salesforce__accounts,
    salesforce__contacts,
    stripe__charges,
    stripe__customers,
    # Enhanced staging and business logic assets
    stg_customers,
    stg_transactions,
    customer_360_view,
    customer_metrics_summary,
    omni_customer_dashboard,
    omni_transaction_monitor,
    # Asset checks
    check_customer_row_count,
    check_transaction_row_count,
    check_customer_360_row_count,
    check_revenue_data_quality,
    check_data_freshness,
    DLT_AVAILABLE
)


def defs():
    # Collect all assets based on whether DLT is available
    all_assets = []
    
    if DLT_AVAILABLE:
        # Use actual DLT assets (filter out None values)
        dlt_assets = [salesforce_dlt_assets, stripe_dlt_assets]
        all_assets.extend([asset for asset in dlt_assets if asset is not None])
    else:
        # Use demo fallback assets (filter out None values)
        fallback_assets = [salesforce__accounts, salesforce__contacts, stripe__charges, stripe__customers]
        all_assets.extend([asset for asset in fallback_assets if asset is not None])
    
    # Add enhanced business logic assets
    all_assets.extend([
        stg_customers,
        stg_transactions,
        customer_360_view,
        customer_metrics_summary,
        omni_customer_dashboard,
        omni_transaction_monitor,
    ])
    
    # Asset checks
    all_checks = [
        check_customer_row_count,
        check_transaction_row_count,
        check_customer_360_row_count,
        check_revenue_data_quality,
        check_data_freshness,
    ]
    
    return dg.Definitions(
        assets=all_assets,
        asset_checks=all_checks,
    )
