SELECT id, first_name, last_name FROM Employee
WHERE team_id IS NULL;

SELECT Employee.id, Employee.first_name, Employee.last_name FROM Leave
RIGHT JOIN Employee ON Employee.id = Leave.employee_id
WHERE Leave.id IS NULL;

SELECT Leave.id, Leave.start_date, Leave.end_date, Employee.first_name, Employee.last_name, Team.name
FROM Leave JOIN Employee
ON Leave.employee_id = Employee.id JOIN Team
ON Employee.team_id = Team.id;

SELECT contract_type, COUNT(*) FROM Employee
GROUP BY contract_type;

SELECT COUNT(*) FROM Leave WHERE start_date <= CURRENT_DATE AND end_date >= CURRENT_DATE;

SELECT Employee.id, Employee.first_name, Employee.last_name, Team.name
FROM Leave JOIN Employee
ON Leave.employee_id = Employee.id JOIN Team
ON Employee.team_id = Team.id
WHERE start_date <= CURRENT_DATE AND end_date >= CURRENT_DATE;
