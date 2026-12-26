USE [KPS_DATA_2023]
GO

CREATE OR ALTER FUNCTION [dbo].[get_Prep_Pass_2027_Term_B]
(
    @degree FLOAT,
    @test_degree FLOAT,
    @absent BIT,
    @is_religion TINYINT
)
RETURNS TINYINT
AS
BEGIN
    -- «·€Ì«»
    IF (@absent = 1)
        RETURN 0;

    -- ‘—ÿ «·«Œ »«—: 30% „‰ 30
    IF (@is_religion <> 2 AND ISNULL(@test_degree, 0) < 9)
        RETURN 0;

    -- «·œÌ‰: 70% „‰ 200
    IF (@is_religion = 1 AND @degree < 140)
        RETURN 0;

    -- «·„Ê«œ «·⁄«œÌ…
    IF (@is_religion IN (0, 2) AND @degree < 100)
        RETURN 0;

    RETURN 1;
END;
GO