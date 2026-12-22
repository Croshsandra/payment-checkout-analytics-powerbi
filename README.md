# Payment Checkout Analytics (Power BI)

I analyzed 742 raw e-commerce checkout records to see how customers pay, which payment gateways handle the most volume, and where checkouts drop off.

![Dashboard Preview](Screenshot%202026-12-22%20123124.png)

## What I Did
- **Cleaned the data (SQL & Power Query):** Standardized missing values (`-`, `unknown`, `N/A`), fixed text casing, and filtered out 31 test and duplicate rows using `is_excluded_or_dup = 0` so the report only reflects 711 valid checkouts.
- **Built the dashboard (Power BI & DAX):** Created a custom `Funnel_Stages` table and `Funnel_Count` measure alongside visuals for payment methods, gateway load, and yearly trends.

## What I Found
- **A logging mismatch worth checking:** My funnel showed **618 Captured Payments** vs. **593 Gateway Approved**—a 25-transaction gap that points to a logging issue worth reviewing with engineering.
- **Cards drive most of the volume:** Credit cards ($107.24K) and debit cards ($72.77K) make up about 59% of captured payments, followed by PayPal ($51.18K).
- **Stripe carries the load:** Stripe leads all gateways at roughly $95K captured, ahead of Braintree, Adyen, and PayPal Express.
- **Rebound after 2023:** Captured volume dipped in 2023 and recovered steadily through 2025.
- **Currency note:** The raw totals mix multiple currencies without FX conversion, so I flagged that instead of presenting them as a single currency.

## Files
- `payment_checkout_dashboard.pbix` — full Power BI report, data model, DAX measures, and visuals
- `clean_payment_checkout_pq.csv` — cleaned dataset exported from Power Query
- `schema_and_cleaning_notes.sql` — exported table structure (`clean_payment_checkout`)

*Note: My original SQL cleaning queries were run in Workbench without being saved as a `.sql` file, so this repo includes the exported table structure (`clean_payment_checkout`) alongside the cleaned CSV and Power BI report.*
## Contact
- **Email:** Chikeluesandra@gmail.com
- **LinkedIn:** [Chikelue (Ugochi) Sandra](www.linkedin.com/in/chikelue-sandra-383112375)
