/*
Example lesson stub
*/

SELECT
	ps.PatientId
	,ps.Hospital
	,DATEADD(week,-2, ps.AdmittedDate)AS RemnderDate
	,ps.Ward
	,AdmittedDate
	,DischargeDate
	,tariff
FROM
	PatientStay ps
WHERE ps.Hospital IN ('kingston' , 'PRUH')
	AND ps.Ward LIKE '%surgery'
	AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-02-29'


