-- THIS GIVES THE NUMBER OF RECORDS FOR EACH
SELECT COUNT(*) AS ProductionRecords
FROM dbo.Production;

SELECT COUNT(*) AS QualityRecords
FROM dbo.Quality_Inspections;

SELECT COUNT(*) AS DowntimeRecords
FROM dbo.Downtime_Events;

SELECT COUNT(*) AS MaterialRecords
FROM dbo.Material_Transactions;

SELECT COUNT(*) AS MachineRecords
FROM dbo.Machine_Master;



/* Although CAN_LINE_01 recorded the highest production volume, CAN_LINE_02 performed slightly better against its assigned production target.

CAN_LINE_02 achieved 94.39%, compared with 94.17% for CAN_LINE_01.

This means CAN_LINE_02 demonstrated marginally better target achievement, despite producing fewer cans.*/

SELECT
    LineID,
    SUM(TotalProducedCans) AS Total_Production,
    SUM(TargetCans) AS Production_Target,
    SUM(TargetCans)-SUM(TotalProducedCans) AS Production_Gap
FROM dbo.Production
GROUP BY LineID;



SELECT
LineID,
SUM(TargetCans) AS Production_Target,
SUM(TotalProducedCans) AS Actual_Production,

CAST(
    SUM(TotalProducedCans) * 100.0 /
    NULLIF(SUM(TargetCans), 0)
    AS DECIMAL(10,2)
) AS Achievement_Percentage
FROM dbo.Production
GROUP BY LineID
ORDER BY Achievement_Percentage DESC;

/* 
CAN_LINE_01 recorded the highest number of rejected cans (230,372), 
while CAN_LINE_02 recorded the highest rejection rate (1.56%). 
This suggests that CAN_LINE_02 has a marginally
higher rejection proportion despite its lower production volume.
The difference between 1.55% and 1.56% is very small (0.01 percentage points). 
We shouldn't conclude CAN_LINE_02 as significantly worse without further investigation.
*/

SELECT
LineID,
SUM(TotalProducedCans) AS Total_Produced,
SUM(RejectedCans) AS Total_Rejected,

CAST(
    SUM(RejectedCans) * 100.0 /
    NULLIF(SUM(TotalProducedCans), 0)
    AS DECIMAL(10,2)
) AS Rejection_Rate
FROM dbo.Production
GROUP BY LineID
ORDER BY Rejection_Rate DESC;



SELECT
Shift,
SUM(TotalProducedCans) AS Total_Produced,
SUM(GoodCans) AS Good_Cans,
SUM(RejectedCans) AS Rejected_Cans,

CAST(
    SUM(GoodCans) * 100.0 /
    NULLIF(SUM(TotalProducedCans), 0)
    AS DECIMAL(10,2)
) AS First_Pass_Yield
FROM dbo.Production
GROUP BY Shift
ORDER BY Good_Cans DESC;


/*
Although CAN_LINE_01 recorded more production rejections (230,372)
than CAN_LINE_02 (212,348), CAN_LINE_02 had a slightly higher sample defect rate (2.05% against 2.04%).

This suggests that CAN_LINE_02 has a marginally higher proportion of defects within its inspected samples,
despite producing fewer cans.

The difference between the two defect rates is only 0.01 percentage points.
Therefore, neither line can conclusively be described as having significantly 
poorer quality based on these figures alone.
*/

WITH QualitySummary AS (
SELECT
ProductionID,
SUM(SampleSize) AS Total_Inspected,
SUM(DefectCount) AS Total_Sampled_Defects
FROM dbo.Quality_Inspections
GROUP BY ProductionID
)

SELECT
P.LineID,

SUM(P.TotalProducedCans) AS Total_Produced,

SUM(P.RejectedCans) AS Production_Rejections,

SUM(Q.Total_Inspected) AS Total_Inspected,

SUM(Q.Total_Sampled_Defects) AS Sampled_Defects,

CAST(
    SUM(Q.Total_Sampled_Defects) * 100.0 /
    NULLIF(SUM(Q.Total_Inspected), 0)
    AS DECIMAL(10,2)
) AS Sample_Defect_Rate
FROM dbo.Production P

LEFT JOIN QualitySummary Q
ON P.ProductionID = Q.ProductionID

GROUP BY P.LineID;



/*
Mechanical failures, changeovers and quality holds collectively account for:

66.12% of total production downtime.

This means approximately two-thirds of recorded downtime comes from these three categories.

Management should prioritise these areas when developing operational improvement strategies.
*/

SELECT
DowntimeCategory,
COUNT(*) AS Number_Of_Events,
SUM(DurationHours) AS Total_Downtime_Hours,

CAST(
    SUM(DurationHours) * 100.0 /
    NULLIF(
        SUM(SUM(DurationHours)) OVER (), 0
    )
    AS DECIMAL(10,2)
) AS Downtime_Contribution_Percentage
FROM dbo.Downtime_Events

GROUP BY DowntimeCategory

ORDER BY Total_Downtime_Hours DESC;








SELECT
ProductionID,
LineID,
Shift,
TargetCans,
TotalProducedCans,
CAST(
TotalProducedCans * 100.0 /
NULLIF(TargetCans, 0)
AS DECIMAL(10,2)
) AS Achievement_Percentage,

CASE
    WHEN TotalProducedCans * 100.0 /
         NULLIF(TargetCans, 0) >= 95
        THEN 'Excellent'

    WHEN TotalProducedCans * 100.0 /
         NULLIF(TargetCans, 0) >= 90
        THEN 'Good'

    ELSE 'Poor'
END AS Performance_Status
FROM dbo.Production;



WITH ProductionPerformance AS
(
SELECT
ProductionID,
ProductionDate,
LineID,
Shift,
TargetCans,
TotalProducedCans,

    CAST(
        TotalProducedCans * 100.0 /
        NULLIF(TargetCans, 0)
        AS DECIMAL(10,2)
    ) AS Achievement_Percentage

FROM dbo.Production
)

SELECT *
FROM ProductionPerformance
WHERE Achievement_Percentage < 90
ORDER BY Achievement_Percentage ASC;






WITH LinePerformance AS
(
SELECT
LineID,
SUM(TargetCans) AS Total_Target,
SUM(TotalProducedCans) AS Total_Produced,

    SUM(TotalProducedCans) * 100.0 /
    NULLIF(SUM(TargetCans), 0) AS Achievement_Percentage

FROM dbo.Production
GROUP BY LineID
)

SELECT
LineID,
Total_Target,
Total_Produced,
CAST(Achievement_Percentage AS DECIMAL(10,2))
AS Achievement_Percentage,

RANK() OVER (
    ORDER BY Achievement_Percentage DESC
) AS Performance_Rank
FROM LinePerformance;