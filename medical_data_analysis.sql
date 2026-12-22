-- ============================================================================
-- Project: Medical Data History (SQL) - Relational Analysis & Data Quality Audit
-- Author: Reem Koubeh
-- Program: DataMites - CDA Internship (Project ID: PRSQL-02)
-- Database: project_medical_data_history (MySQL)
-- ============================================================================

-- ============================================================================
-- SECTION 0: STRUCTURAL SCHEMA AUDIT & PERMISSIONS CHECK
-- Purpose: Inspect database tables, column data types, keys, and user privileges.
-- ============================================================================

-- Exploration #1 – Listing Database Tables
show tables;

-- Exploration #2 – Auditing Table Schemas
describe patients;

describe admissions;

describe doctors;

describe province_names;

-- ============================================================================
-- SECTION 1: CORE ANALYTICAL QUERIES (QUERIES #1 - #34)
-- ============================================================================

-- Query #1
select first_name, last_name, gender from patients where gender = "m";

select count(*) as total_males from patients where gender = "m";

-- Query #2
select first_name, last_name from patients where allergies is null;

select count(*) as total_no_allergies from patients where allergies is null;

-- Query #3
select first_name from patients where first_name like "C%";

select count(*) as total_start_c from patients where first_name like "C%";

-- Query #4
select first_name, last_name from patients where weight between 100 and 120;

select count(*) as total_weight_100_120 from patients where weight between 100 and 120;

-- Query #5
-- NOTE: This query was not executed because students do not have UPDATE permission on this shared database.
-- It is provided for review only.
update patients set allergies = "NKA" where allergies is null;

-- Query #6
select concat(first_name, " ", last_name) as patient_full_name from patients;

select count(*) as total_patients from patients;

-- Query #7
select patients.first_name, patients.last_name, province_names.province_name
from patients
inner join province_names
on patients.province_id = province_names.province_id;

-- Query #8
select count(*) from patients where year(birth_date) = 2010;

-- Query #9
select first_name, last_name, height from patients
where height = (select max(height) from patients);

-- Query #10
select * from patients
where patient_id in (1, 45, 534, 879, 1000);

-- Query #11
select count(*) as total_admissions from admissions;

-- Query #12
select * from admissions where admission_date = discharge_date;

select count(*) as total_same_date
from admissions
where admission_date = discharge_date;

-- Query #13
select count(*) as total_admissions_patient_579
from admissions where patient_id = 579;

-- Query #14
select distinct city from patients where province_id = "NS";

-- Query #15
select first_name, last_name, birth_date from patients
where height > 160 and weight > 70;

select count(*) as total_patients from patients
where height > 160 and weight > 70;

-- Query #16
select distinct year(birth_date) as birth_year
from patients order by birth_year asc;

select count(*) as total_unique_years
from (select distinct year(birth_date) as birth_year
from patients) as unique_birth_years;

-- Query #17
select first_name from patients group by first_name having count(*) = 1;

select count(*) as total_unique_first_names
from (select first_name from patients group by first_name having count(*) = 1) as single_occurrence_names;

-- Query #18
select patient_id, first_name from patients
where first_name like "s%s" and length(first_name) >= 6;

select count(*) as total_rows from patients
where first_name like "s%s" and length(first_name) >= 6;

-- Query #19
select patients.patient_id , patients.first_name, patients.last_name
from patients
join admissions on patients.patient_id = admissions.patient_id
where admissions.diagnosis = "dementia";

select count(*) as total_dementia_patients from patients
join admissions on patients.patient_id = admissions.patient_id
where admissions.diagnosis = "dementia";

-- Query #20
select first_name from patients
order by length(first_name), first_name;

select count(*) from patients;

-- Query #21 and #22 (identical in the spec)
select
count(case when gender = "m" then 1 end) as total_males,
count(case when gender = "f" then 1 end) as total_females
from patients;

-- Query #23
select patient_id, diagnosis from admissions
group by patient_id, diagnosis
having count(*) > 1;

select count(*) as total_patients_repeated_diagnosis
from (select patient_id, diagnosis from admissions
group by patient_id, diagnosis
having count(*) > 1) as repeated_patient_diagnoses;

-- Query #24
select city, count(*) as total_patients
from patients
group by city
order by total_patients desc, city asc;

select count(distinct city) as total_cities from patients;

-- Query #25
select first_name, last_name, "patient" as role from patients
union
select first_name, last_name, "doctor" as role from doctors;

select count(*) as total_combined_people
from (select first_name, last_name, "patient" as role from patients
union
select first_name, last_name, "doctor" as role from doctors) as combined_patients_and_doctors;

select role, count(*) as total_by_role
from (select first_name, last_name, "patient" as role from patients
union
select first_name, last_name, "doctor" as role from doctors) as role_breakdown
group by role;

-- Query #26
select allergies, count(*) as popularity from patients
where allergies is not null
group by allergies
order by popularity desc;

select count(distinct allergies) as total_unique_allergies from patients
where allergies is not null;

-- Query #27
select first_name, last_name, birth_date from patients
where year(birth_date) between 1970 and 1979
order by birth_date asc;

select count(*) as total_patients_1970s from patients
where year(birth_date) between 1970 and 1979;

-- Query #28
select concat(upper(last_name), ",", lower(first_name)) as full_name
from patients
order by first_name desc;

select count(*) as total_patients from patients ;

-- Query #29
select province_id, sum(height) as total_height from patients
group by province_id 
having sum(height) >= 7000;

-- Query #30
select max(weight) - min(weight) as weight_difference from patients
where last_name = "Maroni";

-- Query #31
select day(admission_date) as day_of_month, count(*) as total_admissions
from admissions
group by day(admission_date)
order by total_admissions desc;

select count(distinct day(admission_date)) as total_days from admissions;

-- Query #32
select floor(weight/10) * 10 as weight_group, count(*) as total_patients
from patients
group by weight_group
order by weight_group desc;

select count(distinct floor(weight/10) * 10) as total_groups from patients;

-- Alternative ranking by group popularity using a Window Function (DENSE_RANK)
select
    floor(weight/10) * 10 as weight_group,
    count(*) as total_patients,
    dense_rank() over (order by count(*) desc) as popularity_rank
from patients
group by weight_group
order by weight_group desc;

-- Query #33
select patient_id, weight, height,
case
when weight / ((height/100) * (height/100)) > 30 then 1
else 0
end as isObese
from patients;

select count(*) from patients;

-- Query #34
select patients.patient_id, patients.first_name, patients.last_name, doctors.specialty
from patients
join admissions on patients.patient_id = admissions.patient_id
join doctors on admissions.attending_doctor_id = doctors.doctor_id
where admissions.diagnosis = "Epilepsy"
and doctors.first_name = "Lisa";

-- ============================================================================
-- SECTION 2: EXTENDED DATA QUALITY & ANALYTICAL VERIFICATION
-- Purpose: Additional data integrity audits and clinical business metrics
--          extending beyond the 34 core assignment queries.
-- ============================================================================

-- Bonus Query #1: Primary Key Uniqueness Check (province_names)
-- Objective: Verify that province_id has no duplicate entries to prevent join inflation.
select province_id, count(*) as duplicate_count
from province_names
group by province_id
having count(*) > 1;

-- Bonus Query #2: Unique Patient Count vs. Total Admissions for 'Dementia'
-- Objective: Distinguish unique patients from repeat admissions for Dementia (extending Query #19).
select
count(*) as total_dementia_admissions,
count(distinct patients.patient_id) as unique_dementia_patients
from patients
join admissions on patients.patient_id = admissions.patient_id
where admissions.diagnosis = "dementia";

-- Bonus Query #3: Clinical Obesity Prevalence Summary (BMI >= 30)
-- Objective: Calculate total and percentage of obese patients using the standard clinical threshold (BMI >= 30), extending Query #33.
select
count(*) as total_patients,
sum(case when weight / ((height/100) * (height/100)) >= 30 then 1 else 0 end) as obese_patients,
round(sum(case when weight / ((height/100) * (height/100)) >= 30 then 1 else 0 end) * 100.0 / count(*), 2) as obesity_rate_pct
from patients;

-- Bonus Query #4: Hospital Length of Stay (LOS) & Same-Day Discharge Analysis
-- Objective: Calculate average length of stay and compare same-day visits vs. multi-day inpatient stays (extending Query #12).
select
count(*) as total_admissions,
round(avg(datediff(discharge_date, admission_date)), 2) as avg_length_of_stay_days,
sum(case when admission_date = discharge_date then 1 else 0 end) as same_day_discharges,
round(sum(case when admission_date = discharge_date then 1 else 0 end) * 100.0 / count(*), 2) as same_day_pct
from admissions;


















