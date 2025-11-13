-- Query to get the latest verification code/OTP
-- Run this in MySQL Workbench or Command Line

USE myems_user_db;

SELECT 
    recipient_email,
    verification_code,
    created_datetime_utc,
    expires_datetime_utc,
    TIMESTAMPDIFF(MINUTE, NOW(), expires_datetime_utc) as minutes_until_expiry
FROM tbl_verification_codes
ORDER BY created_datetime_utc DESC
LIMIT 1;

