
USE [KPS_DATA_2023]
GO

CREATE OR ALTER VIEW [dbo].[V_total_analysis_2027]
AS

SELECT 
    t.std_code,
    t.studentName,
    t.Grade_Id,
    t.Year_Id,
    t.Religion_Id,
    x.SubjectName,
    x.Term_Id,
    x.SubjectDegree,
    x.SortOrder

FROM dbo.totals t

CROSS APPLY
(
    VALUES

    -- ⁄—»Ì
    (1,N'⁄—»Ì',1,t.ar_A),
    (1,N'⁄—»Ì',2,t.ar_B / 2.0),

    -- —Ì«÷Ì« 
    (3,N'—Ì«÷Ì« ',1,t.math_A),
    (3,N'—Ì«÷Ì« ',2,t.math_B / 2.0),

    -- ⁄·Ê„ /  Êﬂ« ”Ê
    (5,CASE WHEN t.Grade_Id BETWEEN 1 AND 3
            THEN N' Êﬂ« ”Ê' ELSE N'⁄·Ê„' END,1,t.scince_A),

    (5,CASE WHEN t.Grade_Id BETWEEN 1 AND 3
            THEN N' Êﬂ« ”Ê' ELSE N'⁄·Ê„' END,2,t.scince_B / 2.0),

    -- œ—«”«  / „»œ∆Ï
    (6,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN N'„»œ∆Ï' ELSE N'œ—«”« ' END,
        1,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN t.social_A * 10.0
             ELSE t.social_A END),

    (6,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN N'„»œ∆Ï' ELSE N'œ—«”« ' END,
        2,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN t.social_B * 5.0
             ELSE t.social_B / 2.0 END),

    -- «‰Ã·Ì“Ì
    (4,N'«‰Ã·Ì“Ï',1,t.english_A),
    (4,N'«‰Ã·Ì“Ï',2,t.english_B / 2.0),

    -- œÌ‰
    (2,N'œÌ‰',1,t.dain_A),
    (2,N'œÌ‰',2,t.dain_B / 2.0),

    --  ﬂ‰Ê·ÊÃÌ« / ‰Â«∆Ï
    (7,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN N'‰Â«∆Ï' ELSE N' ﬂ‰Ê·ÊÃÌ«' END,
        1,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN t.tocnolegy_A * 10.0
             ELSE t.tocnolegy_A END),

    (7,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN N'‰Â«∆Ï' ELSE N' ﬂ‰Ê·ÊÃÌ«' END,
        2,
        CASE WHEN t.Grade_Id IN (1,2)
             THEN t.tocnolegy_B * 5.0
             ELSE t.tocnolegy_B / 2.0 END),

    -- „Â«—«  Õ”» «·’›
    (8,
        CASE
            WHEN t.Grade_Id BETWEEN 1 AND 3 THEN N'»œ‰Ì…'
            WHEN t.Grade_Id BETWEEN 4 AND 6 THEN N'„Â«—« '
            WHEN t.Grade_Id IN (7,8) THEN N'›‰Ì…'
            ELSE N'„Â«—« -›‰Ì…'
        END,
        1,t.maharat_A),

    (8,
        CASE
            WHEN t.Grade_Id BETWEEN 1 AND 3 THEN N'»œ‰Ì…'
            WHEN t.Grade_Id BETWEEN 4 AND 6 THEN N'„Â«—« '
            WHEN t.Grade_Id IN (7,8) THEN N'›‰Ì…'
            ELSE N'„Â«—« -›‰Ì…'
        END,
        2,t.maharat_B / 2.0)

) x (SortOrder, SubjectName, Term_Id, SubjectDegree)

WHERE t.Grade_Id < 10
  AND t.Year_Id > 5
  AND NOT (
      t.Grade_Id = 3
      AND x.SortOrder IN (6,7)
  );
GO
