# SQL-Data-Cleaning-Project

Personal project to test my SQL skills by cleaning a dirty dataset of salaries data

### Overview
- Goal: Clean data by removing errors, duplicates and other inconsistencies
- Stack: SQL (SQL Server), SSMS (SQL Server Management Studio 22)

### Dataset
- Source: https://www.kaggle.com/datasets/arlinomagalhes/salaries-dirty-data
- Included: tiny samples only (see `data/`)

### Methods and functions used
- Loading data: flat file import
- Structure: removing unnecessary elements, amend remaining elements
- Cleaning data: REPLACE, UPDATE, EXECUTE, ALTER TABLE, LIKE, Logical operators

### Results
- Removed unnecessary columns e.g. "Notes"
- Removed duplicate rows at end of dataset
- Updated column names to be user friendly
- Amended formatting, typos, shorthands terms, and grammar issues in text/nvarchar columns which reduced number of unique job titles from 1635 to 1221


### Structure
- `sql/`: code files
- `data/`: data samples

### Challenges
- Formatting data to ensure it was usable for queries
- Finding repeated errors or issues given the size of the dataset
- Fixing text issues in a structured order and sensible way so as to not change correct titles

### Next
- Fix other inconsistencies within salary payments

### License
MIT
