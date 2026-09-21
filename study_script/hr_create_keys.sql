CREATE TABLE `Untitled6` (
    `country_id`    CHAR(2) NOT NULL,
    `country_name`  VARCHAR(25) NULL,
    `region_id` INT NOT NULL
);
CREATE TABLE `Untitled4` (
    `department_id` INT NOT NULL,
    `department_name`   VARCHAR(30) NULL,
    `location_id2`  INT NOT NULL,
    `manager_id`    INT NOT NULL
);
CREATE TABLE `Untitled` (
    `start_date`    date    NOT NULL,
    `job_id`    VARCHAR(10) NOT NULL,
    `end_date`  date    NOT NULL,
    `employee_id`   INT NOT NULL,
    `department_id` INT NOT NULL
);
CREATE TABLE `Untitled3` (
    `job_id`    VARCHAR(10) NOT NULL,
    `job_title` VARCHAR(35) NULL,
    `min_salary`    INT NULL,
    `max_salary`    INT NULL
);
CREATE TABLE `Untitled5` (
    `location_id`   INT NOT NULL,
    `street_address`    VARCHAR(40) NULL,
    `postal_code`   VARCHAR(10) NULL,
    `city`  VARCHAR(25) NULL,
    `state_province`    VARCHAR(25) NULL,
    `country_id`    CHAR(2) NOT NULL
);
CREATE TABLE `1` (
    `employee_id`   INT NOT NULL,
    `job_id`    VARCHAR(10) NOT NULL,
    `first_name`    VARCHAR(20) NULL,
    `last_name` VARCHAR(25) NULL,
    `email` VARCHAR(25) NULL,
    `phone_number`  VARCHAR(20) NULL,
    `hire_date` DATE    NULL,
    `salary`    INT NULL,
    `commission_pct`    INT NULL,
    `department_id` INT NOT NULL,
    `manager_id`    INT NOT NULL
);