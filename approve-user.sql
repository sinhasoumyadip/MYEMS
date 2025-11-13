-- Script to approve user registration
-- This moves the user from tbl_new_users to tbl_users

USE myems_user_db;

-- Get user data from tbl_new_users
SET @user_name = (SELECT name FROM tbl_new_users WHERE id = 1);
SET @user_uuid = (SELECT uuid FROM tbl_new_users WHERE id = 1);
SET @user_display_name = (SELECT display_name FROM tbl_new_users WHERE id = 1);
SET @user_email = (SELECT email FROM tbl_new_users WHERE id = 1);
SET @user_salt = (SELECT salt FROM tbl_new_users WHERE id = 1);
SET @user_password = (SELECT password FROM tbl_new_users WHERE id = 1);

-- Insert into tbl_users (approved user)
INSERT INTO tbl_users 
    (name, uuid, display_name, email, salt, password, is_admin, is_read_only, privilege_id, 
     account_expiration_datetime_utc, password_expiration_datetime_utc, failed_login_count)
VALUES 
    (@user_name, @user_uuid, @user_display_name, @user_email, @user_salt, @user_password,
     FALSE,  -- is_admin = false (regular user)
     FALSE,  -- is_read_only = false (must have value, even for non-admins)
     NULL,   -- privilege_id (assign if needed)
     DATE_ADD(NOW(), INTERVAL 10 YEAR),  -- account expires in 10 years
     DATE_ADD(NOW(), INTERVAL 1 YEAR),    -- password expires in 1 year
     0);    -- failed_login_count = 0

-- Delete from tbl_new_users (pending approvals)
DELETE FROM tbl_new_users WHERE id = 1;

-- Verify the user was created
SELECT id, name, email, is_admin FROM tbl_users WHERE email = @user_email;

