-- All results cover calendar year 2025 or closing stock on 31 December.

-- Q01 | Sales and gross profit overview
select count(*) as Total_Orders, sum(requested_qty) as Total_Requested_Qty, sum(fulfilled_qty) as Total_Fulfilled_Qty, sum(revenue) as Total_Revenue, sum(gross_profit) as Total_Gross_Profit, round(sum(gross_profit)/nullif(sum(revenue),0) * 100,2) as Gross_Profit_Margin  from v_sales where status <> 'Cancelled';

-- Q02 | Monthly revenue and profit
select monthname(order_date) as Month_name, month(order_date) as Month, year(order_date) as year, round(sum(revenue),2)as Total_Revenue, round(sum(gross_profit),2) as Total_Gross_Profit, sum(fulfilled_qty) as Total_Fulfilled_Qty from v_sales where status <> 'Cancelled' group by Year,Month,Month_name order by Year,Month;

-- Q03 | Category performance
select category as Product_Category,sum(fulfilled_qty) as Total_Fulfilled_Qty, sum(revenue) as Total_Revenue, sum(gross_profit) as Total_Gross_Profit, round(sum(gross_profit)/nullif(sum(revenue),0) * 100,2) as Gross_Profit_Margin from v_sales group by Product_Category order by Total_Revenue desc;

-- Q04 | Ten highest revenue products
select product_id, product_name, category, sum(fulfilled_qty) as Total_fulfilled_qty, sum(revenue) as Total_Revenue from v_sales where status <> 'Cancelled' group by category,product_id,product_name order by Total_Revenue desc limit 10;

-- Q05 | Order line status distribution
select status as Order_status, count(*) as Total_Orders,sum(requested_qty) as Total_Requested, sum(fulfilled_qty) as Total_fulfilled_qty from v_sales group by Order_status order by Total_Orders desc;

-- Q06 | Demand fill rates by warehouse
select warehouse_name, sum(requested_qty) as Total_Requested_qty, sum(fulfilled_qty) as Total_fulfilled_qty, sum(requested_qty) - sum(fulfilled_qty) as Total_unfulfilled_qty, round((sum(fulfilled_qty)/nullif(sum(requested_qty),0))*100,2) as Fill_rate from v_sales where status <> 'Cancelled' group by warehouse_name order by Fill_rate;

-- Q07 | Actual stockouts and at-risk inventory
select  w.warehouse_name, p.product_name, i.closing_qty, p.reorder_point, i.inbound_qty, (case when i.closing_qty = 0 then 'Stockout' when i.closing_qty > 0 and i.closing_qty < p.reorder_point then 'Below Reorder Point' when i.closing_qty >= p.reorder_point then 'Adequate' end)  as Stock_status from v_inventory i join products p on p.product_id = i.product_id join warehouses w on w.warehouse_id = i.warehouse_id where i.closing_qty < p.reorder_point order by i.closing_qty;

-- Q08 | Replenishment suggestion accounting for open purchases
with w_Inventory_position as (select product_id, warehouse_id, closing_qty, inbound_qty, closing_qty + inbound_qty as Inventory_position from v_inventory) select i.product_id, i.warehouse_id, p.product_name, w.warehouse_name, p.reorder_point, i.closing_qty, i.inbound_qty, i.Inventory_position, (2 * p.reorder_point) - i.Inventory_position as Suggested_order_qty from w_Inventory_position i join products p on p.product_id = i.product_id join warehouses w on w.warehouse_id = i.warehouse_id where i.Inventory_position < p.reorder_point order by Suggested_order_qty desc;

-- Q09 | Warehouse stock value and unit capacity utilization
select w.warehouse_name, i.warehouse_id,sum(i.closing_qty) as Total_closing_stock_qty, w.capacity_units as Warehouse_capacity, round((sum(i.closing_qty)/nullif(w.capacity_units,0))*100,2) as Capacity_utilization_percentage, round(sum(i.closing_qty*p.unit_cost),2) as Total_inventory_value from v_inventory i join warehouses w on w.warehouse_id = i.warehouse_id join products p on p.product_id = i.product_id group by w.warehouse_id, w.capacity_units, w.warehouse_name order by Capacity_utilization_percentage desc;

-- Q10 | Supplier reliability based on received purchase lines
with received_purchase_orders as(select supplier_id,count(*) as Total_received_orders,count(case when received_date <= expected_date then purchase_id end) as OnTime_delivery, count(case when received_date > expected_date then purchase_id end) as Delayed_delivery from purchase_orders where status = 'Received' group by supplier_id) select s.supplier_id, s.supplier_name, r.Total_received_orders, r.Delayed_delivery as Total_delayed_purchase_orders, round((r.OnTime_delivery/nullif(r.Total_received_orders,0))*100,2) as OnTime_delivery_percentage from received_purchase_orders r join suppliers s on s.supplier_id = r.supplier_id where r.Total_received_orders >= 10 order by OnTime_delivery_percentage;

-- Q11 | Open purchase orders past their promised dates
select o.purchase_id, s.supplier_name, p.product_name, w.warehouse_name, o.quantity as Ordered_qty, o.expected_date from purchase_orders o join suppliers s on s.supplier_id = o.supplier_id join warehouses w on w.warehouse_id = o.warehouse_id join products p on p.product_id = o.product_id where o.expected_date <= '2025-12-31' and o.status = 'Open' order by o.expected_date;

-- Q12 | Customer delivery performance by warehouse (delivered lines only)
with warehouse_performance as (select warehouse_id, warehouse_name, count(*) as Total_delivered_orders, count(case when delivered_date <= promised_date then sale_id end) as Total_OnTime_deliveries, count(case when delivered_date > promised_date then sale_id end) as Total_delayed_deliveries from v_sales where delivered_date is not null group by warehouse_id, warehouse_name) select *, round((Total_OnTime_deliveries/nullif(Total_delivered_orders,0))*100,2) as OnTime_delivery_percentage from warehouse_performance order by OnTime_delivery_percentage;

-- Q13 | Customer-city revenue and spending
with city_revenue as(select customer_city, count(distinct customer_id) as Total_unique_customers, count(sale_id) as Total_successful_sales, round(sum(revenue),2) as Total_revenue from v_sales where fulfilled_qty > 0 group by customer_city) select *, round(Total_revenue/nullif(Total_unique_customers,0),2) as Average_revenue_per_customer from city_revenue  order by Total_revenue desc;

-- Q14 | Best product within each category using a window function
with product_total as ( select category, product_id, product_name, round(sum(revenue),2) as Total_revenue, dense_rank() over (partition by category order by sum(revenue) desc) as sales_rank from v_sales group by category,product_id, product_name) select * from product_total where sales_rank = 1 order by category;

-- Q15 | Products selling below average units within their category
with w_total_units_sold as( select product_id,sum(fulfilled_qty) as Total_units_sold from sales_orders group by product_id), w_category_avg as( select p.category, p.product_id, p.product_name, coalesce(t.Total_units_sold,0) as Total_units_sold, avg(coalesce(t.Total_units_sold,0)) over(partition by p.category) as Category_avg from w_total_units_sold t right join products p on p.product_id = t.product_id) select c.category, c.product_id, c.product_name, c.Total_units_sold, round(c.Category_avg,2) from w_category_avg c where c.Total_units_sold < c.Category_avg order by Total_units_sold;

-- Q16 | Approximate unfulfilled revenue opportunity (not guaranteed lost revenue)
with total_unfulfilled as (select category,sum(requested_qty - fulfilled_qty) as Tot_unfulfilled_qty, sum((requested_qty - fulfilled_qty)*unit_price) as Potential_revenue from v_sales where status <> 'Cancelled' group by category) select category, Tot_unfulfilled_qty, round(Potential_revenue,2) as Potential_revenue from total_unfulfilled where Tot_unfulfilled_qty <> 0 order by Potential_revenue desc;

-- Q17 | Inventory turnover estimate using the average of opening and closing values
with open_close_inventory as(select sum(i.opening_qty * p.unit_cost) as Total_opening_inventory, sum(i.closing_qty * p.unit_cost) as Total_closing_inventory from v_inventory i join products p on p.product_id = i.product_id), Total_cogs as (select  round(sum(cost_of_goods),2) as Total_cogs from v_sales) select Total_opening_inventory, Total_closing_inventory, Total_cogs, round(Total_cogs/nullif((Total_opening_inventory+Total_closing_inventory)/2,0),2) as Turnover_ratio from open_close_inventory cross join Total_cogs;