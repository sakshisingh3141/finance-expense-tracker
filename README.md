Personal Finance Manager

A menu-driven Personal Finance Manager built using R for tracking expenses, analyzing spending patterns, generating reports, and monitoring monthly budget.

Project Overview

This project is a console-based expense tracking system developed in R. It allows users to add and view expenses, generate monthly reports, visualize category-wise spending, track budget usage, and export reports to CSV.

The project demonstrates practical use of R for data handling, reporting, and visualization.

Features

- Add new expense entries  
- View all recorded expenses  
- Generate category-wise bar chart  
- Generate spending breakdown pie chart  
- Create monthly expense report  
- Track monthly budget progress  
- Export monthly report to CSV file  
- Menu-driven terminal interaction  

Technologies Used

- R  
- ggplot2  
- dplyr  
- RStudio / VS Code  

How It Works

- Expenses are stored in a data frame  
- Users can add expense details such as date, category, amount, and description  
- Spending data is summarized using R functions and dplyr  
- Graphs are generated using ggplot2  
- Monthly reports are exported as CSV files  
- Budget comparison shows whether spending is under or over budget  

Project Workflow

1. Create an empty expense data frame  
2. Add sample and user-entered expenses  
3. Display all expenses  
4. Visualize category-wise spending using bar chart  
5. Visualize spending distribution using pie chart  
6. Generate monthly report  
7. Check budget status  
8. Export report to CSV  
9. Run all actions through a text-based menu  

How to Run

1. Open the project in RStudio or VS Code  
2. Install required packages (if not already installed):

   install.packages("ggplot2")  
   install.packages("dplyr")

3. Open the R script file  
4. Run the code  
5. Use the terminal menu to:
   - View all expenses  
   - Add new expenses  
   - View charts  
   - Generate reports  
   - Check budget progress  

Output

- Expense table  
- Total spending summary  
- Average spending per transaction  
- Highest spending category  
- Monthly expense report  
- Budget status (Under / Over budget)  
- Bar chart of spending by category  
- Pie chart of spending distribution  
- CSV export of monthly report  

Limitations

- Console-based application  
- Data is stored only during runtime unless exported  
- No database integration  
- No login/authentication system  

Future Improvements

- Add permanent data storage using database or files  
- Build GUI or web interface  
- Add user login and authentication  
- Improve input validation  
- Add filters for date-wise and category-wise analysis  

Author

Sakshi Singh  
B.Tech CSE (AI/ML)  
DIT University  
