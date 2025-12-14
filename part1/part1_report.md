# DA Assignment - 2  
**Team No: 39**  
- Revanth(2022101049)
- Keshav(2022101123)



## Part - 1

### Star Schema Design

<span style="font-size:1.2em">

**Fact Table: `Sales`**
</span>

- Purpose: The `Sales` table is the main part of the schema, representing the core business process of selling items. Each row corresponds to a single item from an order, providing the most granular level of analysis.
- Measures: The chosen measures include `quantity`, `list_price`, `discount`, and the `total_sale_amt`. These measures are essential in order to answer any questions related to sales or volume.


<span style="font-size:1.2em">

**Dimension Table**
</span>

1. ***Date dimension***: 
- Purpose: A dedicated `Date` dimension is essential for time-series analysis. Instead of calculating date parts (`year`, `quarter`, `month`) in every query, we calculate them prior and store them here. This simplifies time-based queries and enables easy `drill-down` from `year` to quarter to `month`


2. ***Product dimension***: 
- Purpose: This dimension provides the `what` context. It was created by denormalizing products, brands, and categories. By adding this dimensiion it significantly simplifies queries about product performance, as required by questions on `category` revenue and `brand` performance.

3. ***Customer dimension***: 
- Purpose: This dimension provides the `who` context. This is essentially important to answer analytical questions related to customers. The attributes chosen are the attributes present in the `customers` in the `raw data`. 
4. ***Staff dimension***: 
- Purpose: This is yet another dimension that provides the `who` context but in a differnt view. This is necessary to answer questions related to staff performance. 
5. ***Store dimension***:  
- Purpose: This dimension provides the `where` context. This is necessary to study the store performance. 



<span style="font-size:1.2em">

**Data Excluded**
</span>

- The `stocks.csv` table was intentionally dropped from the Star Schema design. The analytical questions in the assignment were mainly foccussed on sales performance. The stocks table consists of inventory data, which is relevant for supply chain but not for sales performance. So it is removed in order to remove the unnecessary complexity that doesnt aide in the analysis.

---

### ER-Diagram
![Star Schema ER Diagram](../images/ER.png)


### ETL
**Refer the python notebook: q1.ipynb**
- Extraction: The process began by loading raw data from the csv files into DuckDB, creating the set of initial staging tables.
- Transformation & Loading:
    
    1. *Schema Creation*: A new star schema design was defined and created, with Dimension tables (`Date`, `Product`, `Customer`, `Store`, `Staff`) and the Fact table (`Sales`). 
    2. *Dimension Loading*: First the dimension tables are populated by transforming the initial raw data available according to the schema designed. A key transformation was the creation of Product dimension, which denormalised the data by joining products, brands and categories since in the Star Schema the dimension tables arent normalised unlike Starflake schema.
    3. *Fact Table Loading*: The Sales fact table was loaded by joining the transactional order_items and orders table with the newly created dimensional tables. It contains the single item of an order, keys of each dimension table and the measures.
    4. *Cleanup*: Once all the tables as described in the schema are loaded we no longer need the raw data, so the nine staging tabels are dropped to finalise the data warehouse. leaving only the clean and analysis-ready schema.



### SQL Queries: 
Each query and the corresponding result is present in the notebook submitted. The sql queries are also saved in `sql` folder and the corresponding outputs are saved in `query_outputs` folder.

### Report:
1. ***Business Performace over Time***: 
- Yearly Performance: The business saw impressive growth with the total revenue increasing from `$2.42M` in `2016` to `$3.44` in `2017` but sharply fell to `$1.81` in `2018`. This is something the company has to examine and find the cause for this decline.

- Year 2018 Irregualar Sales: The `2018` performance is highly unusual. There was a massive spike in the revenue that occured in `Q2` (specifically April sale of `$818K`), followed by a near collapse in sales for rest of the year. Revenue in `Q3` and `Q4` was negligible compared to previous years. This pattern suggests a major business disruption, a significant strategic shift that needs to be thoroughly understood.

- Seasonal Sale Trends: In the stable years of `2016` and `2017`, a clear seasonal trend was observed. Sales consistently peaked in the `Q2` and `Q3`, with the highest-grossing months being September (2016) and June (2017). This shows that spring and summer are the most critical months for sales, offering a predictable window for makerting and promotional campaingns. 


2. ***Product Performance***: 
- Product Category: The product category is led by Mountain Bikes (`$2.7M`) and Road Bikes (`$1.66M`) in revenue respectively. Together they account for `57%` of the total revenue, this establishes them as the core of the business.

- Best Selling Products: Drilling down from categories to products, reveals specific best sellers, that are massive revenue drivers. The `Trek Slash 8 27.5 - 2016`  stands out of `59` products of `Mountain Bike` category. It also accounts for `$555k` out of `$2.7M `revenue generated by Mountain Bikes. This highlights the stoking and promoting the proven best sellers.

- Brand Dominance: The `Trek` is the best selling brand, generating approximately `$4.6M` out of `$7.69M` i.e (58%) in total sales across all categories. The analysis confirms that “Trek dominates sales in the Mountain Bikes category,” bringing in over $1.84M. Not onlt the` Mountain Bikes`, it is also the leader in the `Road Bikes` and `Electric Bikes` segments. If we look at yet another category, `Cruisers Bikes` total sales is `$995K`, of which `Electra` Brand has $695K,which is the clear favourite. Surly leads in the `Cyclocross Bicycles` category.



3. ***Store Performance***: 
- The three stores show vastly different sales performance. `Baldwin Bikes` has the highest sales, acting as the flagship location with over `$5.21M` in `total sales`. This is more than `triple` the revenue of the next best store, Santa Cruz Bikes (`$1.60M`). Baldwin Bikes leads sales in every major product category, particularly Mountain Bikes.
- Its not only the brand,category and product, even the location also plays a major role in the sales performance. Baldwin is located in NY, which may be more densely populated with a higher customer base or higher income comapared to Rowlett, TX or Santa Cruz, CA.




4. ***Staff and Customer Insights***:
- Staff Performance: Prevously we have the store performance, the success of a store is  dependent on the salesperson as much as the location. `Marcelene Boyer` at `Baldwin Bikes` is the leading sales associate, single handedly generating over `$2.62M` in revenue which is `34%` of the `total sales`. This contribution is larger than the entire sales of the other two stores combined, identifying her as a critical asset in the business. Such staff should be given regular appraisals and promotions in order to motivate the other staff in the same store and even staff of other stores. 

- Valuable Customers: The analysis identified top 5 customers by the total purchase amount. Highest purchase amount is by Sharyn Hopkins (`$34K`) and followed by Pamelia Newman (`$33.6K`), represents a core base of high-value customers. Their consistent spending makes them ideal candidates for a customer loyalty program or targeted marketing efforts to ensure retention.


----

### Summary
This analysis of `$7.69M`  in sales from `2016-2018` reveals that the company's success is highly concentrated, relying on a few key pillars. The business is driven by the dominance of the Trek brand (`58% of sales`), particularly within the top-performing Mountain Bike category.

Geographically, performance is overwhelmingly centered on the flagship Baldwin Bikes store in New York, which, mainly due to salesperson Marcelene Boyer, generated a majority of the company's total revenue.

However, a critical concern that emerged is the unexplained and severe collapse in sales during the latter half of `2018`. Therefore, the primary recommendation is to reinforce the proven strengths—the top brand, store, and staff—while immediately investigating the cause of the 2018 sales disruption.


----


