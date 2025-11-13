@echo off
echo Getting latest OTP from database...
echo.
mysql -u root -psinha@2003 -e "USE myems_user_db; SELECT recipient_email AS 'Email', verification_code AS 'OTP Code', created_datetime_utc AS 'Created' FROM tbl_verification_codes ORDER BY created_datetime_utc DESC LIMIT 1;"
echo.
pause

