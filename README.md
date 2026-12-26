# Car Sales Analysis (US) with Power BI

An interactive Power BI report on 23,906 car sales from 2022 and 2023. It covers what happened, what is likely to happen next, and what the dealers could do about it.

![Descriptive page](images/descriptive.png)

## Key results

- Revenue grew 23.6%, from $300.3M in 2022 to $371.2M in 2023. The growth came from selling more cars, while the average price stayed near $28K.
- Q4 brings in 37% of yearly revenue. January and February are the weakest months.
- SUVs and hatchbacks make up half of all revenue.
- Austin is the biggest dealer region, with 17.5% of revenue.
- The forecast for January to June 2024 is $170.8M, with a 95% range of $140.1M to $201.6M.

## Report pages

| Page | What it shows |
|---|---|
| Home | Buttons to every page |
| Descriptive | KPIs, monthly trend, body styles, brands and regions, with four slicers |
| Predictive | Six month revenue forecast with a 95% confidence band |
| Prescriptive | Three recommendations, each with its evidence chart |
| Conclusion | Summary of the findings |

### Predictive
![Predictive page](images/predictive.png)

### Prescriptive
![Prescriptive page](images/prescriptive.png)

## How it was built

1. **Cleaning in Power Query.** Parsed the text dates, fixed broken Engine and brand labels, blanked a placeholder income of 13,500 found in 22% of rows, and removed the customer name and phone columns. See [the steps](power-query/cleaning-steps.m).
2. **Data model.** A Sales table linked to a separate Date table.
3. **DAX measures.** Revenue, cars sold, average price, growth and share. See [the measures](docs/dax-measures.md).
4. **Forecast.** Power BI's built-in forecast on 24 monthly points, with a 12 month seasonality.
5. **Design.** A custom blue, red and black [theme](theme/CarSales-BlueRedBlack-Theme.json).

## Data

[Car Sales Report](https://www.kaggle.com/datasets/missionjee/car-sales-report) on Kaggle, by Vasu_Avasthi (missionjee), Apache 2.0 licence. The raw CSV is not included here because it has customer name and phone columns.

## Limitations

- Two years of data means the forecast learns the yearly pattern from only two cycles.
- The dataset's original source is not documented, so the results are a learning exercise and not facts about the US car market.
- There is no cost or profit data, so the recommendations are about revenue only.
- The impact figures on the Prescriptive page are rough estimates.

## About

Published by Mousa Ghanam. This was a project for the Business Intelligence course.


