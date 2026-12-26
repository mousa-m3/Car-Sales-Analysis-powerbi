# DAX measures

All measures are in the `Sales` table. `Date` is a separate table marked as the date table and linked to `Sales[Date]`.

| Measure | DAX | Meaning |
|---|---|---|
| Total Revenue | `SUM(Sales[Price])` | Money from all cars sold |
| Cars Sold | `COUNTROWS(Sales)` | One row is one car |
| Avg Price | `DIVIDE([Total Revenue], [Cars Sold])` | Average price per car |
| Avg Customer Income | `AVERAGE(Sales[Annual Income])` | Ignores the blanked placeholder incomes |
| Revenue LY | `CALCULATE([Total Revenue], SAMEPERIODLASTYEAR('Date'[Date]))` | Revenue one year earlier |
| Cars Sold LY | `CALCULATE([Cars Sold], SAMEPERIODLASTYEAR('Date'[Date]))` | Cars sold one year earlier |
| Cars Sold YoY % | `DIVIDE([Cars Sold] - [Cars Sold LY], [Cars Sold LY])` | Volume growth |
| Revenue Share % | `DIVIDE([Total Revenue], CALCULATE([Total Revenue], ALLSELECTED(Sales)))` | Share of the total shown |
| Female Buyers % | `DIVIDE(CALCULATE([Cars Sold], Sales[Gender] = "Female"), [Cars Sold])` | Share of cars bought by women |

`Revenue YoY %` compares the latest selected year with the year before.
