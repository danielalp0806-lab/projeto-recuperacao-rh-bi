-- CONSULTA 3: Funcionários por Ano de Admissão e Salário Atual (Esquema HR)
SELECT 
    e.first_name || ' ' || e.last_name AS nome_funcionario,
    d.department_name AS departamento,
    e.hire_date AS data_admissao,
    EXTRACT(YEAR FROM e.hire_date) AS ano_admissao,
    e.salary AS salario
FROM hr.employees e
LEFT JOIN hr.departments d ON e.department_id = d.department_id
WHERE e.salary IS NOT NULL
ORDER BY ano_admissao DESC, e.salary DESC;
