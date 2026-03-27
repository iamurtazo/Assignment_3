Company Sales Data Analysis
================

This analysis creates a **data frame of 110 companies** with four
columns: `Company_ID`, `Product_ID`, `Customer_Demand`, and
`Sales_in_Won`. The last two columns are generated as **positive random
variables** using `runif()`.

Averages for `Customer_Demand` and `Sales_in_Won` are calculated using
**`lapply()`**. Companies exceeding the average demand are filtered into
a separate data frame, and the same is done for companies exceeding the
average sales level.
