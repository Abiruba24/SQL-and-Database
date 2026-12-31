# Lab 04 – Sample answer

```sql
CREATE INDEX IX_Accounts_HolderName ON Accounts(HolderName);
SELECT * FROM Accounts WHERE HolderName='Ruby';
```
In SSMS, enable **Include Actual Execution Plan** before running the SELECT. An index can help selective searches, but unnecessary indexes increase storage and write costs.
