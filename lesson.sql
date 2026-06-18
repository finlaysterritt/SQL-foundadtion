/*
Example lesson stub
*/

SELECT
	ps.PatientId
	,ps.Hospital
	,DATEADD(week,-2, ps.AdmittedDate)AS RemnderDate
	,ps.Ward
	,ps.AdmittedDate
	,ps.DischargeDate
	,DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
	,ps.tariff
FROM
	PatientStay ps
WHERE ps.Hospital IN ('kingston' , 'PRUH')
--	AND ps.Ward LIKE '%surgery'
--	AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-02-29'
order by ps.tariff desc,ps.PatientId DESC


SELECT
ps.Hospital
, Count(*) AS numberofPatients 
,sum(ps.tariff) AS totalTariff
,avg(ps.tariff) AS averageTariff

From PatientStay ps
Group by ps.Hospital
order by totalTariff DESC

Select * from patientStay ps


select * from dimhospital



select ps.PatientId
,ps.hospital
,h.hospitaltype
,h.hospital


from 
patientstay ps

left join 
dimhospitalbad h 
on ps.hospital = h.hospital


inner Join 
dimhospital h on ps.hospital = h.hospital

Select * from dimhospitalbad


SELECT
	ps.PatientId
	,ps.Hospital
	,DATEADD(week,-2, ps.AdmittedDate)AS RemnderDate
	,ps.Ward
	,ps.AdmittedDate
	,ps.DischargeDate
	,DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
	,ps.tariff
	--create a column budget 50% higher than tariff
	,ps.tariff * 1.5 AS Budget
FROM
	PatientStay ps
WHERE ps.ward LIKE '%opthalmology%'
order by ps.patientid;

SELECT 
  AirportId
  ,AirportCode
  ,AirportName
  ,City
  ,Country
FROM airports
ORDER BY AirportName;