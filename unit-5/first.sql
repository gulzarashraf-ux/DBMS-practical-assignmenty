-- Name: Shiwank Trivedi
-- Roll No: RU 25 11385
-- Unit: 5 | Question: 5.1
-- Practical: Salary Function and Procedure

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    basic_pay NUMERIC(10,2) CHECK (basic_pay >= 0),
    allowances NUMERIC(10,2) DEFAULT 0 CHECK (allowances >= 0),
    deductions NUMERIC(10,2) DEFAULT 0 CHECK (deductions >= 0)
);

CREATE TABLE Salary_Transaction (
    transaction_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INT REFERENCES Employee(employee_id),
    payment_month DATE NOT NULL,
    net_salary NUMERIC(10,2) NOT NULL,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Employee VALUES
(1, 'Aman', 10, 30000, 5000, 2000),
(2, 'Riya', 10, 35000, 4000, 1500),
(3, 'Karan', 20, 25000, 3000, 1000);

CREATE OR REPLACE FUNCTION calculate_net_salary(
    p_basic NUMERIC,
    p_allowances NUMERIC,
    p_deductions NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_basic IS NULL OR p_allowances IS NULL
       OR p_deductions IS NULL
       OR p_basic < 0 OR p_allowances < 0
       OR p_deductions < 0 THEN
        RAISE EXCEPTION 'Salary values must be non-negative';
    END IF;

    RETURN p_basic + p_allowances - p_deductions;
END;
$$;

CREATE OR REPLACE PROCEDURE process_payroll(
    p_dept_id INT,
    p_payment_month DATE
)
LANGUAGE plpgsql
AS $$
DECLARE
    emp RECORD;
    v_salary NUMERIC(10,2);
BEGIN
    IF p_dept_id IS NULL OR p_payment_month IS NULL THEN
        RAISE EXCEPTION 'Department and month are required';
    END IF;

    FOR emp IN
        SELECT * FROM Employee
        WHERE dept_id = p_dept_id
    LOOP
        v_salary := calculate_net_salary(
            emp.basic_pay,
            emp.allowances,
            emp.deductions
        );

        INSERT INTO Salary_Transaction
            (employee_id, payment_month, net_salary)
        VALUES
            (emp.employee_id, p_payment_month, v_salary);
    END LOOP;
END;
$$;

SELECT calculate_net_salary(30000, 5000, 2000)
AS net_salary;

CALL process_payroll(10, DATE '2026-12-01');

SELECT * FROM Salary_Transaction;



