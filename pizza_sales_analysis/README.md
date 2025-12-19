# 🍕 Pizza Sales Analytics — SQL Project

**Author:** Akshat Goyal  
**Tools:** SQL (MySQL), window functions, aggregations, CTEs  
**Dataset:** Pizza store transactional dataset (orders, order_details, pizzas, pizza_types)  
**Data snapshot (from analysis):** **21,350 orders**, **₹817,860.05 total revenue**

---

## 1. Project Summary
This project analyzes a pizza company's sales transactions to answer business questions about product performance, demand patterns, and operational efficiency. The goal is to convert SQL queries and aggregated results into **actionable recommendations** that stakeholders (ops, marketing, menu owners) can implement to increase revenue, improve throughput, and optimize costs.

The complete SQL queries used for this analysis are available in  
`queries/data_exploration.sql`, where each query is well-formatted and commented to clearly show the logic and resulting insights.

Key focuses:
- Product performance (pizza types & sizes)
- Temporal demand (hour of day, weekday)
- Revenue contribution (by pizza & category)
- Operational recommendations (staffing, inventory, promotions)

---

## 2. Key Metrics (executive snapshot)
- **Total orders:** `21,350`  
- **Total revenue:** `₹817,860.05`  
- **Top pizza sizes (by items sold):**
  - **L** — 18,956 orders — **38.24%** of items — Revenue: `₹375,319` (**45.89%** of sales)  
  - **M** — 15,635 orders — **31.54%** — Revenue: `₹249,382` (**30.49%**)  
  - **S** — 14,403 orders — **29.05%** — Revenue: `₹178,077` (**21.77%**)  
  - **XL** — 552 orders — **1.11%** — Revenue: `₹14,076` (**1.72%**)  
  - **XXL** — 28 orders — **0.06%** — Revenue: `₹1,007` (**0.12%**)  
- **Weekday order distribution (by orders):**
  - Friday — 3,538 (16.57%) — Revenue `₹136,073.90` (16.64%)  
  - Thursday — 3,239 (15.17%) — Revenue `₹123,528.50` (15.10%)  
  - Saturday — 3,158 (14.79%) — Revenue `₹123,182.40` (15.06%)  
  - Wednesday — 3,024 (14.16%) — Revenue `₹114,408.40` (13.99%)  
  - Tuesday — 2,973 (13.93%) — Revenue `₹114,133.80` (13.96%)  
  - Monday — 2,794 (13.09%) — Revenue `₹107,329.55` (13.12%)  
  - Sunday — 2,624 (12.29%) — Revenue `₹99,203.50` (12.13%)  
- **Category revenue share:** Classic ≈ 26.91%, Supreme ≈ 25.46%, Chicken ≈ 23.96%, Veggie ≈ 23.68%  
- **Top pizzas by revenue:** Thai Chicken (`₹43,434.25`), Barbecue Chicken (`₹42,768.00`), California Chicken (`₹41,409.50`)  
- **Cumulative revenue shows steady daily growth** (example: from `2015-01-01` cumulative `₹2,713.85` and increasing daily)

> _Note:_ "order_count" is used here to mean **items sold** (sum of quantities in `order_details`). Where order-level counts were required, `COUNT(DISTINCT order_id)` was used.

---

## 3. Business Insights (what the data tells us)
### A. Product & Pricing
- **Large (L) pizzas dominate both orders and revenue.** They represent the largest share of items sold and generate disproportionate revenue (~46%).  
- **Chicken & Classic categories are the highest contributors** to revenue — together they account for the largest share of sales.  
- A **small set of pizza SKUs** (top ~5) contribute a large share of overall revenue (Pareto-like).

**Implication:** Focused promotions and price/packaging tests on the top SKUs and Large size will influence average order value (AOV) the most.

### B. Demand & Operations
- **Peak hours** are lunch (12:00–14:00) and dinner (18:00–20:00).  
- **Friday and other weekdays (Thu–Sat)** show higher order volumes; Sunday has the lowest share of orders in this dataset.  
- **XXL and XL have negligible demand**; carrying large inventory/packaging for these may be wasteful.

**Implication:** Optimize staffing and prep schedules for peak windows. Reduce inventory for low-demand sizes, and consider re-pricing or removing underperforming SKUs after testing.

### C. Revenue Stability & Growth
- Cumulative revenue shows steady, consistent growth indicating stable demand rather than highly volatile spikes — a good baseline for controlled experiments (promotions, pricing tests).

**Implication:** Run small A/B experiments (pricing, bundles) with clear metrics because baseline demand is stable enough to detect changes.

---

## 4. Recommended Actions (prioritized)
### Priority — High (immediate experiments / ops)
1. **Staffing & scheduling:** Increase kitchen & delivery capacity during 12–14 and 18–20. Use historical hourly data to create rotas that reduce max wait time.  
2. **Promote top Chicken & Classic pizzas:** Use combo deals (e.g., Thai Chicken + sides) targeted for lunch/dinner to raise AOV.  
3. **Optimize Large pizza supply chain:** Bulk cheese and box procurement aligned to Large-size demand to reduce cost-per-unit.

### Priority — Medium (2–6 weeks)
1. **Remove or re-price XXL; consider limiting XL offerings:** Test a "by-request" availability for XXL to eliminate waste.  
2. **Introduce mid-week promotions:** Since Friday–Saturday are naturally strong, run Monday–Wednesday targeted discounts (e.g., meal-for-one combos) to smooth demand.  
3. **Bundle cross-sell experiments:** Offer small incentives to add sides/drinks for customers ordering S or M sizes to increase AOV.

### Priority — Low / Strategic
1. **Loyalty & retention tracking:** If customer IDs are available, track repeat purchase rate and design loyalty offers for frequent purchasers.  
2. **Forecasting & capacity planning:** Build short-term demand forecasts (time-series) to plan inventory & temporary staff for expected peaks (holidays/events).

---
