#!/usr/bin/env bash
# Loads all SQL pilot datasets into BigQuery.
# Usage:  ./load_data.sh YOUR_PROJECT_ID [LOCATION]      (LOCATION defaults to US)
# Run it from the folder that contains the "data" folder (for example in Google Cloud Shell).
set -euo pipefail
PROJECT="${1:?Usage: ./load_data.sh YOUR_PROJECT_ID [LOCATION]}"
LOC="${2:-US}"

load() {  # dataset table schema
  echo "Loading $1.$2 ..."
  bq --project_id="$PROJECT" --location="$LOC" load --source_format=CSV --skip_leading_rows=1 --replace "$1.$2" "data/$1/$2.csv" "$3"
}

echo "== Dataset bank_solo"
bq --project_id="$PROJECT" --location="$LOC" mk --dataset "$PROJECT:bank_solo" 2>/dev/null || echo "(dataset bank_solo already exists)"
load bank_solo accounts "account_id:INT64,customer_id:INT64,account_type:STRING,open_date:DATE,status:STRING,branch_id:INT64"
load bank_solo branches "branch_id:INT64,branch_name:STRING,city:STRING"
load bank_solo customers "customer_id:INT64,full_name:STRING,dob:DATE,city:STRING,kyc_status:STRING,joined_date:DATE,referred_by:INT64"
load bank_solo loan_payments "payment_id:INT64,loan_id:INT64,due_date:DATE,paid_date:DATE,amount_due:FLOAT64,amount_paid:FLOAT64"
load bank_solo loans "loan_id:INT64,customer_id:INT64,loan_type:STRING,principal:INT64,annual_rate:FLOAT64,start_date:DATE,term_months:INT64,status:STRING"
load bank_solo transactions "txn_id:INT64,account_id:INT64,txn_date:DATE,txn_type:STRING,channel:STRING,amount:FLOAT64,merchant_category:STRING"

echo "== Dataset hr_guided"
bq --project_id="$PROJECT" --location="$LOC" mk --dataset "$PROJECT:hr_guided" 2>/dev/null || echo "(dataset hr_guided already exists)"
load hr_guided departments "dept_id:INT64,dept_name:STRING,location:STRING,annual_budget:INT64"
load hr_guided employees "emp_id:INT64,first_name:STRING,last_name:STRING,email:STRING,hire_date:DATE,job_id:INT64,dept_id:INT64,manager_id:INT64,salary:INT64,bonus_pct:FLOAT64,status:STRING,resign_date:DATE,city:STRING"
load hr_guided jobs "job_id:INT64,job_title:STRING,min_salary:INT64,max_salary:INT64"
load hr_guided leave_requests "leave_id:INT64,emp_id:INT64,leave_type:STRING,start_date:DATE,end_date:DATE,status:STRING"
load hr_guided performance_reviews "review_id:INT64,emp_id:INT64,review_year:INT64,rating:INT64,reviewer_id:INT64"

echo "== Dataset logistics_guided"
bq --project_id="$PROJECT" --location="$LOC" mk --dataset "$PROJECT:logistics_guided" 2>/dev/null || echo "(dataset logistics_guided already exists)"
load logistics_guided carriers "carrier_id:INT64,carrier_name:STRING,mode:STRING"
load logistics_guided customers "customer_id:INT64,customer_name:STRING,city:STRING,region:STRING,segment:STRING"
load logistics_guided finance_control "month:STRING,booked_freight:FLOAT64"
load logistics_guided shipment_events "event_id:INT64,shipment_id:INT64,event_ts:TIMESTAMP,event_type:STRING,location:STRING"
load logistics_guided shipments "shipment_id:INT64,customer_id:INT64,origin_wh:INT64,carrier_id:INT64,ship_date:DATE,promised_date:DATE,delivered_date:DATE,weight_kg:FLOAT64,freight_cost:FLOAT64,status:STRING,dest_city:STRING"
load logistics_guided warehouses "wh_id:INT64,wh_name:STRING,city:STRING,region:STRING"

echo "== Dataset shop_solo"
bq --project_id="$PROJECT" --location="$LOC" mk --dataset "$PROJECT:shop_solo" 2>/dev/null || echo "(dataset shop_solo already exists)"
load shop_solo customers "customer_id:INT64,customer_name:STRING,email:STRING,country:STRING,signup_date:DATE,acquisition_channel:STRING"
load shop_solo funnel_events "event_id:INT64,session_id:INT64,event_type:STRING,event_ts:TIMESTAMP"
load shop_solo marketing_spend "spend_date:DATE,channel:STRING,spend:FLOAT64"
load shop_solo order_items "order_item_id:INT64,order_id:INT64,product_id:INT64,qty:INT64,unit_price:FLOAT64,discount:FLOAT64"
load shop_solo orders "order_id:INT64,customer_id:INT64,order_date:DATE,status:STRING,coupon_code:STRING"
load shop_solo products "product_id:INT64,product_name:STRING,category:STRING,price:FLOAT64,cost:FLOAT64"
load shop_solo web_sessions "session_id:INT64,customer_id:INT64,session_date:DATE,source:STRING,medium:STRING,campaign:STRING,device:STRING"

echo "== Dataset supply_stretch"
bq --project_id="$PROJECT" --location="$LOC" mk --dataset "$PROJECT:supply_stretch" 2>/dev/null || echo "(dataset supply_stretch already exists)"
load supply_stretch bom "parent_part_id:INT64,child_part_id:INT64,qty_per:INT64"
load supply_stretch inventory_daily "snapshot_date:DATE,wh_id:INT64,product_id:INT64,on_hand:INT64"
load supply_stretch parts "part_id:INT64,part_name:STRING,unit_cost:INT64,is_raw:INT64"
load supply_stretch products "product_id:INT64,product_name:STRING,supplier_id:INT64,unit_cost:FLOAT64,lead_time_days:INT64"
load supply_stretch purchase_orders "po_id:INT64,supplier_id:INT64,product_id:INT64,order_date:DATE,promised_date:DATE,received_date:DATE,qty_ordered:INT64,qty_received:INT64"
load supply_stretch sales_daily "sale_date:DATE,wh_id:INT64,product_id:INT64,units_sold:INT64"
load supply_stretch suppliers "supplier_id:INT64,supplier_name:STRING,country:STRING"
load supply_stretch warehouses "wh_id:INT64,wh_name:STRING"

echo "Done. Now run check_counts.sql in the BigQuery editor and compare with the Setup Guide."
