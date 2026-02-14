
# Step 1: Create an empty data frame for expenses 

expenses <- data.frame( 
  
  Date = as.Date(character()), 
  
  Category = character(), 
  
  Amount = numeric(), 
  
  Description = character(), 
  
  stringsAsFactors = FALSE 
  
) 



# Step 2: Function to add a new expense 

add_expense <- function(date, category, amount, description) { 
  
  new_row <- data.frame( 
    
    Date = as.Date(date), 
    
    Category = category, 
    
    Amount = amount, 
    
    Description = description, 
    
    stringsAsFactors = FALSE 
    
  ) 
  
  assign("expenses", rbind(expenses, new_row), envir = .GlobalEnv) 
  
  cat("Expense added successfully!\n") 
  
} 

# Step 3: Example entry 

add_expense("2025-10-29", "Food", 250, "Lunch with friends") 



# Step 4: View current expenses 

print(expenses) 



# Step 5: Add more sample expenses 

add_expense("2025-10-25", "Transport", 100, "Bus fare") 

add_expense("2025-10-26", "Food", 180, "Dinner") 

add_expense("2025-10-27", "Shopping", 600, "Clothes") 

add_expense("2025-10-28", "Bills", 300, "Electricity") 

add_expense("2025-10-29", "Entertainment", 200, "Movie tickets") 

# View all expenses 

print(expenses) 

library(ggplot2) 



# Step 6: Visualize spending by category 

ggplot(expenses, aes(x = Category, y = Amount, fill = Category)) + 
  
  geom_bar(stat = "identity") + 
  
  theme_minimal() + 
  
  labs(title = "Spending by Category", x = "Category", y = "Amount (₹)") 



# Step 7: Total spending 

total_spent <- sum(expenses$Amount) 

cat("Total Spent: ₹", total_spent, "\n") 



# Step 8: Create a pie chart of spending by category 

category_summary <- aggregate(Amount ~ Category, data = expenses, sum) 



ggplot(category_summary, aes(x = "", y = Amount, fill = Category)) + 
  
  geom_bar(stat = "identity", width = 1) + 
  
  coord_polar("y", start = 0) + 
  
  theme_void() + 
  
  labs(title = "Spending Breakdown (Pie Chart)") 



# Step 9: Summary statistics 

total_spent <- sum(expenses$Amount) 

avg_spent <- mean(expenses$Amount) 

max_spent <- max(expenses$Amount) 

max_category <- expenses$Category[which.max(expenses$Amount)] 

cat("Total Spent: ₹", total_spent, "\n") 

cat("Average Spending per Transaction: ₹", round(avg_spent, 2), "\n") 

cat("Highest Spending Category:", max_category, "with ₹", max_spent, "\n") 



# Step 10: Monthly Report 

library(dplyr)   # For data manipulation 

expenses$Date <- as.Date(expenses$Date)  # Convert date to proper format 

monthly_report <- expenses %>% 
  
  mutate(Month = format(Date, "%Y-%m")) %>%   # Extract year and month 
  
  group_by(Month) %>% 
  
  summarise(Total_Spent = sum(Amount))        # Sum all amounts per month 

cat("Monthly Expense Report:\n") 

print(monthly_report) 



# Step 11: Budgeting Goal Tracker (Safe Version) 

if (!exists("monthly_report") || nrow(monthly_report) == 0) { 
  
  cat("Missing data. Please make sure monthly report exists and you entered a valid budget.\n") 
  
} else { 
  
  budget_goal <- as.numeric(readline(prompt = "Enter your monthly budget (₹): ")) 
  
  
  
  if (is.na(budget_goal)) { 
    
    cat("Invalid input. Please enter a number.\n") 
    
  } else { 
    
    latest_spent <- tail(monthly_report$Total_Spending, 1) 
    
    remaining_budget <- budget_goal - latest_spent 
    
    
    
    cat("\n This Month’s Spending Report 💸\n") 
    
    cat("Total Spent: ₹", latest_spent, "\n") 
    
    cat("Budget Goal: ₹", budget_goal, "\n") 
    
    
    
    if (remaining_budget > 0) { 
      
      cat(" Great! You are ₹", remaining_budget, "under budget!\n") 
      
    } else if (remaining_budget == 0) { 
      
      cat(" Perfect! You hit your exact budget.\n") 
      
    } else { 
      
      cat(" You exceeded your budget by ₹", abs(remaining_budget), "\n") 
      
    } 
    
  } 
  
} 



# Step 12: Export monthly report to CSV 

write.csv(monthly_report, "monthly_expense_report.csv", row.names = FALSE) 

cat("Monthly report saved as 'monthly_expense_report.csv' in your working directory!\n") 



# Step 13: Simple Text-Based Menu for Finance Manager 

repeat { 
  
  cat("PERSONAL FINANCE MANAGER MENU\n") 
  
  
  
  cat("1️⃣  View All Expenses\n") 
  
  cat("2️⃣  Add New Expense\n") 
  
  cat("3️⃣  View Bar Chart (Spending by Category)\n") 
  
  cat("4️⃣  View Pie Chart (Spending Breakdown)\n") 
  
  cat("5️⃣  View Monthly Report\n") 
  
  cat("6️⃣  Check Budget Progress\n") 
  
  cat("0️⃣  Exit\n") 
  
  
  
  choice <- readline(prompt = "Enter your choice: ") 
  
  if (choice == "1") { 
    
    print(expenses)  
    
  } else if (choice == "2") { 
    
    new_date <- readline(prompt = "Enter Date (YYYY-MM-DD): ") 
    
    new_category <- readline(prompt = "Enter Category: ") 
    
    new_amount <- as.numeric(readline(prompt = "Enter Amount: ")) 
    
    new_description <- readline(prompt = "Enter Description: ") 
    
    
    
    new_entry <- data.frame( 
      
      Date = new_date, 
      
      Category = new_category, 
      
      Amount = new_amount, 
      
      Description = new_description, 
      
      stringsAsFactors = FALSE 
      
    ) 
    
    
    
    expenses <- rbind(expenses, new_entry) 
    
    cat("Expense added successfully!\n") 
    
    
    
  } else if (choice == "3") { 
    
    plot_bar <- ggplot(expenses, aes(x = Category, y = Amount, fill = Category)) + 
      
      geom_bar(stat = "summary", fun = "sum") + 
      
      theme_minimal() + 
      
      labs(title = "Spending by Category", x = "Category", y = "Total Amount") 
    
    print(plot_bar) 
    
    
    
  } else if (choice == "4") { 
    
    category_summary <- aggregate(Amount ~ Category, data = expenses, sum) 
    
    plot_pie <- ggplot(category_summary, aes(x = "", y = Amount, fill = Category)) + 
      
      geom_bar(stat = "identity", width = 1) + 
      
      coord_polar("y", start = 0) + 
      
      theme_void() + 
      
      labs(title = "Spending Breakdown (Pie Chart)") 
    
    print(plot_pie) 
    
    
    
  } else if (choice == "5") { 
    
    expenses$Date <- as.Date(expenses$Date) 
    
    monthly_report <- aggregate(Amount ~ format(expenses$Date, "%Y-%m"), data = expenses, sum) 
    
    colnames(monthly_report) <- c("Month", "Total_Spending") 
    
    print(monthly_report) 
    
    
    
  } else if (choice == "6") { 
    
    budget_goal <- as.numeric(readline(prompt = "Enter your monthly budget goal (₹): ")) 
    
    monthly_total <- sum(expenses$Amount) 
    
    remaining <- budget_goal - monthly_total 
    
    
    
    cat("\n Budget Report\n") 
    
    cat("Total Spent: ₹", monthly_total, "\n") 
    
    cat("Budget Goal: ₹", budget_goal, "\n") 
    
    
    
    if (remaining >= 0) { 
      
      cat("You are within budget! Remaining: ₹", remaining, "\n") 
      
    } else { 
      
      cat(" You exceeded your budget by ₹", abs(remaining), "\n") 
      
    } 
    
  } else if (choice == "0") { 
    
    cat(" Exiting the Expense Tracker.\n") 
    
    break 
    
  } else { 
    
    cat("Invalid choice. Please enter a number between 0–6.\n") 
    
  } 
  
} 


