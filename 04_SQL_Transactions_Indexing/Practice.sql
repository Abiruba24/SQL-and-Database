USE HclPracticeDb;
GO
CREATE TABLE Accounts
(
    AccountId INT PRIMARY KEY,
    HolderName NVARCHAR(100) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0)
);
INSERT INTO Accounts VALUES (101,'Ruby',10000),(102,'Harini',5000);

DECLARE @TransferAmount DECIMAL(12,2)=1500;
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE Accounts
    SET Balance=Balance-@TransferAmount
    WHERE AccountId=101 AND Balance>=@TransferAmount;

    IF @@ROWCOUNT=0
        THROW 50001,'Insufficient funds or source account not found.',1;

    UPDATE Accounts
    SET Balance=Balance+@TransferAmount
    WHERE AccountId=102;

    IF @@ROWCOUNT=0
        THROW 50002,'Destination account not found.',1;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    SELECT ERROR_NUMBER() AS ErrorNumber, ERROR_MESSAGE() AS ErrorMessage;
END CATCH;

-- TODO: Add an index on HolderName and compare the execution plan.
