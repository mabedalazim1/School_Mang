USE [KPS_DATA_2023]
GO

CREATE OR ALTER FUNCTION [dbo].[get_Prim_Pass_2027_Term_B]
(
        @degree FLOAT,
    @test_degree FLOAT,
    @absent BIT,
    @is_religion BIT
)
RETURNS TINYINT
AS
BEGIN
    -- «·€Ì«»
    IF (@absent = 1)
        RETURN 0;

    -- ‘—ÿ «·«Œ »«—: 30% „‰ 60
    IF (ISNULL(@test_degree, 0) < 18)
        RETURN 0;

    -- ‘—ÿ ‰Ã«Õ «·œÌ‰: 70 „‰ 100
    IF (@is_religion = 1 AND @degree < 140)
        RETURN 0;

    -- ‘—ÿ ‰Ã«Õ »«ﬁÌ «·„Ê«œ: 50% „‰ 200
    IF (@is_religion = 0 AND @degree < 100)
        RETURN 0;

    RETURN 1;
END;
GO