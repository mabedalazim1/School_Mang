USE [KPS_DATA_2023]
GO

CREATE OR ALTER FUNCTION dbo.get_Prim_Final_Term_A_2027
(
    @ar FLOAT,
    @math FLOAT,
    @english FLOAT,
    @science FLOAT,
    @social FLOAT,
    @religion FLOAT,

    @absent_ar BIT,
    @absent_math BIT,
    @absent_english BIT,
    @absent_science BIT,
    @absent_social BIT,
    @absent_religion BIT,

    @grade_group BIT
)
RETURNS NVARCHAR(25)
AS
BEGIN
    DECLARE @average FLOAT;

    -- «·€Ì«» ›Ì √Ì „«œ… „ﬁ——…
    IF (
        @absent_ar = 1 OR
        @absent_math = 1 OR
        @absent_english = 1 OR
        @absent_religion = 1 OR
        (@grade_group = 1 AND
            (@absent_science = 1 OR @absent_social = 1))
    )
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- ‘—ÿ «·œÌ‰: 70% ⁄·Ï «·√ﬁ·
    IF (@religion < 70)
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- ‘—ÿ 50% ⁄·Ï «·√ﬁ· ›Ì «·„Ê«œ «·⁄«œÌ…
    IF (
        @ar < 50 OR
        @math < 50 OR
        @english < 50 OR
        (@grade_group = 1 AND
            (@science < 50 OR @social < 50))
    )
        RETURN N'œÊ‰ «·„” ÊÏ';

    -- Õ”«» „ Ê”ÿ «·„Ê«œ œÊ‰ «·œÌ‰
    IF (@grade_group = 0)
        SET @average = (@ar + @math + @english) / 3.0;
    ELSE
        SET @average = (@ar + @math + @english + @science + @social) / 5.0;

    -- «· ﬁœÌ— «·‰Â«∆Ì
    IF (@average < 50) RETURN N'œÊ‰ «·„” ÊÏ';
    IF (@average < 65) RETURN N'„ﬁ»Ê·';
    IF (@average < 75) RETURN N'ÃÌœ';
    IF (@average < 85) RETURN N'ÃÌœ Ãœ«';

    RETURN N'„„ «“';
END;
GO