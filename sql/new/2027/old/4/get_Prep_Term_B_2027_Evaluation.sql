USE [KPS_DATA_2023]
GO

CREATE OR ALTER FUNCTION dbo.get_Prep_Term_B_2027_Evaluation
(
    @degree TINYINT,
    @absent BIT,
    @test_degree FLOAT,
    @is_religion TINYINT
)
RETURNS NVARCHAR(25)
AS
BEGIN
    DECLARE @final_degree FLOAT;

    SET @final_degree = @degree / 2.0;

    -- «·€Ì«»
    IF (@absent = 1)
        RETURN N'€«∆»';

    -- ‘—ÿ «·«Œ »«—: 30% „‰ 30 = 9 œ—Ã« 
    IF (ISNULL(@test_degree, 0) < 9)
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- ‘—ÿ «·‰Ã«Õ ›Ì «·œÌ‰
    IF (@is_religion = 1 AND @final_degree < 70)
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- ‘—ÿ «·‰Ã«Õ ›Ì »«ﬁÌ «·„Ê«œ
    IF (@is_religion <> 1 AND @final_degree < 50)
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- «· ﬁœÌ—« 
    IF (@final_degree < 65)
        RETURN N'„ﬁ»Ê·';

    IF (@final_degree < 75)
        RETURN N'ÃÌœ';

    IF (@final_degree < 90)
        RETURN N'ÃÌœ Ãœ«';

    RETURN N'„„ «“';
END;
GO