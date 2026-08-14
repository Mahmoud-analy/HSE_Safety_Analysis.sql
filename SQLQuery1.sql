-- تم استدعاء اول سطرين من كل جدول للتاكد من ان الجداول تحتوى ع البيانات
SELECT TOP 2* FROM [HSE_Dataset_Incident Register];
SELECT TOP 2* FROM [HSE_Dataset_Safety Observations_]
SELECT TOP 2* from [HSE_Dataset3_Training Records_];
-- حساب اجمالى الحوادث
select 
	Department ,
	count(*) as Total_Incidents
from [HSE_Dataset_Incident Register]
group by Department
order by Total_Incidents desc;
/*ملاحظات 
1- nullوجود خلايا 
2- ops+ operationsكتابة  
3-construction  كتابة بخط صغير 
4-N/A القيم */
--معالجة وتنظيف البيانات 
SELECT
  case 
	WHEN Department='ops' then 'Operations'
	when Department='construction' then 'Construction'
	when Department is null or Department='N/A' THEN 'Unknown'
	else upper(left(Department,1))+lower(SUBSTRING(Department,2,len(Department)))
	end as Cleaned_Department,
	count(*) as Total_Incidents
	from [HSE_Dataset_Incident Register]
group by 
case 
    WHEN Department='ops' then 'Operations'
	when Department='construction' then 'Construction'
	when Department is null or Department='N/A' THEN 'Unknown'
	else upper(left(Department,1)) + lower(SUBSTRING(Department,2,len(Department)))
	end 
order by Total_Incidents desc;
--حساب حجم الخسائر البشرية والمادية (الحوادث وأيام الغياب)
select 
	count(incident_ID) AS NUM_INCIDENTS,
	SUM(Days_Lost) as num_losted_Days
from [HSE_Dataset_Incident Register];
-- حساب اكتر اسباب الحوادث
SELECT 
Root_Cause,
count(*) as num_incidents
from [HSE_Dataset_Incident Register]
where Root_Cause is not null
group by Root_Cause
order by num_incidents desc;
--وجود اسماء متشابهه ولكن غير صحيحه ف الكتابة N/A ظهور - 
SELECT 
    CASE 
        WHEN LOWER(Root_Cause) = 'ppe non compliance' THEN 'PPE Non-Compliance'
        WHEN Root_Cause = 'N/A' OR Root_Cause IS NULL THEN 'Unknown'
        ELSE Root_Cause
    END AS Cleaned_Root_Cause,
    COUNT(*) AS num_incidents
FROM [HSE_Dataset_Incident Register]
GROUP BY 
    CASE 
        WHEN LOWER(Root_Cause) = 'ppe non compliance' THEN 'PPE Non-Compliance'
        WHEN Root_Cause = 'N/A' OR Root_Cause IS NULL THEN 'Unknown'
        ELSE Root_Cause
    END
ORDER BY num_incidents DESC;
--حساب عدد الموظفين الراسبين فى تدريبات السلامه
select * 
from [HSE_Dataset3_Training Records_];
select
	Employee_ID,
	Employee_Name,
	Training_Name,
	Status
from [HSE_Dataset3_Training Records_]
where Status='Failed'
--تنظيف اسماء الموظفين + اسم التدريب + الحاله 
SELECT 
    Employee_ID,
    
    -- 1. تنظيف أسماء الموظفين
    CASE 
        WHEN Employee_Name IS NULL OR Employee_Name = 'Unknown' THEN 'Unknown Employee'
        ELSE Employee_Name
    END AS Cleaned_Employee_Name,
    
    -- 2. تنظيف أسماء الدورات التدريبية (تطبيق قاعدة الحرف الأول الكبير والـ N/A)
    CASE 
        WHEN Training_Name = 'N/A' OR Training_Name IS NULL THEN 'Unknown Course'
        WHEN Training_Name = 'ppe awareness' THEN 'PPE Awareness'
        WHEN Training_Name = 'nebosh igc' THEN 'NEBOSH IGC'
        ELSE UPPER(LEFT(Training_Name, 1)) + LOWER(SUBSTRING(Training_Name, 2, LEN(Training_Name)))
    END AS Cleaned_Training_Name,
    
    -- 3. توحيد حالة كلمة Failed
    CASE 
        WHEN LOWER(Status) = 'failed' THEN 'Failed'
        ELSE Status
    END AS Cleaned_Status

FROM [HSE_Dataset3_Training Records_]
WHERE Status = 'failed';

