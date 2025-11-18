/* Afficher de l’id, first_name, last_name des employés qui n’ont pas d’équipe. */
SELECT employee.id, employee.first_name, employee.last_name
FROM employee
LEFT JOIN belong  ON employee.id = belong.employee_id
WHERE belong.team_id IS NULL;

/*Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie.*/
SELECT employee.id, employee.first_name, employee.last_name
FROM employee
LEFT JOIN "take" ON employee.id = "take".employee_id
WHERE "take".leave_id IS NULL;

/*Afficher les congés de tel sorte qu’on voie l’id du congé, le début du congé, la fin du congé, le nom & prénom de l’employé qui prend congé et le nom de son équipe.*/
SELECT
    "leave".id AS leave_id,
    "leave".start_date,
    "leave".end_date,
    employee.first_name,
    employee.last_name,
    team.name AS team_name
FROM
    "leave"
JOIN
    "take" ON "leave".id = "take".leave_id
JOIN
    employee ON "take".employee_id = employee.id
LEFT JOIN
    belong ON employee.id = belong.employee_id
LEFT JOIN
    team ON belong.team_id = team.id
ORDER BY
    "leave".start_date;

/*Affichez par le nombre d’employés par contract_type, vous devez afficher le type de contrat, et le nombre d’employés associés.*/
SELECT
    contract_type,
    COUNT(id) AS nombre_employes
FROM
    employee
GROUP BY
    contract_type;

/*Afficher le nombre d’employés en congé aujourd'hui. La période de congé s'étend de start_date inclus jusqu’à end_date inclus.*/
SELECT
    COUNT(DISTINCT "take".employee_id) AS nombre_employes_en_conge
FROM
    "take"
JOIN
    "leave" ON "take".leave_id = "leave".id
WHERE
    CURRENT_DATE BETWEEN "leave".start_date AND "leave".end_date;

/*Afficher l’id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont en congé aujourd’hui. Pour rappel, la end_date est incluse dans le congé, l’employé ne revient que le lendemain. */
SELECT
    employee.id,
    employee.first_name,
    employee.last_name,
    team.name AS team_name
FROM
    employee 
JOIN
    "take" ON e.id = "take".employee_id
JOIN
    "leave" ON "take".leave_id = "leave".id
LEFT JOIN
    belong ON employee.id = belong.employee_id
LEFT JOIN
    team ON belong.team_id = team.id
WHERE
    CURRENT_DATE BETWEEN "leave".start_date AND "leave".end_date;