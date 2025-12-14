# DA Assignment - 2  
**Team No: 39**  
- Revanth(2022101049)
- Keshav(2022101123)



## Part - 2

### AOI (Attribute Oriented Induction)
#### Initial Relation 

***"Describe the general charateristics of Successful Campaigns i.e; ROI is high"***

The attributes selected for this task are: All the columns are selected.

#### Attribute Removal
1. Removed attributes that have large set of unique values that can neither be generalised or can be expressed in terms of other attributes.
2. The attributes removed are: ['Campaign_ID', 'Product_ID', 'Customer_ID', 'Flash_Sale_ID', 'Bundle_ID']

#### Attribute Generalisation
![alt text](../images/budget.png)
![alt text](../images/clicks.png)
![alt text](../images/conversions.png)

- We added new column Conversion Rate = (Conversions/Clicks)*100 and dropped Conversions, Clicks columns.

- There are no skewed attributes, so we decided to transform the continuous variables into quartiles. 

- **Budget**  
  - Values:  
    - `Budget_(Q1)`, `Budget_(Q2)`, `Budget_(Q3)`, `Budget_(Q4)`  
  - Hierarchy:  
    ```
    Budget_(Q1) < Budget_(Q2) < Budget_(Q3) < Budget_(Q4)
    ```  

- **Revenue_Generated**  
  - Values:  
    - `Revenue_Generated_(Q1)`, `Revenue_Generated_(Q2)`, `Revenue_Generated_(Q3)`, `Revenue_Generated_(Q4)`  
  - Hierarchy:  
    ```
    Revenue_Generated_(Q1) < Revenue_Generated_(Q2) < Revenue_Generated_(Q3) < Revenue_Generated_(Q4)
    ```  

- **Subscription_Tier**  
  - Values:  
    - `Basic`, `Premium`, `Standard`  

- **Subscription_Length**  
  - Values:  
    - `Subscription_Length_(Q1)`, `Subscription_Length_(Q2)`, `Subscription_Length_(Q3)`, `Subscription_Length_(Q4)`  
  - Hierarchy:  
    ```
    Subscription_Length_(Q1) < Subscription_Length_(Q2) < Subscription_Length_(Q3) < Subscription_Length_(Q4)
    ```  

- **Discount_Level**  
  - Values:  
    - `Discount_Level_(Q1)`, `Discount_Level_(Q2)`, `Discount_Level_(Q3)`, `Discount_Level_(Q4)`  
  - Hierarchy:  
    ```
    Discount_Level_(Q1) < Discount_Level_(Q2) < Discount_Level_(Q3) < Discount_Level_(Q4)
    ```  

- **Units_Sold**  
  - Values:  
    - `Units_Sold_(Q1)`, `Units_Sold_(Q2)`, `Units_Sold_(Q3)`, `Units_Sold_(Q4)`  
  - Hierarchy:  
    ```
    Units_Sold_(Q1) < Units_Sold_(Q2) < Units_Sold_(Q3) < Units_Sold_(Q4)
    ```  

- **Bundle_Price**  
  - Values:  
    - `Bundle_Price_(Q1)`, `Bundle_Price_(Q2)`, `Bundle_Price_(Q3)`, `Bundle_Price_(Q4)`  
  - Hierarchy:  
    ```
    Bundle_Price_(Q1) < Bundle_Price_(Q2) < Bundle_Price_(Q3) < Bundle_Price_(Q4)
    ```  

- **Customer_Satisfaction_Post_Refund**  
  - Values:  
    - `1`, `4`, `3`, `2`  

- **Common_Keywords**  
  - Values:  
    - `Stylish`, `Durable`, `Affordable`, `Innovative`  

- **Conversion_rate**  
  - Values:  
    - `Conversion_rate_(Q1)`, `Conversion_rate_(Q2)`, `Conversion_rate_(Q3)`, `Conversion_rate_(Q4)`  
  - Hierarchy:  
    ```
    Conversion_rate_(Q1) < Conversion_rate_(Q2) < Conversion_rate_(Q3) < Conversion_rate_(Q4)
    ```  
#### Grouping 
- Grouped similar tuples and aggregated on ROI with aggregation function being avg.
- If there is only 1 tuple then the initial ROI is not modified, else the tuples are grouped and ROI is modified to the avg of the tuples.

#### Charateristic Rules Extracted:
***NOTE*** : Assuming ROI into 3 groups:
1. High ROI: ROI >= 2.85
2. Medium ROI: 2.75 <= ROI < 2.85
3. Low ROI: ROI < 2.75



- Rule 1:  With avg. ROI being very high i.e; >= 5, we found the Charateristic rule for Subscription Tier being Standard is:

```
standard(x) => ((Revenue_Generated(x) = Revenue_Generated_(Q2)) and
( 
((Discount_Level(x) = Discount_Level_(Q2)) and (Units_Sold(x) = Units_Sold_(Q4)) and (Customer_Satisfaction_Post_Refund(x) = 3))
or
((Discount_Level(x) = Discount_Level_(Q4)) and (Units_Sold(x) = Units_Sold_(Q1)) and (Customer_Satisfaction_Post_Refund(x) = 4))
) )
```

- Rule 2: With avg. ROI being very low i.e; <= 0.5, we found the Charateristic for Revenue Generated being Q2(or Medium):

```
revenue_generated_q2(x) = (
    (Bundle_Price(x) = Bundle_Price_(Q2)) and
    (
        (
        (Units_Sold(x) = Units_Sold_(Q4)) and (Subscription_Tier(x) = Basic) and Customer_Satisfaction_Post_Refund(x) = 4 and (Budget(x) = [Budget_(Q1), Budget_(Q4)]) and (Discount_Level(x) = [Discount_Level_(Q2), Discount_Level_(Q1)] and (Common_Keywords(x) = [Durable, Affordable]))
        )
    or 
        (
        (Units_Sold(x) = Units_Sold_(Q1)) and (Subscription_Tier(x) = Premium) and Customer_Satisfaction_Post_Refund(x) = 2 and (Budget(x) =  Budget_(Q4)) and (Discount_Level(x) = Discount_Level_(Q2) and ((Common_Keywords(x) = Durable)))
        )
    )
    
)
```

- Rule 3: Using Cross Table between Revenue_Generated and Budget, each cell represents the avg ROI. The characterictic rule for this Cross Table with ROI >= 2.85 or High ROI:



```
High ROI (ROI >=2.85):
high_roi(x) = (
    ((Budget(x) = Budget_(Q4)) and (Revenue_Generated(x) = [Revenue_Generated_(Q2), Revenue_Generated_(Q3)]))
    or
    ((Budget(x) = Budget_(Q3)) and (Revenue_Generated(x) = Revenue_Generated_(Q2)))
)


```
![Cross Table for Revenue_Generated and Budget](../images/rule3.png)

- Rule 4: Using Cross Table between Conversion_rate and Subscription_Tier, each cell represents the avg ROI. The characterictic rule for this Cross Table with ROI < 2.75 or Low ROI:


```
Low ROI(ROI < 2.75)
low_roi(x) =>
   ((Conversion_rate(x) = Q2) and (Subscription_Tier(x) = Premium))
   OR
   ((Conversion_rate(x) = Q3) and (Subscription_Tier(x) = [Premium, Standard]))
   OR
   ((Conversion_rate(x) = Q4) and (Subscription_Tier(x) = [Premium, Standard]))


```
![alt text](../images/rule4.png)

### BUC:

#### Performance Analysis:

##### 1. Unoptimized:

  - A. `In-memory performance:`
    <div style="display: flex; justify-content: space-between;">
      <img src="../images/pa_uo_im_suptime.png" alt="Unoptimized In-memory Min_sup vs. Runtime" style="width: 48%;">
      <img src="../images/pa_uo_im_supmem.png" alt="Unoptimized In-memory Min_sup vs. Memory Usage" style="width: 48%;">
    </div>

    1. Min_sup vs. Runtime:
        - In normal BUC implementation, there was nor concept of minsup, so the runtime was constant for all minsup values. Here we can see that the runtime is almost constant(varies very little across different runs) for all minsup values.

    2. Minsup vs. Memory Usage:
        - In normal BUC implementation, there was no concept of minsup, so the memory usage was constant for all minsup values. Here we can see that the memory usage is almost constant(varies very little across different runs) for all minsup values.

  In the optimized BUC implementation we will introduce the concept of minsup, so we will see the change in runtime and memory usage with change in minsup values.

  - B. `Out-of-memory performance:`
  <div style="display: flex; justify-content: space-between;">
    <img src="../images/pa_uo_oom_suptime.png" alt="Unoptimized Out-of-memory Min_sup vs. Runtime" style="width: 48%;">
    <img src="../images/pa_uo_oom_supmem.png" alt="Unoptimized Out-of-memory Min_sup vs. Memory Usage" style="width: 48%;">
  </div>

  #### 1. Min_sup vs. Runtime and Memory Usage (PageLimit is fixed)

  - **Runtime**:  
    In the unoptimized BUC implementation, there is no concept of `min_sup`. As a result, the runtime remains almost constant across all `min_sup` values, with only minor variations observed during different runs.

  - **Memory Usage**:  
    Similarly, the memory usage remains constant for all `min_sup` values since the unoptimized BUC implementation does not utilize `min_sup` for pruning or optimization.

  #### 2. PageLimit vs. Runtime and Memory Usage (Min_sup is fixed)

  - **Runtime**:  
    As `PageLimit` increases, the runtime decreases. Larger `PageLimit` values allow more data to be processed in memory at once, reducing the number of I/O operations required.

  - **Memory Usage**:  
    As `PageLimit` increases, memory usage increases. This is because larger `PageLimit` values require more memory to store the data being processed in memory at once.

##### 2. Optimized:

  - A. `In-memory performance:`
  <div style="display: flex; justify-content: space-between;">
    <img src="../images/pa_o_im_suptime.png" alt="Optimized In-memory Min_sup vs. Runtime" style="width: 48%;">
    <img src="../images/pa_o_im_supmem.png" alt="Optimized In-memory Min_sup vs. Memory Usage" style="width: 48%;">
  </div>

  ### 1. Min_sup vs. Runtime
  In the optimized BUC implementation, as `min_sup` increases, the runtime decreases. This is because higher `min_sup` values result in more pruning of infrequent itemsets, thereby reducing the number of computations required.

  ### 2. Min_sup vs. Memory Usage
  In the optimized BUC implementation, as `min_sup` increases, memory usage decreases. This is due to higher `min_sup` values leading to fewer itemsets being stored in memory, which reduces the overall memory footprint.


  - B. `Out-of-memory performance:`
  ### Out-of-Memory Performance (Optimized)


  <div style="display: flex; justify-content: space-between;">
    <img src="../images/pa_o_oom_suptime.png" alt="Optimized Out-of-memory Min_sup vs. Runtime" style="width: 48%;">
    <img src="../images/pa_o_oom_supmem.png" alt="Optimized Out-of-memory Min_sup vs. Memory Usage" style="width: 48%;">
  </div>

  #### 1. Min_sup vs. Runtime and Memory Usage (PageLimit is fixed)
  - **Min_sup vs. Runtime**:  
    As `min_sup` increases, the runtime decreases. This is because higher `min_sup` values result in more pruning of infrequent itemsets, reducing the number of computations required.

  - **Min_sup vs. Memory Usage**:  
    As `min_sup` increases, memory usage decreases. Higher `min_sup` values lead to fewer itemsets being stored in memory, reducing the overall memory footprint.

  #### 2. PageLimit vs. Runtime and Memory Usage (Min_sup is fixed)

  - **PageLimit vs. Runtime**:  
    As `PageLimit` increases, the runtime decreases. Larger `PageLimit` values allow more data to be processed in memory at once, reducing the number of I/O operations required.

  - **PageLimit vs. Memory Usage**:  
    As `PageLimit` increases, memory usage increases. Larger `PageLimit` values require more memory to store the data being processed in memory at once.

---

**Conclusion:**

1. Cardinality Ordering

**Description**: Cardinality ordering involves arranging dimensions based on their cardinality (the number of unique values in a dimension). Dimensions with lower cardinality are processed last, as there are high chances to generate tuples whose value greater than minsup.

**Impact on Performance**: This optimization minimizes the computational overhead by reducing the number of intermediate results early in the process, leading to faster query execution and lower memory usage.

2. Pruning

**Description**: Pruning eliminates unnecessary data or computations by identifying and discarding irrelevant parts of the data cube or query space. For example, if certain dimensions or aggregates are not required(value lessthan minsup) for a query, they are skipped.

**Impact on Performance**: By reducing the amount of data processed, pruning significantly decreases query execution time and resource consumption, improving overall system efficiency.

3. Iceberg Cuboids

**Description**: Iceberg cuboids are a subset of data cube aggregates that meet a specific threshold condition (e.g., only aggregates with a count above a certain value are computed). This avoids computing and storing aggregates with low significance.

**Impact on Performance**: This optimization reduces storage requirements and computation time by focusing only on meaningful aggregates, making the system more scalable and efficient for large datasets.

---

#### Comparison of BUC and AOI:

1. Primary purpose and usecases:
  - BUC (Bottom-Up Computation) is primarily used for efficient computation of data cubes, especially in scenarios involving large datasets and complex queries. It is well-suited for OLAP (Online Analytical Processing) applications where multidimensional analysis is required.

  - AOI (Attribute Oriented Induction) is a data mining technique used for discovering characteristic rules and patterns in datasets. It is particularly useful for summarizing and generalizing data, making it suitable for exploratory data analysis and knowledge discovery.

2. Insights and patterns each method suited for:

  - BUC is adept at aggregating and summarizing data across multiple dimensions, making it ideal for identifying trends, patterns, and anomalies in large datasets. It excels in scenarios where users need to analyze data from different perspectives and drill down into specific details.

  - AOI focuses on extracting characteristic rules that describe the general properties of a dataset. It is effective for identifying commonalities and differences among groups of data points, making it useful for classification tasks and understanding the underlying structure of the data. AOI is a manual process whcih gives insights at each step of generalization.


3. Computational efficiency and scalability:
  - BUC is designed to handle large datasets efficiently by leveraging optimizations such as cardinality ordering, pruning, and iceberg cuboids. It scales well with increasing data size and complexity, making it suitable for enterprise-level applications. It almost automated.

  - AOI can be computationally intensive, especially when dealing with high-dimensional data or large datasets. While it can provide valuable insights, its scalability may be limited compared to BUC, particularly in real-time or near-real-time analysis scenarios. But it is a manual process.


4. Interpretability of results:
  - BUC results are typically presented in the form of aggregated data cubes, which can be easily visualized and interpreted by users. The multidimensional nature of the results allows for intuitive exploration and analysis of data.

  - AOI results in the form of characteristic rules, which can be straightforward to understand and interpret. These rules provide clear insights into the general properties of the dataset, making them accessible to users without extensive technical knowledge.

5. Scenarios where one method may be preferred over the other:

  - BUC is preferred in scenarios where the primary goal is to perform multidimensional analysis of large datasets, such as in business intelligence applications, financial analysis, and market research. It is ideal for users who need to explore data from various angles and require efficient aggregation capabilities.

  - AOI is preferred in scenarios where the focus is on discovering patterns and rules within the data, such as in customer segmentation, fraud detection, and scientific research. It is suitable for users who seek to understand the underlying characteristics of the data and derive actionable insights from it.
---