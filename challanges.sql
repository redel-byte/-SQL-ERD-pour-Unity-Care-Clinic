-- CRUD Operations : Insérer un nouveau patient nommé "Alex Johnson", né le 15 juillet 1990, de sexe masculin, avec le numéro de téléphone "1234567890".
INSERT INTO
    patient (
        first_name,
        last_name,
        gender,
        date_of_birth,
        email
    )
VALUES
    (
        'Alex',
        'Johnson',
        'Male',
        '1990-07-15',
        '1234567890'
    );

-- SELECT Statement : Récupérez tous les départements avec leurs emplacements.
SELECT
    department_name,
    location
FROM
    departments;

-- ORDER BY Clause : Trier les patients par date de naissance Listez tous les patients, triés par date de naissance dans l'ordre croissant.
select
    *
from
    patient
order by
    date_of_birth
    -- Filtrer les patients uniques par sexe (DISTINCT) Récupérez tous les sexes des patients enregistrés, sans doublons.
select DISTINCT
    gender
from
    patient;

-- LIMIT Clause : Obtenir les 3 premiers médecins Récupérez les trois premiers médecins dans la table doctors.
SELECT
    *
from
    doctors
LIMIT
    3;

-- WHERE Clause : Patients nés après 2000 Récupérez les informations des patients nés après l'année 2000.
select
    *
from
    patient
WHERE
    YEAR (date_of_birth) > 2000;

-- Logical Operators : Médecins dans des départements spécifiques Récupérez les médecins des départements "Cardiology" et "Neurology".
SELECT
    *
from
    doctors
WHERE
    specialization = 'Cardiologist'
    OR specialization = 'Neurologist';

-- Special Operators : Vérifier des plages de dates Listez les admissions entre le 1er décembre et le 7 décembre 2024.
SELECT * 
FROM admissions 
WHERE date_admission BETWEEN '2024-12-01' AND '2024-12-07';

-- Conditional Expressions : Nommer les catégories d'âge des patients Ajoutez une colonne catégorisant les patients en "Enfant", "Adulte", ou "Senior" selon leur âge.

SELECT *,
CASE  
  WHEN DATEDIFF(CURDATE() ,date_of_birth) < 13 THEN 'Child'
  WHEN DATEDIFF(CURDATE(),date_of_birth) BETWEEN 13 AND 19 THEN 'Teenager'  
  WHEN DATEDIFF(CURDATE(),date_of_birth) BETWEEN 20 AND 64 THEN 'Adult'
  ELSE 'Senior'
END AS CATEGORIES
FROM patient;

-- Aggregate Functions : Nombre total de rendez-vous Comptez le nombre total de rendez-vous enregistrés.

select count(appointment_id) from appointments

-- COUNT avec GROUP BY : Comptez le nombre de médecins dans chaque département.

select count(*) as number_of,department_id from doctors group by department_id

-- AVG : Calculez l'âge moyen des patients.

SELECT AVG(DATEDIFF(CURDATE(),date_of_birth) / 365.25) from patient;

-- MAX : Dernier rendez-vous Trouvez la date et l'heure du dernier rendez-vous enregistré.

SELECT appointment_date,appointment_id
FROM appointments
WHERE (SELECT MAX(appointment_date) FROM appointments)
ORDER BY appointment_id DESC;

-- SUM : Total des admissions par chambre Calculez le total des admissions pour chaque chambre.
SELECT 
    room_id,
    COUNT(*) AS total_admissions
FROM admissions
GROUP BY room_id;

-- Constraints : Vérifier les patients sans e-mail Récupérez tous les patients dont le champ email est vide.
SELECT *
FROM patient
WHERE email IS NULL OR email = '';

-- Jointure : Liste des rendez-vous avec noms des médecins et patients Récupérez les rendez-vous avec les noms des médecins et des patients.
SELECT 
    appointments.appointment_id,
    appointments.appointment_date,
    appointments.appointment_time,
    CONCAT(doctors.first_name, ' ', doctors.last_name) AS doctor_name,
    CONCAT(patient.first_name, ' ', patient.last_name) AS patient_name
FROM appointments
JOIN doctors ON appointments.doctor_id = doctors.doctor_id
JOIN patient ON appointments.patient_id = patient.patient_id;

-- DELETE : Supprimez tous les rendez-vous programmés avant 2024.
DELETE FROM appointments
WHERE appointment_date < '2024-01-01';

-- UPDATE : Changez le nom du département "Oncology" en "Cancer Treatment".
UPDATE departments
SET department_name = 'Cancer Treatment'
WHERE department_name = 'Oncology';

-- HAVING Clause : Patients par sexe avec au moins 2 entrées Listez les genres ayant au moins deux patients.

SELECT 
    gender,
    COUNT(*) AS total_patients
FROM patient
GROUP BY gender
HAVING COUNT(*) >= 2;

-- Créer une vue : Admissions actives Créez une vue listant toutes les admissions en cours.

CREATE VIEW active_admissions AS
SELECT *
FROM admissions
WHERE discharge_date IS NULL;
