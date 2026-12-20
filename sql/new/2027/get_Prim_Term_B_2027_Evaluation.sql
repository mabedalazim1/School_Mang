USE [KPS_DATA_2023]
GO

CREATE OR ALTER FUNCTION [dbo].[get_Prim_Term_B_1_2_3_2027_Evaluation]
(
    @ar_degree       TINYINT,
    @math_degree     TINYINT,
    @english_degree  TINYINT,
    @religion_degree TINYINT,

    @absent_ar       BIT,
    @absent_math     BIT,
    @absent_english  BIT,
    @absent_religion BIT,

    @test_ar         FLOAT,
    @test_math       FLOAT,
    @test_english    FLOAT,
    @test_religion   FLOAT
)
RETURNS NVARCHAR(25)
AS
BEGIN
    DECLARE @return_value NVARCHAR(25);
    DECLARE @total_degree FLOAT;

    -- «·√Ê·ÊÌ… «·√Ê·Ï: «·€Ì«» ›Ì √Ì „«œ…
    IF (
        @absent_ar = 1 OR
        @absent_math = 1 OR
        @absent_english = 1 OR
        @absent_religion = 1
    )
        SET @return_value = N'œÊ‰ «·„” ÊÏ';

    -- «·√Ê·ÊÌ… «·À«‰Ì…: «·Õ’Ê· ⁄·Ï √ﬂÀ— „‰ 18 ›Ì ﬂ· «Œ »«—
    ELSE IF (
        ISNULL(@test_ar, 0) <= 18 OR
        ISNULL(@test_math, 0) <= 18 OR
        ISNULL(@test_english, 0) <= 18 OR
        ISNULL(@test_religion, 0) <= 18
    )
        SET @return_value = N'œÊ‰ «·„” ÊÏ';

    -- «·√Ê·ÊÌ… «·À«·À…: «·œÌ‰ „‰ 70 ›√ﬂÀ—
    ELSE IF (@religion_degree / 2.0 < 70)
        SET @return_value = N'œÊ‰ «·„” ÊÏ';

    ELSE
    BEGIN
        -- „Ã„Ê⁄ 3 „Ê«œ ›ﬁÿ »⁄œ «·ﬁ”„… ⁄·Ï 2
        SET @total_degree =
        (
            (@ar_degree / 2.0) +
            (@math_degree / 2.0) +
            (@english_degree / 2.0)
        ) / 3.0;

        --  ÕœÌœ «· ﬁœÌ—
        IF (@total_degree < 50)
            SET @return_value = N'œÊ‰ «·„” ÊÏ';

        ELSE IF (@total_degree < 65)
            SET @return_value = N'„ﬁ»Ê·';

        ELSE IF (@total_degree < 75)
            SET @return_value = N'ÃÌœ';

        ELSE IF (@total_degree < 85)
            SET @return_value = N'ÃÌœ Ãœ«';

        ELSE
            SET @return_value = N'„„ «“';
    END

    RETURN @return_value;
END;
GO