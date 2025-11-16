create database forensicdbs;

select * from access_logs_large;
select * from call_records_large;
select * from forensic_events_large;
select * from suspects_large;


SELECT S.suspect_id,  A.log_id,  name, access_time, door_accessed, success_flag, role, relation_to_victim, alibi
FROM suspects_large as S
INNER JOIN access_logs_large AS A
ON S.suspect_id = A.suspect_id
WHERE a.door_accessed IN ('Vault Room', 'Vault Hallway','library' 'garden exist', 'kitchen', 'Office', 'Master Bedroom')
        AND a.success_flag = 'True'
		AND a.access_time BETWEEN '2025-06-01 19:56:00' AND '2025-06-01 20:01:00'
        AND s.alibi IN ('At home', 'with niece', 'hotel room', 'at hospital', 'in the garden', 'with a friend', 'in the library', 'in gallery', 'on duty', 'Left early')
ORDER BY  access_time  ASC;




-- 1. Identify successful accesses to key rooms near gunshot time
SELECT
    a.suspect_id, s.name, a.access_time, a.door_accessed, s.alibi, s.role, s.relation_to_victim
FROM access_logs_large a
JOIN  suspects_large s ON a.suspect_id = s.suspect_id
WHERE a.door_accessed IN ('Vault Room', 'Vault Hallway', 'Office', 'Master Bedroom')
    AND a.success_flag = 'True'
    AND a.access_time BETWEEN '2025-06-01 19:55:00' AND '2025-06-01 20:05:00'
    AND s.alibi IN ('At home', 'Left early', '', 'Unknown', '—')
ORDER BY access_time ASC;



with suspects as  (select S.suspect_id,  A.log_id, name, access_time, door_accessed, success_flag, role, relation_to_victim, alibi
from suspects_large as S
join access_logs_large as A
on S.suspect_id = A.suspect_id) 
select * from suspects
 left join call_records_large as C
on suspects.suspect_id = C.suspect_id 
WHERE door_accessed IN ('Vault Room', 'Vault Hallway','library' 'garden exist', 'kitchen', 'Office', 'Master Bedroom')
        AND success_flag = 'True'
		AND access_time BETWEEN '2025-06-01 19:56:00' AND '2025-06-01 20:01:00'
        AND alibi IN ('At home', 'with niece', 'hotel room', 'at hospital', 'in the garden', 'with a friend', 'in the library', 'in gallery', 'on duty', 'Left early')
ORDER BY access_time ASC;

SELECT * from saless
where age is null


