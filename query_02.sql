-- CONSULTA 2: Distribuição de Funcionários por Cidade, País e Região (Esquema HR)
SELECT 
    e.first_name || ' ' || e.last_name AS nome_funcionario,
    d.department_name AS departamento,
    l.city AS cidade,
    c.country_name AS pais,
    r.region_name AS regiao
FROM hr.employees e
LEFT JOIN hr.departments d ON e.department_id = d.department_id
LEFT JOIN hr.locations l ON d.location_id = l.location_id
LEFT JOIN hr.countries c ON l.country_id = c.country_id
LEFT JOIN hr.regions r ON c.region_id = r.region_id
WHERE e.employee_id IS NOT NULL
ORDER BY r.region_name, c.country_name, l.city;
