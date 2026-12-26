USE [KPS_DATA_2023]
GO

/****** Object:  View [dbo].[V_Final_Degree_Valuation_2027_A]    Script Date: 12/26/2026 4:07:18 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




ALTER view [dbo].[V_Final_Degree_Valuation_2027_A]
as
select

std_code, Year_Id,Grade_Id, Religion_Id, Golos,studentName,
dbo.get_Prim_Term_A_2027_Evaluation(ar_A, absent_ar_A,0) as 'arabic_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(math_A, absent_math_A,0) as 'math_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(scince_A, absent_scince_A,2) as 'tokatso_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(scince_A, absent_scince_A,0) as 'scince_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(social_A, absent_social_A,0) as 'social_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(english_A, absent_english_A,0) as 'english_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(dain_A, absent_din_A,1) as 'dain_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(dain_A, absent_din_A,0) as 'dain_Ahsaa_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(maharat_A, absent_maharat_A,2) as 'badania_maharat_A_Eval',
dbo.get_Prim_Term_A_2027_Evaluation(tocnolegy_A, absent_tocnolegy_A,0) as 'tocnolegy_A_Eval',

dbo.get_Prim_Final_Term_A_2027
	(ar_A ,math_A ,english_A ,0, 0, dain_A ,
    absent_ar_A,absent_math_A,absent_english_A,0,0,absent_din_A,
    0)
as 'term_A_1_2_3_Eval',

dbo.get_Prim_Final_Term_A_2027
	(ar_A ,math_A ,english_A ,scince_A, social_A, dain_A ,
    absent_ar_A,absent_math_A,absent_english_A,
	absent_scince_A,absent_social_A,absent_din_A,
    1) as 'term_A_4_5_6_Eval',
ar_A,math_A,scince_A,social_A,english_A,dain_A,maharat_A,tocnolegy_A,
dbo.get_Prim_TermB_Evaluation_2027(ar_B, absent_ar_B,arbic_test_B,0) as 'arabic_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(math_B, absent_math_B,math_test_B,0) as 'math_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(scince_B,absent_scince_B,scince_test_B,0) as 'scince_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(scince_B,absent_scince_B,scince_test_B,2) as 'tokatso_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(social_B, absent_social_B,social_test_B,0) as 'social_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(english_B, absent_english_B, english_test_B,0) as 'english_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(dain_B, absent_din_B,dain_test_B,1) as 'dain_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(dain_B, absent_din_B,dain_test_B,0) as 'dain_Ahsaa_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(maharat_B, absent_maharat_B,18,2) as 'badania_maharat_B_Eval',
dbo.get_Prim_TermB_Evaluation_2027(tocnolegy_B, absent_tocnolegy_B,tocnolegy_test_B,0) as 'tocnolegy_B_Eval',
dbo.get_Prim_Term_B_1_2_3_2027_Evaluation(
	ar_B,math_B,english_B,dain_B,
	absent_ar_B,absent_math_B,absent_english_B,absent_din_B,
	arbic_test_B,math_test_B,english_test_B,dain_test_B) 
as 'term_B_1_2_3_B_Eval',

dbo.get_Prim_Term_B_4_5_6_2027_Evaluation(
	ar_B,math_B,english_B, scince_B,social_B,dain_B,
	absent_ar_B,absent_math_B,absent_english_B,absent_scince_B,absent_social_B ,absent_din_B,
	arbic_test_B,math_test_B,english_test_B,scince_test_B,social_test_B ,dain_test_B) 
as 'term_B_4_5_6_B_Eval',

ar_B,math_B,scince_B,social_B,english_B,dain_B,maharat_B,tocnolegy_B,

dbo.get_Prim_Pass_2027_Term_B(ar_B,arbic_test_B, absent_ar_B,0) as 'pass_ar_B',
dbo.get_Prim_Pass_2027_Term_B(math_B,math_test_B, absent_math_B,0) as 'pass_math_B',
dbo.get_Prim_Pass_2027_Term_B(scince_B,scince_test_B, absent_scince_B,0) as 'pass_scince_B',
dbo.get_Prim_Pass_2027_Term_B(social_B,social_test_B, absent_social_B,0) as 'pass_social_B',
dbo.get_Prim_Pass_2027_Term_B(english_B,english_test_B, absent_english_B,0) as 'pass_english_B',
dbo.get_Prim_Pass_2027_Term_B(dain_B,dain_test_B, absent_din_B,1) as 'pass_dain_B',
dbo.get_Prim_Pass_2027_Term_B(maharat_B,maharat_test_B, absent_maharat_B,2) as 'pass_maharat_B',
dbo.get_Prim_Pass_2027_Term_B(tocnolegy_B,tocnolegy_test_B, absent_tocnolegy_B,2) as 'pass_tocnolegy_B',

dbo.get_Prim_Final_Pass_2027_Term_B(
(dbo.get_Prim_Pass_2027_Term_B(ar_B,arbic_test_B, absent_ar_B,0)+
dbo.get_Prim_Pass_2027_Term_B(math_B,math_test_B, absent_math_B,0) +
dbo.get_Prim_Pass_2027_Term_B(english_B,english_test_B, absent_english_B,0) +
dbo.get_Prim_Pass_2027_Term_B(dain_B,dain_test_B, absent_din_B,1) )
,0)as 'pass_1_2_3_term_B',

dbo.get_Prim_Final_Pass_2027_Term_B(
(dbo.get_Prim_Pass_2027_Term_B(ar_B,arbic_test_B, absent_ar_B,0)+
dbo.get_Prim_Pass_2027_Term_B(math_B,math_test_B, absent_math_B,0) +
dbo.get_Prim_Pass_2027_Term_B(scince_B,scince_test_B, absent_scince_B,0) +
dbo.get_Prim_Pass_2027_Term_B(social_B,social_test_B, absent_social_B,0) +
dbo.get_Prim_Pass_2027_Term_B(english_B,english_test_B, absent_english_B,0) +
dbo.get_Prim_Pass_2027_Term_B(dain_B,dain_test_B, absent_din_B,1) )
,1)as 'pass_4_5_6_term_B',

-- ÏÑÌÇÊ ÇáãæÇÏ ÈÚÏ ŞÓãÉ ãÌãæÚ ÇáÊÑãíä Úáì 2
CAST(ar_B / 2.0 AS DECIMAL(6,2)) AS 'ar_Final',
CAST(math_B / 2.0 AS DECIMAL(6,2)) AS 'math_Final',
CAST(english_B / 2.0 AS DECIMAL(6,2)) AS 'english_Final',
CAST(scince_B / 2.0 AS DECIMAL(6,2)) AS 'scince_tokatso_Final',
CAST(social_B / 2.0 AS DECIMAL(6,2)) AS 'social_Final',
CAST(dain_B / 2.0 AS DECIMAL(6,2)) AS 'dain_Final',
CAST(maharat_B / 2.0 AS DECIMAL(6,2)) AS 'maharat_badnia_Final',
CAST(tocnolegy_B / 2.0 AS DECIMAL(6,2)) AS 'tocnolegy_Final',

-- ÇáãÌãæÚ ÇáäåÇÆí
CASE
    WHEN Grade_Id BETWEEN 1 AND 3 THEN
        (ISNULL(ar_B, 0) + ISNULL(math_B, 0) +
         ISNULL(english_B, 0)) / 2.0

    WHEN Grade_Id BETWEEN 4 AND 6 THEN
        (ISNULL(ar_B, 0) + ISNULL(math_B, 0) +
         ISNULL(english_B, 0) + ISNULL(scince_B, 0) +
         ISNULL(social_B, 0)) / 2.0
END AS 'Total_Degree_Final'

 from totals where Year_Id > 5 and Grade_Id < 7;
GO


