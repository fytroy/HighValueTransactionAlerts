-- 3. Simulate Data (Run this to populate 'today's' data)
-- We are generating random amounts. Some will be > 1,000,000 (High Value)
INSERT INTO DailyTransactions (AccountNo, Amount, TransactionType, Status)
SELECT TOP 20 
    'ACC-' + CAST(ABS(CHECKSUM(NEWID()) % 10000) AS VARCHAR), 
    ABS(CHECKSUM(NEWID()) % 5000000), -- Random amount up to 5M
    CASE WHEN ABS(CHECKSUM(NEWID()) % 2) = 0 THEN 'Transfer' ELSE 'Withdrawal' END,
    'Pending'
FROM sys.all_objects;

-- 4. Verify the "High Value" data exists for our report
SELECT * FROM DailyTransactions 
WHERE Amount > 1000000 
AND CAST(TransactionDate AS DATE) = CAST(GETDATE() AS DATE);