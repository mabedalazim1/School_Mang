CREATE OR ALTER FUNCTION dbo.get_Prim_Final_Pass_2027_Term_B
(
    @pass_count INT,
    @grade_group BIT
)
RETURNS TINYINT
AS
BEGIN
    -- «·’›Ê› „‰ «·√Ê· ≈·Ï «·À«·À: «·‰Ã«Õ ›Ì 4 „Ê«œ
    IF (@grade_group = 0 AND @pass_count = 4)
        RETURN 1;

    -- «·’›Ê› „‰ «·—«»⁄ ≈·Ï «·”«œ”: «·‰Ã«Õ ›Ì 6 „Ê«œ
    IF (@grade_group = 1 AND @pass_count = 6)
        RETURN 1;

    RETURN 0;
END;
GO