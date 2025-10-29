### Citizen Churn Analysis Project

This project is about understanding citizen churn — which means finding out why some citizens stop using a service.  
I used Python, MySQL, and Power BI together to analyze the data and build a small prediction model.

## Project Files

File Name -- Description 
1.citizen_churn.ml.py == Python file for data analysis and churn prediction using Random Forest.
2.citizen_data.sql == SQL file that creates the citizen data table in MySQL. 
3.citizen_dashboard.pbix == Power BI dashboard file showing insights and visualizations. 
4.README.md Project explanation file (this one). 

## Tools and Technologies Used

--Python : For data cleaning and model building  
--MySQL : For storing and managing data  
--Power BI : For creating dashboards and visual reports  
--Libraries Used : pandas, numpy, scikit-learn

## Steps to Run the Project

-- Step 1: MySQL Setup
1. Open MySQL Workbench.
2. Create a new database named citizen_churn.
3. Run the SQL file `citizen_data.sql` to create the table.
4. Insert the data from your CSV file into the table.

-- Step 2: Run the Python File
1. Open `citizen_churn.py` in VS Code or any IDE.
2. Make sure the file `citizen_health_data.csv` is in the same folder.
3. Run this command: python citizen_churn.py
4.You will see the model accuracy and a small report in the terminal.
-- Step 3: Power BI Dashboard

1.Open citizen_dashboard.pbix in Power BI Desktop.

2.Go to Transform Data → Data Source Settings and update your MySQL connection.

3.Click Refresh to see your latest data and visuals.

 <<<< Dashboard Insights

-Shows total and percentage of churned citizens

-Satisfaction and health condition comparison

-Service usage and visit patterns

-Predictions from the machine learning model

 <<<< What I Learned!

1.How to connect Python with MySQL

2.Building a small ML model using scikit-learn

3.Creating dashboards in Power BI

4.End-to-end workflow from data to visualization

Created By-

Repaka Srivarshitha
Email: srivvarshitharepaka@gmail.com
LinkedIn: https://www.linkedin.com/in/srivarshitha09
GitHub: https://github.com/srivarshitha09

### This project helped me understand how Python,MySQL and Power BI can work together for real-world analytics.
