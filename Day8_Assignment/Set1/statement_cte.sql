USE bank_transfer;

WITH monthly_tx AS (
    SELECT t.tx_id,
           a.holder_name,
           t.tx_date,
           t.tx_type,
           t.amount,
           t.balance_after
    FROM transactions t
    INNER JOIN accounts a ON t.account_id = a.account_id
    WHERE t.account_id = 1
      AND DATE_FORMAT(t.tx_date, '%Y-%m') = '2026-12'
)
SELECT ROW_NUMBER() OVER (ORDER BY tx_date, tx_id) AS row_num,
       holder_name,
       tx_date,
       tx_type,
       amount,
       LAG(balance_after, 1, 0.00) OVER (ORDER BY tx_date, tx_id) AS previous_balance,
       balance_after AS closing_balance
FROM monthly_tx
ORDER BY tx_date, tx_id;

/*
output
+---------+-------------+------------+---------+----------+------------------+-----------------+
| row_num | holder_name | tx_date    | tx_type | amount   | previous_balance | closing_balance |
+---------+-------------+------------+---------+----------+------------------+-----------------+
|       1 | Aarav Patel | 2026-12-01 | DEPOSIT | 10000.00 |             0.00 |        45000.00 |
|       2 | Aarav Patel | 2026-12-05 | DEBIT   |  3000.00 |         45000.00 |        42000.00 |
|       3 | Aarav Patel | 2026-12-10 | CREDIT  |  8000.00 |         42000.00 |        50000.00 |
|       4 | Aarav Patel | 2026-12-26 | DEBIT   |  5000.00 |         50000.00 |        45000.00 |
|       5 | Aarav Patel | 2026-12-26 | DEBIT   |  1000.00 |         45000.00 |        44000.00 |
+---------+-------------+------------+---------+----------+------------------+-----------------+

this file builds a december bank statement for aarav patel using a common table expression.
it numbers each row with row_number and fetches the previous balance using lag.
the output shows every transfer and balance change in clean date order.
*/
