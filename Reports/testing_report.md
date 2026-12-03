
# Student Performance Analysis System
## Testing and Validation Report

### 1. Objective

The objective of testing is to verify database functionality,
data accuracy, relationships, and query performance.

### 2. Testing Environment

- MySQL 8.0
- MongoDB Compass
- Visual Studio Code
- Windows Operating System

### 3. Database Testing Results

| Test Case | Actual Result | Status |
|---|---|---|
| Database tables | 8 tables | PASS |
| Student records | 5 records | PASS |
| Enrollment records | 10 records | PASS |
| Marks records | 10 records | PASS |
| Attendance records | 10 records | PASS |
| Foreign key relationships | 10 relationships | PASS |
| Invalid marks | No invalid records | PASS |
| Duplicate roll numbers | No duplicates | PASS |
| Invalid attendance | No invalid records | PASS |

### 4. MongoDB Testing

| Operation | Result | Status |
|---|---|---|
| Create | Documents inserted | PASS |
| Read | Documents retrieved | PASS |
| Update | Rating updated successfully | PASS |
| Delete | Test document deleted | PASS |
| Document count | 5 documents | PASS |

### 5. Query Optimization Testing

Before indexing, MySQL used a table scan.

After creating the idx_student_name index,
MySQL used an index lookup.

The indexing operation was successfully verified.

### 6. Performance Analysis Testing

| Metric | Result |
|---|---|
| Total students | 5 |
| Highest percentage | 91.50% |
| Lowest percentage | 38.50% |
| Department performance | 73.50% |

### 7. Conclusion

All documented test cases passed successfully.
The tested database operations, data validation checks,
MongoDB CRUD operations, and query optimization
worked as expected.
