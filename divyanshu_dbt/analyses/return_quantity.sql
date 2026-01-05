SELECT 
  `department`, 
  SUM(`total_return_qty`) AS `total_return_quantity`
FROM 
  `dbt_tutorial_dev`.`silver`.`silver_returns_info`
GROUP BY 
  `department`
ORDER BY 
  `total_return_quantity` DESC