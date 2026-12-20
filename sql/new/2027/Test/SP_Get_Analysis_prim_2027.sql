USE [KPS_DATA_2023]
GO

CREATE OR ALTER PROCEDURE [dbo].[SP_Get_Analysis_prim_2027]
(
    @Year_Id INT,
    @Grade_Id INT,
    @Term_Id INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CASE
            WHEN SubjectName = N'œÌ‰' AND Religion_Id = 1
                THEN N'œÌ‰ («”·«„Ï)'
            WHEN SubjectName = N'œÌ‰' AND Religion_Id = 2
                THEN N'œÌ‰ („”ÌÕÏ)'
            ELSE SubjectName
        END AS SubjectName,

        COUNT(*) AS [≈Ã„«·Ì «·ÿ·«»],

        COUNT(CASE
            WHEN SubjectDegree < 50 THEN 1
        END) AS [œÊ‰ «·„” ÊÏ],

        COUNT(CASE
            WHEN SubjectDegree >= 50
             AND SubjectDegree < 65 THEN 1
        END) AS [„ﬁ»Ê·],

        COUNT(CASE
            WHEN SubjectDegree >= 65
             AND SubjectDegree < 75 THEN 1
        END) AS [ÃÌœ],

        COUNT(CASE
            WHEN SubjectDegree >= 75
             AND SubjectDegree < 85 THEN 1
        END) AS [ÃÌœ Ãœ«],

        COUNT(CASE
            WHEN SubjectDegree >= 85 THEN 1
        END) AS [„„ «“],

        Grade_Id,
        Term_Id

    FROM dbo.V_total_analysis_2027

    WHERE Year_Id = @Year_Id
      AND Grade_Id = @Grade_Id
      AND Term_Id = @Term_Id
      AND SubjectDegree IS NOT NULL

    GROUP BY
        SortOrder,
        Grade_Id,
        Term_Id,
        CASE
            WHEN SubjectName = N'œÌ‰' AND Religion_Id = 1
                THEN N'œÌ‰ («”·«„Ï)'
            WHEN SubjectName = N'œÌ‰' AND Religion_Id = 2
                THEN N'œÌ‰ („”ÌÕÏ)'
            ELSE SubjectName
        END

    ORDER BY SortOrder;

END
GO