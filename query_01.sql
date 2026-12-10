-- CONSULTA 1: Salários por Departamento e Cargo (Esquema HR)
SELECT 
    e.first_name || ' ' || e.last_name AS nome_funcionario,
    d.department_name AS departamento,
    j.job_title AS cargo,
    e.salary AS salario
FROM hr.employees e
LEFT JOIN hr.departments d ON e.department_id = d.department_id
LEFT JOIN hr.jobs j ON e.job_id = j.job_id
WHERE e.salary IS NOT NULL
ORDER BY d.department_name, e.salary DESC;
