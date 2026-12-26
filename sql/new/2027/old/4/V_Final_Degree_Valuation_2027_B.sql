USE [KPS_DATA_2023]
GO

/****** Object:  View [dbo].[V_Final_Degree_Valuation_2027_A]    Script Date: 12/26/2026 3:31:37 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




CREATE OR ALTER VIEW [dbo].[V_Final_Degree_Valuation_2027_B]
as
select

std_code, Year_Id,Grade_Id, Religion_Id, Golos,studentName,
dbo.get_Prep_Term_A_2027_Evaluation(ar_A, absent_ar_A,0) as 'arabic_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(math_A, absent_math_A,0) as 'math_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(scince_A, absent_scince_A,0) as 'scince_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(social_A, absent_social_A,0) as 'social_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(english_A, absent_english_A,0) as 'english_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(dain_A, absent_din_A,1) as 'dain_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(maharat_A, absent_maharat_A,0) as 'fania_A_Eval',
dbo.get_Prep_Term_A_2027_Evaluation(tocnolegy_A, absent_tocnolegy_A,0) as 'tocnolegy_A_Eval',

dbo.get_Prep_Final_Term_A_2027
	(ar_A ,math_A ,english_A ,scince_A, social_A, dain_A ,
    absent_ar_A,absent_math_A,absent_english_A,absent_scince_A,absent_social_A,absent_din_A)
as 'term_A_7_8_Eval',

ar_A,math_A,scince_A,social_A,english_A,dain_A,maharat_A,tocnolegy_A,

dbo.get_Prep_Term_B_2027_Evaluation(ar_B, absent_ar_B,arbic_test_B,0) as 'arabic_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(math_B, absent_math_B,math_test_B,0) as 'math_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(scince_B,absent_scince_B,scince_test_B,0) as 'scince_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(social_B, absent_social_B,social_test_B,0) as 'social_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(english_B, absent_english_B, english_test_B,0) as 'english_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(dain_B, absent_din_B,dain_test_B,1) as 'dain_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(maharat_B, absent_maharat_B,maharat_test_B,0) as 'fania_B_Eval',
dbo.get_Prep_Term_B_2027_Evaluation(tocnolegy_B, absent_tocnolegy_B,tocnolegy_test_B,0) as 'tocnolegy_B_Eval',


dbo.get_Prep_Term_B_2027_Final_Evaluation(
	ar_B,math_B,english_B, scince_B,social_B,dain_B,
	absent_ar_B,absent_math_B,absent_english_B,absent_scince_B,absent_social_B ,absent_din_B,
	arbic_test_B,math_test_B,english_test_B,scince_test_B,social_test_B ,dain_test_B) 
as 'term_B_7_8_Eval',

ar_B,math_B,scince_B,social_B,english_B,dain_B,maharat_B,tocnolegy_B,

dbo.get_Prep_Pass_2027_Term_B(ar_B,arbic_test_B, absent_ar_B,0) as 'pass_ar_B',
dbo.get_Prep_Pass_2027_Term_B(math_B,math_test_B, absent_math_B,0) as 'pass_math_B',
dbo.get_Prep_Pass_2027_Term_B(scince_B,scince_test_B, absent_scince_B,0) as 'pass_scince_B',
dbo.get_Prep_Pass_2027_Term_B(social_B,social_test_B, absent_social_B,0) as 'pass_social_B',
dbo.get_Prep_Pass_2027_Term_B(english_B,english_test_B, absent_english_B,0) as 'pass_english_B',
dbo.get_Prep_Pass_2027_Term_B(dain_B,dain_test_B, absent_din_B,1) as 'pass_dain_B',
dbo.get_Prep_Pass_2027_Term_B(maharat_B,maharat_test_B, absent_maharat_B,0) as 'pass_fania_B',
dbo.get_Prep_Pass_2027_Term_B(tocnolegy_B,tocnolegy_test_B, absent_tocnolegy_B,0) as 'pass_tocnolegy_B',

dbo.get_Prim_Final_Pass_2027_Term_B(
(dbo.get_Prep_Pass_2027_Term_B(ar_B,arbic_test_B, absent_ar_B,0)+
dbo.get_Prep_Pass_2027_Term_B(math_B,math_test_B, absent_math_B,0) +
dbo.get_Prep_Pass_2027_Term_B(scince_B,scince_test_B, absent_scince_B,0) +
dbo.get_Prep_Pass_2027_Term_B(social_B,social_test_B, absent_social_B,0) +
dbo.get_Prep_Pass_2027_Term_B(english_B,english_test_B, absent_english_B,0) +
dbo.get_Prep_Pass_2027_Term_B(dain_B,dain_test_B, absent_din_B,1) )
,1)as 'pass_7_8_term_B',

CAST(ar_B * 0.4 AS DECIMAL(6,2)) AS ar_degree_80,
CAST(english_B * 0.3 AS DECIMAL(6,2)) AS english_degree_60,
CAST(math_B * 0.3 AS DECIMAL(6,2)) AS math_degree_60,
CAST(scince_B * 0.2 AS DECIMAL(6,2)) AS scince_degree_40,
CAST(social_B * 0.2 AS DECIMAL(6,2)) AS social_degree_40,
CAST(
    ar_B * 0.4 +
    english_B * 0.3 +
    math_B * 0.3 +
    scince_B * 0.2 +
    social_B * 0.2
AS DECIMAL(7,2)) AS Total_From_280,
CAST(dain_B * 0.2 AS DECIMAL(6,2)) AS dain_degree_40,
CAST(maharat_B * 0.1 AS DECIMAL(6,2)) AS maharat_degree_20,
CAST(tocnolegy_B * 0.1 AS DECIMAL(6,2)) AS technology_degree_20,
CAST(nashat1 * 0.1 AS DECIMAL(6,2)) AS nashat1_degree_20,
CAST(nashat2 * 0.1 AS DECIMAL(6,2)) AS nashat2_degree_20

 from totals where Year_Id > 5 and Grade_Id >6;
GO


