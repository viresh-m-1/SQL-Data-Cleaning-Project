--amend datasets to appropriate database name for testing--
USE datasets;

--remove columns that serve no purpose--
ALTER TABLE Salaries_dirty_data DROP COLUMN Notes;
ALTER TABLE Salaries_dirty_data DROP COLUMN Status;
ALTER TABLE Salaries_dirty_data DROP COLUMN Agency;
ALTER TABLE Salaries_dirty_data DROP COLUMN BloodType;

--update column names for readability and usage in queries--
EXECUTE sp_rename 'dbo.Salaries_dirty_data.Id','Employee_ID'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.EmployeeName_1','Employee_Name'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.JobTitle','Job_Title'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.BasePay','Base_Pay'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.OvertimePay','Overtime_Pay'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.OtherPay','Other_Pay'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.Year','Years'
EXECUTE sp_rename 'dbo.Salaries_dirty_data.AnnualBonus','Annual_Bonus'

--move non-dupes into new table--
SELECT TOP (300000) * INTO salaries FROM Salaries_dirty_data;

SELECT * FROM salaries
ORDER BY Employee_Id ASC;

--updating employee names--
UPDATE salaries SET Employee_Name = REPLACE(Employee_Name, '  ',' ')
UPDATE salaries SET Employee_Name = REPLACE(Employee_Name, ' Ii',' II')

--finding unique job titles to amend and replace for consistency--
SELECT DISTINCT(Job_Title) FROM salaries
ORDER BY Job_Title ASC

--updating job titles --

UPDATE salaries SET Job_Title = RTRIM(Job_Title);

--Unnecessary elements or details of titles--
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX(',',Job_Title)),'')
WHERE Job_Title LIKE '%,%';

UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('-',Job_Title)),'')
WHERE Job_Title LIKE '%-%';

UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('(',Job_Title)),'')
WHERE Job_Title LIKE '%(%';

UPDATE salaries SET Job_Title = REPLACE(Job_Title, '/',' & ')
WHERE Job_Title LIKE '%/%';

UPDATE salaries SET Job_Title = REPLACE(Job_Title, '  ',' ');

UPDATE salaries SET Job_Title = REPLACE(Job_Title, '.','');

--Roman numerals--
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Vi',' VI')
WHERE RIGHT(Job_Title,2) = 'Vi';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Vii',' VII')
WHERE RIGHT(Job_Title,3) = 'Vii';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Ix',' IX')
WHERE RIGHT(Job_Title,2) = 'Ix';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xi',' XI')
WHERE RIGHT(Job_Title,2) = 'Xi';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xii',' XII')
WHERE RIGHT(Job_Title,3) = 'Xii';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xiii',' XIII')
WHERE RIGHT(Job_Title,4) = 'Xiii';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xiv',' XIV')
WHERE RIGHT(Job_Title,3) = 'Xiv';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xv',' XV')
WHERE RIGHT(Job_Title,2) = 'Xv';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xvi',' XVI')
WHERE RIGHT(Job_Title,3) = 'Xvi';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Xvii',' XVII')
WHERE RIGHT(Job_Title,4) = 'Xvii';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Iii',' III');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Iv',' IV');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Ii',' II');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, '1',' I');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' 2',' II');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' 3',' III');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' 4',' IV');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'iii',' III');

--Typos--
UPDATE salaries SET Job_Title = REPLACE(Job_Title, '''S','''s');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Mgr','Manager');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Adm.','Admin');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Airport Emerg Planning Coord','Airport Emergency Planning Coordinator');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Sprv','Supervisor ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Aprntc','Apprentice ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Statnry','Stationary ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Const ','Construction ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Cnsvrt ','Conservator ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Musm ','Museum ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Chf ','Chief ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Asst ','Assistant ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Asst.','Assistant ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Assoc ','Associate ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dept ','Department ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dep.','Deputy ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Svcs ','Services ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Wrk ','Work ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Comm ','Commission ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Maint ','Maintenance ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Wrk ','Work ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Admin ','Administrative ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Adm','Administrator')
WHERE RIGHT(Job_Title,3) = 'Adm';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Asr','Assessor')
WHERE RIGHT(Job_Title,3) = 'Asr';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Asr','Assessor')
WHERE LEFT(Job_Title,3) = 'Asr';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Prnpl ','Principal ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dir ','Director ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dir.','Director ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Clrk.','Clerk ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Svc ','Service ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Supv ','Supervisor ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Acpo','Acupuncturist');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Sup','Supervisor')
WHERE RIGHT(Job_Title,3) = 'sup';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Is ', 'IT ')
WHERE LEFT(Job_Title,2) = 'Is ';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'It ', 'IT ')
WHERE LEFT(Job_Title,2) = 'It ';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Eng', 'Engineer')
WHERE RIGHT(Job_Title,3) = 'Eng';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Engr', 'Engineer')
WHERE RIGHT(Job_Title,4) = 'Engr';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Chf', 'Chief')
WHERE RIGHT(Job_Title,3) = 'Chf';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Ofc', 'Officer')
WHERE Job_Title LIKE '%Ofc%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Invstgtor', 'Investigator');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Clk', 'Clerk');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'cnsrvt', 'Conservator');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Wrkr', 'Worker')
WHERE RIGHT(Job_Title,4) LIKE 'wrkr';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Wrk', 'Worker')
WHERE RIGHT(Job_Title,3) LIKE 'wrk';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Bd', 'Board');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Brd', 'Board');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Bldg', 'Building');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Bldgs', 'Building');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Supt','Support');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Mbr','Member');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Scty','Society');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Supv ','Supervisor ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'capt', 'Captain')
WHERE RIGHT(Job_Title,4) LIKE 'Capt';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Cfdntal','Confidential');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Adlt','Adult');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Prob ','Probation ');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' And ',' & ')
WHERE Job_Title LIKE '% And %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Wit ',' Witness ')
WHERE Job_Title LIKE '% Wit %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Atty','Attorney');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Attry','Attorney');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Dist ',' Distribution ')
WHERE Job_Title LIKE '% Dist %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Battlion','Battalion');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, ' Med ',' Medical ')
WHERE Job_Title LIKE '% Med %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Of','Officer')
WHERE RIGHT(Job_Title,2) = 'Of';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dep ','Deputy ')
WHERE Job_Title LIKE '%Dep %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, '&',' & ')
WHERE Job_Title LIKE '%&%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Div','Division')
WHERE Job_Title LIKE '%Div %';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dir','Director')
WHERE Job_Title LIKE '%Dir%' AND Job_Title NOT LIKE '%Director%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Asst','Assistant')
WHERE Job_Title LIKE ('%Asst%');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Coord','Coordinator')
WHERE Job_Title LIKE '%Coord%' AND Job_Title NOT LIKE '%Coordinator%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('mg',Job_Title), 4),'Management')
WHERE Job_Title LIKE '%mg%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Sctry','Secretary')
WHERE Job_Title LIKE ('%Sctry%');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Emp','Employment')
WHERE Job_Title LIKE ('%Emp%') AND Job_Title NOT LIKE '%Employment%' AND Job_Title NOT LIKE '%Employee%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Spec','Specialist')
WHERE Job_Title LIKE ('%Spec%') AND Job_Title NOT LIKE '%Inspec%' AND Job_Title NOT LIKE '%Special%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('sys',Job_Title), 4),'Systems ')
WHERE Job_Title LIKE ('%sys%') AND Job_Title NOT LIKE '%system%' AND Job_Title NOT LIKE '%Special%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('Ct',Job_Title), 3),'Court ')
WHERE Job_Title LIKE ('%ct %') AND Job_Title NOT LIKE '%[a-z]ct%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Tech','Technician')
WHERE Job_Title LIKE ('%Tech%') AND Job_Title NOT LIKE '%Techn%' AND Job_Title NOT LIKE '%[a-z]tech%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Comp','Computer')
WHERE Job_Title LIKE ('% Comp %');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'App','Application')
WHERE Job_Title LIKE ('% App %');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Depty Sealer Of Weights & Meas', 'Deputy Sealer Of Weights & Measures');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Deputy Chief Of Deputyartment','Deputy Chief Of Department');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Director of Act','Director of Activities')
WHERE Job_Title NOT LIKE '%Director of Activities%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Dist Attorney Investigator', 'District Attorney Investigator');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Electric Instrumentation Technician Water Poll', 'Electric Instrumentation Technician Water Pollution')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Electrl Trnst Mech','Electrical Transit Mechanic')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Traf S','Traffic S')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('Elect',Job_Title), 3),'Technician')
WHERE Job_Title LIKE ('%Tech%') AND Job_Title NOT LIKE '%Techn%' AND Job_Title NOT LIKE '%[a-z]tech%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('Superv',Job_Title)),'Supervisor')
WHERE Job_Title LIKE ('%Superv%') AND Job_Title NOT LIKE '%Supervisor%' AND Job_Title NOT LIKE '%Supervising%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Gen Manager','General Manager');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Govrnmt & Publ Affairs Manager','Government & Public Affairs Manager');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Equip','Equipment')
WHERE Job_Title LIKE '%Equip%' AND Job_Title NOT LIKE '%Equipment%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Ops','Operations')
WHERE Job_Title LIKE '% Ops%' AND Job_Title NOT LIKE '%Operations%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Eng & Arch & Landscape Arch Sr','Engineering Architect & Landscape Architect Senior');
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'hlth','Health')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Insp','Inspector')
WHERE Job_Title LIKE '%Insp%' AND Job_Title NOT LIKE '%Inspector%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'prg','Program')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Lieut','Lieutenant')
WHERE Job_Title LIKE '%Lieut%' AND Job_Title NOT LIKE '%Lieutenant%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Mech','Mechanic')
WHERE Job_Title LIKE '%Mech%' AND Job_Title NOT LIKE '%Mechanic%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'spc','Specialist')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'anl','Analyst')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'spc','Specialist')
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('dev',Job_Title), 4),'Development')
WHERE Job_Title LIKE '%dev%' AND Job_Title NOT LIKE '%Development%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title, SUBSTRING(Job_Title,CHARINDEX('Ex',Job_Title), 3),'Executive')
WHERE Job_Title LIKE ('%Ex%') AND Job_Title NOT LIKE '%Executive%' AND Job_Title NOT LIKE '%Ex[a-z]%';
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Employee Relations Representat', 'Employee Relations Representative')
WHERE Job_Title LIKE '%Representat%' AND Job_Title NOT LIKE '%Representative%'
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Repres', 'Representative')
WHERE Job_Title LIKE '%Repres%' AND Job_Title NOT LIKE '%Representative%'
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Perf', 'Performance')
WHERE Job_Title LIKE '%perf%' AND Job_Title NOT LIKE '%perf[a-z]%'
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'pr', 'Principal')
WHERE Job_Title LIKE '%pr %'
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Publ Service Aide','Public Service Aide')
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Ps Aide Health Services','Public Service Aide Health Services')
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'Ps Aide To PrOfficer','Public Service Aide To Principal Officer')
UPDATE salaries SET Job_Title = REPLACE(Job_Title,'sr','Senior ')
WHERE Job_Title LIKE '%sr%'
UPDATE salaries SET Job_Title = REPLACE(Job_Title, 'Sup','Supervising')
WHERE Job_Title LIKE '%sup %'

--removing all remaining numbers--
UPDATE salaries SET JOB_Title = REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE (Job_Title, '0', ''),'1', ''),'2', ''),'3', ''),'4', ''),'5', ''),'6', ''),'7', ''),'8', ''),'9', '')

--removing all remaining whitespace after typos corrected--
UPDATE salaries SET Job_Title = RTRIM(Job_Title);
UPDATE salaries SET Job_Title = REPLACE(Job_Title, '  ',' ');

--
SELECT * FROM salaries
ORDER BY Base_Pay

--Converting to decimal to remove trailing decimals--
ALTER TABLE salaries ALTER COLUMN Base_Pay DECIMAL(10,2)
ALTER TABLE salaries ALTER COLUMN Overtime_Pay DECIMAL(10,2)
ALTER TABLE salaries ALTER COLUMN Other_Pay DECIMAL(10,2)
ALTER TABLE salaries ALTER COLUMN Benefits DECIMAL(10,2)
ALTER TABLE salaries ALTER COLUMN Annual_Bonus DECIMAL(10,2)
