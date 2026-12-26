USE [KPS_DATA_2023]
GO

CREATE OR ALTER PROCEDURE [dbo].[SP_Get_Analysis_Prim_Term_B_2027]
(
    @Year_Id INT,
    @Grade_Id INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        v.Grade_Id,
        x.SortOrder,
        x.SubjectName AS [«·„«œ…],

        COUNT(COALESCE(x.Evaluation, x.PassEvaluation)) AS [≈Ã„«·Ì «·ÿ·«»],

        SUM(CASE WHEN x.Evaluation = N'€«∆»'
                 THEN 1 ELSE 0 END) AS [€«∆»],

        SUM(CASE WHEN x.Evaluation = N'œÊ‰ «·„” ÊÏ'
                 THEN 1 ELSE 0 END) AS [œÊ‰ «·„” ÊÏ],

        SUM(CASE WHEN x.Evaluation = N'„ﬁ»Ê·'
                 THEN 1 ELSE 0 END) AS [„ﬁ»Ê·],

        SUM(CASE WHEN x.Evaluation = N'ÃÌœ'
                 THEN 1 ELSE 0 END) AS [ÃÌœ],

        SUM(CASE WHEN x.Evaluation = N'ÃÌœ Ãœ«'
                 THEN 1 ELSE 0 END) AS [ÃÌœ Ãœ«],

        SUM(CASE WHEN x.Evaluation = N'„„ «“'
                 THEN 1 ELSE 0 END) AS [„„ «“],

        SUM(
            CASE
                WHEN x.SortOrder IN (6, 7, 9)
                     AND x.PassEvaluation = N'«Ã «“'
                    THEN 1

                WHEN x.SortOrder NOT IN (6, 7, 9)
                     AND x.Evaluation IN
                         (N'„ﬁ»Ê·', N'ÃÌœ', N'ÃÌœ Ãœ«', N'„„ «“')
                    THEN 1

                ELSE 0
            END
        ) AS [«Ã «“],

        SUM(
            CASE
                WHEN x.SortOrder IN (6, 7, 9)
                     AND x.PassEvaluation = N'·„ ÌÃ “'
                    THEN 1

                WHEN x.SortOrder NOT IN (6, 7, 9)
                     AND x.Evaluation = N'œÊ‰ «·„” ÊÏ'
                    THEN 1

                ELSE 0
            END
        ) AS [·„ ÌÃ “]

    FROM dbo.V_Final_Degree_Valuation_2027_A v

    CROSS APPLY
    (
        VALUES
            (1, N'⁄—»Ì', v.arabic_B_Eval, NULL),
            (2, N'—Ì«÷Ì« ', v.math_B_Eval, NULL),
            (3, N'≈‰Ã·Ì“Ì', v.english_B_Eval, NULL),
            (4, N'⁄·Ê„', v.scince_B_Eval, NULL),
            (5, N'œ—«”« ', v.social_B_Eval, NULL),

            (6, N'œÌ‰ ≈”·«„Ì',
                CASE WHEN v.Religion_Id = 1
                     THEN v.dain_Ahsaa_B_Eval END,
                CASE WHEN v.Religion_Id = 1
                     THEN v.dain_B_Eval END),

            (7, N'œÌ‰ „”ÌÕÌ',
                CASE WHEN v.Religion_Id = 2
                     THEN v.dain_Ahsaa_B_Eval END,
                CASE WHEN v.Religion_Id = 2
                     THEN v.dain_B_Eval END),

            (8, N' ﬂ‰Ê·ÊÃÌ«', v.tocnolegy_B_Eval, NULL),

            (9, N'„Â«—« ', NULL, v.badania_maharat_B_Eval)

    ) x (SortOrder, SubjectName, Evaluation, PassEvaluation)

    WHERE
        v.Year_Id = @Year_Id
        AND v.Grade_Id = @Grade_Id
        AND
        (
            (
                v.Grade_Id BETWEEN 1 AND 3
                AND x.SortOrder IN (1, 2, 3, 6, 7)
            )
            OR
            (
                v.Grade_Id BETWEEN 4 AND 6
                AND x.SortOrder IN (1, 2, 3, 4, 5, 6, 7, 8, 9)
            )
        )

    GROUP BY
        v.Grade_Id,
        x.SortOrder,
        x.SubjectName

    ORDER BY
        x.SortOrder;

END
GO
