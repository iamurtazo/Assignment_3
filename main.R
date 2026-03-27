# Assignment: Company Sales Data Analysis

# Step 1: Create a data frame with 110 rows and 4 columns
set.seed(42)

company_df <- data.frame(
  company_id   = 1:110,
  product_id   = sample(1000:9999, 110, replace = TRUE),
  customer_demand = round(runif(110, min = 50, max = 500)),
  sales_in_won    = round(runif(110, min = 100000, max = 5000000))
)

print("=== Company Data Frame ===")
print(company_df)

# Step 2: Confirm columns 3 and 4 are positive random variables
print("=== Column Ranges ===")
print(paste("Customer Demand range:", min(company_df$customer_demand), "to", max(company_df$customer_demand)))
print(paste("Sales In Won range   :", min(company_df$sales_in_won),    "to", max(company_df$sales_in_won)))

# Step 3: Calculate averages using lapply
averages <- lapply(company_df[, c("customer_demand", "sales_in_won")], mean)

print("=== Averages (via lapply) ===")
print(paste("Avg Customer Demand:", round(averages$customer_demand, 2)))
print(paste("Avg Sales in Won   :", round(averages$sales_in_won, 2)))

# Step 4: Companies with Customer Demand above average
high_demand_df <- company_df[company_df$customer_demand > averages$customer_demand, ]

print("=== Companies with Above-Average Customer Demand ===")
print(paste("Count:", nrow(high_demand_df)))
print(high_demand_df)

# Step 5: Companies with Sales above average
high_sales_df <- company_df[company_df$sales_in_won > averages$sales_in_won, ]

print("=== Companies with Above-Average Sales ===")
print(paste("Count:", nrow(high_sales_df)))
print(high_sales_df)