# Data Quality Report — Retail Sales Dataset

This report documents the data quality issues identified in the raw dataset (`raw_retail_sales_data.csv`, sourced from Kaggle), how each was resolved in Power Query, and the resulting impact. It's included alongside the README as a standalone reference for the full cleaning audit trail.

**Raw dataset size:** 1,530 rows × 14 columns

---

## Summary Table

| Issue | Column(s) Affected | Rows/Values Affected | Resolution |
|---|---|---|---|
| Missing values | OrderDate | 34 nulls | Rows with invalid/missing dates filtered or corrected during type conversion |
| Missing values | UnitPrice | 48 nulls | Handled via Replace Errors / filtering |
| Missing values | ShippingCost | 68 nulls | Handled via Replace Errors / filtering |
| Missing values | CustomerAge | 38 nulls | Handled via Replace Errors / filtering |
| Missing values | Email | 84 nulls | Left as-is (non-critical to analysis) |
| Missing values | OrderID, CustomerName, Region, Country, Category, Product, Quantity, Discount, PaymentMethod | 5 nulls each (likely fully blank rows) | Removed via Filtered Rows |
| Exact duplicate rows | All columns | 29 rows | Removed via Remove Duplicates |
| Inconsistent category text | Category | 28 raw text variants (e.g. `Bookss`, `Home&Kitchen`, `Home and Kitchen`, `ELECTRONICS`, `Electroncis`, `electronics`) collapsing into 7 real categories | Standardized via Trim, Clean, Capitalize Each Word, and manual text replacement for typos |
| Inconsistent region text | Region | 21 raw text variants (e.g. `NORTH`, `north`, `North `, `Nort`, `Sout`, `Wets`, `Centeral`) collapsing into 5 real regions | Standardized via Trim, Clean, Capitalize Each Word, and manual replacement for typos |
| Inconsistent payment method text | PaymentMethod | 18 raw text variants (e.g. `CC`, `Pay Pal`, `PAYPAL`, `Credit_Card`, `COD`, `cash on delivery`) collapsing into a handful of standard methods | Standardized casing and format via text transformations |
| Mixed date formats | OrderDate | 5 distinct formats mixed throughout the column (~276–319 rows per format: `YYYY/MM/DD`, `YYYY-MM-DD`, `MM/DD/YYYY`, `DD-Mon-YYYY`, `MM-DD-YYYY`) | Parsed each format pattern individually and converted to a single consistent Date type — this was the most time-consuming part of the cleaning process |
| Currency symbols in numeric field | UnitPrice | 70 values with `$` prefix mixed with plain numeric values | Removed symbol and converted column to decimal number type |
| Negative values in a quantity field | Quantity | 26 negative values | Corrected using Absolute Value |

---

## Notes on Approach

- **Text standardization** (Category, Region, PaymentMethod) was handled with a combination of `Trim`, `Clean`, and `Capitalize Each Word`, followed by manual find-and-replace for outright typos (e.g. `Nort` → `North`, `Wets` → `West`, `Electroncis` → `Electronics`) that capitalization alone couldn't fix.
- **Date parsing** required the most care: since ~5 different formats were mixed within the same column, a single automatic "Change Type" pass would have misread many rows (e.g. reading `05-28-2024` as day-first). Each format pattern was identified and parsed separately before being unified into one date type.
- **Nulls** were handled differently depending on relevance: rows missing core transactional fields (OrderID, Quantity, Category, etc.) were filtered out since they can't be reliably analyzed, while less critical fields like Email were left blank rather than dropping otherwise-valid rows.
- **Duplicates** were removed using an exact full-row match, so no partial/fuzzy duplicates were assumed — a more conservative approach to avoid accidentally removing legitimate repeat orders.

---

## Why This Matters
This dataset was intentionally messy to reflect the kind of real-world data quality issues an analyst encounters outside of clean, pre-processed sample data. Documenting the issues and resolutions this way is meant to show the systematic thinking behind the cleaning process, not just the end result.
