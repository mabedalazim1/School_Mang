using School_Mang.BL;
using School_Mang.BL.Services;
using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;

namespace School_Mang.PL.NATIGA
{
    public partial class FRM_FINAL_DEGREE_DATA : Form, INavigationAware
    {

        private NavigationContext _context;

        public void SetNavigation(NavigationContext context)
        {
            _context = context ?? new NavigationContext();
        }

        BL.NATEG.CLS_NATEG NATEG = new BL.NATEG.CLS_NATEG();



        // Form Closed
        private static FRM_FINAL_DEGREE_DATA frm_Final_Degree_Data;
        static void frm_Form_Closed(object sender, FormClosedEventArgs e)
        {
            frm_Final_Degree_Data = null;
        }
        public static FRM_FINAL_DEGREE_DATA Get_Final_Degree_Data
        {
            get
            {
                if (frm_Final_Degree_Data == null)
                {
                    frm_Final_Degree_Data = new FRM_FINAL_DEGREE_DATA();
                    frm_Final_Degree_Data.FormClosed += new FormClosedEventHandler(frm_Form_Closed);
                }
                return frm_Final_Degree_Data;
            }
        }
        public FRM_FINAL_DEGREE_DATA()
        {
            InitializeComponent();

            if (frm_Final_Degree_Data == null)
            {
                frm_Final_Degree_Data = this;
            }
        }

        // Store Old Data
        string ar_old;
        string din_old;
        string math_old;
        string sinces_old;
        string sinces_practical_old;
        string social_old;
        string english_old;
        string maharat_old;
        string tocnolegy_old;
        string tocnolegy_practical_old;


        int move;
        int move_x;
        int move_y;

        private void Cheack_Gyab(TextBox textBox, byte absent)
        {
            if (absent == 1)
            {
                textBox.Text = "غ";
                textBox.Enabled = false;
            }
            else
            {
                textBox.Enabled = true;
            }
        }

        private void DisableSubjects(byte test_kind)
        {
            byte year_id = Convert.ToByte(Properties.Settings.Default.year_cod);
            byte grade_id = Convert.ToByte(_context.Natiga.TestGradeId);

            bool disable =
                year_id > 5 &&
                (grade_id == 1 || grade_id == 2 || grade_id == 3) &&
                (test_kind == 2 || test_kind == 4);

            txt_scince.Enabled = !disable;
            txt_social.Enabled = !disable;
            txt_maharat.Enabled = !disable;
            txt_tocnolegy.Enabled = !disable;

            if (grade_id >= 4 && grade_id <= 6)
            {
                bool disableMaharat =
                    year_id > 3 &&
                    (test_kind == 2 || test_kind == 4);

                txt_maharat.Enabled = !disableMaharat;
            }
        }

        private void Get_Data(byte test_kind)
        {

            // Change Lables For Grades

            byte test_grade_id = Convert.ToByte(_context.Natiga.TestGradeId);
            byte year_id = Convert.ToByte(Properties.Settings.Default.year_cod);
            switch (test_grade_id)
            {

                case 10:
                case 11:
                    lbl_mahrat.Location = new Point(189, 31);
                    lbl_mahrat.Text = "بدنية";
                    txt_test_kind.Text = "تقييم أخر العام";
                    break;

                case 1:
                case 2:
                    switch (year_id)
                    {
                        case 1:
                        case 2:
                        case 3:
                            lbl_mahrat.Location = new Point(189, 31);
                            lbl_mahrat.Text = "بدنية";
                            lbl_sinces.Text = "متعدد";
                            txt_test_kind.Text = "تقييم أخر العام";
                            break;
                        case var expration when year_id > 5:
                            lbl_sinces.Text = "توكاتسو";
                            lbl_mahrat.Location = new Point(189, 31);
                            lbl_mahrat.Text = "بدنية";
                            txt_social.Enabled = true;
                            txt_tocnolegy.Enabled = true;
                            lbl_tocnolegy.Text = "نهائي";
                            lbl_social.Text = "مبدئي";
                            txt_test_kind.Text = _context.Natiga.FinalTestName;
                            break;

                        case var expration when year_id > 3:
                            lbl_sinces.Text = "متعدد";
                            lbl_mahrat.Location = new Point(189, 31);
                            lbl_mahrat.Text = "بدنية";
                            txt_social.Enabled = true;
                            txt_tocnolegy.Enabled = true;
                            lbl_tocnolegy.Text = "نهائي";
                            lbl_social.Text = "مبدئي";
                            txt_test_kind.Text = _context.Natiga.FinalTestName;
                            break;
                    }
                    break;
                case 3:
                    lbl_mahrat.Location = new Point(189, 31);
                    lbl_mahrat.Text = "بدنية";
                    txt_test_kind.Text = _context.Natiga.FinalTestName;

                    switch (year_id)
                    {
                        case var expration when year_id > 5:
                            lbl_sinces.Text = "توكاتسو";
                            switch (test_kind)
                            {
                                case 1: case 3:
                                    txt_tocnolegy.Enabled= true;
                                    txt_social.Enabled= true;
                                    txt_scince.Enabled= true;
                                    txt_maharat.Enabled= true;
                                    break;
                                case 2: case 4:
                                    txt_tocnolegy.Enabled = false;
                                    txt_social.Enabled = false;
                                    txt_scince.Enabled = false;
                                    txt_maharat.Enabled = false;
                                    break;
                            }
                            ; break;
                    }
                    break;

                case 4:
                case 5:
                case 6:
                    lbl_mahrat.Location = new Point(189, 31);
                    lbl_mahrat.Text = "مهارات";
                    lbl_tocnolegy.Location = new Point(96, 31);
                    lbl_tocnolegy.Text = "تكنولوجي";
                    txt_test_kind.Text = _context.Natiga.FinalTestName;
                    break;

                case 7:
                case 8:
                case 9:
                    lbl_mahrat.Location = new Point(197, 31);
                    lbl_mahrat.Text = "فنية";
                    lbl_tocnolegy.Location = new Point(106, 31);
                    lbl_tocnolegy.Text = "حاسب";
                    txt_test_kind.Text = _context.Natiga.FinalTestName;
                    break;
            }

            try
            {
                Waiting.Start();
                int Std_Golos = _context.Natiga.StudentGolos;
                int greadId = _context.Natiga.TestGradeId;
                DataTable Dt = NATEG.Get_Final_All_Data(Std_Golos, greadId);
                if (Dt.Rows.Count == 0)
                {
                    MSG.ErrorMesg("لا توجد بيانات مسجلة لهذا الطالب ..!");
                    return;
                }
                txt_grade.Text = Dt.Rows[0]["GradeDesc"].ToString();
                txt_name.Text = Dt.Rows[0]["stdunet_name"].ToString();

                // Get Absent Student
                byte absent_ar_A = Convert.ToByte(Dt.Rows[0]["absent_ar_A"]);
                byte absent_ar_B = Convert.ToByte(Dt.Rows[0]["absent_ar_B"]);
                byte absent_math_A = Convert.ToByte(Dt.Rows[0]["absent_math_A"]);
                byte absent_math_B = Convert.ToByte(Dt.Rows[0]["absent_math_B"]);
                byte absent_scince_A = Convert.ToByte(Dt.Rows[0]["absent_scince_A"]);
                byte absent_scince_B = Convert.ToByte(Dt.Rows[0]["absent_scince_B"]);
                byte absent_social_A = Convert.ToByte(Dt.Rows[0]["absent_social_A"]);
                byte absent_social_B = Convert.ToByte(Dt.Rows[0]["absent_social_B"]);
                byte absent_english_A = Convert.ToByte(Dt.Rows[0]["absent_english_A"]);
                byte absent_english_B = Convert.ToByte(Dt.Rows[0]["absent_english_B"]);
                byte absent_din_A = Convert.ToByte(Dt.Rows[0]["absent_din_A"]);
                byte absent_din_B = Convert.ToByte(Dt.Rows[0]["absent_din_B"]);
                byte absent_maharat_A = Convert.ToByte(Dt.Rows[0]["absent_maharat_A"]);
                byte absent_maharat_B = Convert.ToByte(Dt.Rows[0]["absent_maharat_B"]);
                byte absent_tocnolegy_A = Convert.ToByte(Dt.Rows[0]["absent_tocnolegy_A"]);
                byte absent_tocnolegy_B = Convert.ToByte(Dt.Rows[0]["absent_tocnolegy_B"]);



                // lbl_sinces.Text = "علوم";
                switch (test_kind)
                {
                    case 1:
                        txt_ar.Text = Dt.Rows[0]["arabic_A_1"].ToString();
                        txt_din.Text = Dt.Rows[0]["dain_A_1"].ToString();
                        txt_math.Text = Dt.Rows[0]["math_A_1"].ToString();
                        txt_scince.Text = Dt.Rows[0]["scince_A_1"].ToString();
                        txt_scince_practical.Text = Dt.Rows[0]["scince_A_practical"].ToString();
                        txt_social.Text = Dt.Rows[0]["social_A_1"].ToString();
                        txt_english.Text = Dt.Rows[0]["english_A_1"].ToString();
                        txt_maharat.Text = Dt.Rows[0]["maharat_A_1"].ToString();
                        txt_tocnolegy.Text = Dt.Rows[0]["tocnolegy_A_1"].ToString();
                        txt_tocnolegy_practical.Text = Dt.Rows[0]["tocnolegy_A_practical"].ToString();
                        if (_context.Natiga.TestGradeId == 7 || _context.Natiga.TestGradeId == 8 || _context.Natiga.TestGradeId == 9)
                        {
                            txt_scince_practical.Enabled = true;
                            txt_tocnolegy_practical.Enabled = true;
                        }
                        else
                        {
                            txt_scince_practical.Enabled = false;
                            txt_tocnolegy_practical.Enabled = false;
                        }


                        break;
                    case 2:
                        txt_ar.Text = Dt.Rows[0]["arabic_A_2"].ToString();
                        txt_din.Text = Dt.Rows[0]["dain_A_2"].ToString();
                        txt_math.Text = Dt.Rows[0]["math_A_2"].ToString();
                        txt_scince.Text = Dt.Rows[0]["scince_A_Test"].ToString();
                        txt_scince_practical.Text = "0";
                        txt_scince_practical.Enabled = false;
                        txt_social.Text = Dt.Rows[0]["social_A_2"].ToString();
                        txt_english.Text = Dt.Rows[0]["english_A_2"].ToString();
                        txt_maharat.Text = Dt.Rows[0]["maharat_A_2"].ToString();
                        txt_tocnolegy.Text = Dt.Rows[0]["tocnolegy_A_Test"].ToString();
                        txt_tocnolegy_practical.Text = "0";
                        txt_tocnolegy_practical.Enabled = false;

                        // Get Absent Student
                        Cheack_Gyab(txt_ar, absent_ar_A);
                        Cheack_Gyab(txt_din, absent_din_A);
                        Cheack_Gyab(txt_math, absent_math_A);
                        Cheack_Gyab(txt_scince, absent_scince_A);
                        Cheack_Gyab(txt_social, absent_social_A);
                        Cheack_Gyab(txt_english, absent_english_A);
                        Cheack_Gyab(txt_maharat, absent_maharat_A);
                        Cheack_Gyab(txt_tocnolegy, absent_tocnolegy_A);
                        break;
                    case 3:
                        txt_ar.Text = Dt.Rows[0]["arabic_B_1"].ToString();
                        txt_din.Text = Dt.Rows[0]["dain_B_1"].ToString();
                        txt_math.Text = Dt.Rows[0]["math_B_1"].ToString();
                        txt_scince.Text = Dt.Rows[0]["scince_B_1"].ToString();
                        txt_scince_practical.Text = Dt.Rows[0]["scince_B_practical"].ToString();
                        txt_social.Text = Dt.Rows[0]["social_B_1"].ToString();
                        txt_english.Text = Dt.Rows[0]["english_B_1"].ToString();
                        txt_maharat.Text = Dt.Rows[0]["maharat_B_1"].ToString();
                        txt_tocnolegy.Text = Dt.Rows[0]["tocnolegy_B_1"].ToString();
                        txt_tocnolegy_practical.Text = Dt.Rows[0]["tocnolegy_B_practical"].ToString();
                        if (_context.Natiga.TestGradeId == 7 || _context.Natiga.TestGradeId == 8 || _context.Natiga.TestGradeId == 9)
                        {
                            txt_scince_practical.Enabled = true;
                            txt_tocnolegy_practical.Enabled = true;
                        }
                        else
                        {
                            txt_scince_practical.Enabled = false;
                            txt_tocnolegy_practical.Enabled = false;
                        }
                        break;
                    case 4:

                        txt_tocnolegy_practical.Enabled = false;
                        txt_scince_practical.Enabled = false;


                        if (_context.Natiga.TestGradeId < 4 || _context.Natiga.TestGradeId > 9)
                        {
                            txt_social.Text = "0";
                            txt_scince_practical.Text = "0";
                            txt_tocnolegy.Text = "0";
                            txt_tocnolegy_practical.Text = "0";
                            //lbl_sinces.Text = "متعدد";

                            switch (year_id)
                            {
                                case 1:
                                case 2:
                                case 3:
                                    txt_ar.Text = Dt.Rows[0]["arabic_B_1"].ToString();
                                    txt_din.Text = Dt.Rows[0]["dain_B_1"].ToString();
                                    txt_math.Text = Dt.Rows[0]["math_B_1"].ToString();
                                    txt_scince.Text = Dt.Rows[0]["scince_B_1"].ToString();
                                    txt_english.Text = Dt.Rows[0]["english_B_1"].ToString();
                                    txt_maharat.Text = Dt.Rows[0]["maharat_B_1"].ToString();
                                    break;
                                case var expration when year_id > 3:
                                    txt_ar.Text = Dt.Rows[0]["arabic_B_2"].ToString();
                                    txt_din.Text = Dt.Rows[0]["dain_B_2"].ToString();
                                    txt_math.Text = Dt.Rows[0]["math_B_2"].ToString();
                                    txt_scince.Text = Dt.Rows[0]["scince_B_Test"].ToString();
                                    txt_english.Text = Dt.Rows[0]["english_B_2"].ToString();
                                    txt_maharat.Text = Dt.Rows[0]["maharat_B_2"].ToString();
                                    break;
                            }


                        }
                        else
                        {
                            txt_ar.Text = Dt.Rows[0]["arabic_B_2"].ToString();
                            txt_din.Text = Dt.Rows[0]["dain_B_2"].ToString();
                            txt_math.Text = Dt.Rows[0]["math_B_2"].ToString();
                            txt_scince.Text = Dt.Rows[0]["scince_B_Test"].ToString();
                            txt_scince_practical.Text = "0";
                            txt_social.Text = Dt.Rows[0]["social_B_2"].ToString();
                            txt_english.Text = Dt.Rows[0]["english_B_2"].ToString();
                            txt_maharat.Text = Dt.Rows[0]["maharat_B_2"].ToString();
                            txt_tocnolegy.Text = Dt.Rows[0]["tocnolegy_B_Test"].ToString();
                            txt_tocnolegy_practical.Text = "0";

                        }


                        // Get Absent Student
                        Cheack_Gyab(txt_ar, absent_ar_B);
                        Cheack_Gyab(txt_din, absent_din_B);
                        Cheack_Gyab(txt_math, absent_math_B);
                        Cheack_Gyab(txt_scince, absent_scince_B);
                        Cheack_Gyab(txt_social, absent_social_B);
                        Cheack_Gyab(txt_english, absent_english_B);
                        Cheack_Gyab(txt_maharat, absent_maharat_B);
                        Cheack_Gyab(txt_tocnolegy, absent_tocnolegy_B);
                        break;

                }
                if (_context.Natiga.TestGradeId < 4 || _context.Natiga.TestGradeId > 9)
                {
                    switch (year_id)
                    {
                        case 1:
                        case 2:
                        case 3:
                            txt_social.Enabled = false;
                            txt_tocnolegy.Enabled = false;
                            break;
                        case var expration when year_id > 3:
                            switch (test_grade_id)
                            {
                                case 1:
                                case 2:
                                    txt_social.Enabled = true;
                                    txt_tocnolegy.Enabled = true;
                                    break;
                                default:
                                    txt_social.Enabled = false;
                                    txt_tocnolegy.Enabled = false;
                                    break;
                            }
                            break;
                    }
                }
                else
                {
                    txt_social.Enabled = true;
                    txt_tocnolegy.Enabled = true;
                }
                DisableSubjects(test_kind);
            }
            catch (Exception e)
            {
                MSG.ErrorMesg(e.Message);
            }
            finally
            {
                Waiting.Stop();
            }
        }

        private void CheckDegree(TextBox textBox, string txt_old)
        {
            if (string.IsNullOrWhiteSpace(textBox.Text) || textBox.Text == "غ")
                return;

            byte test_kind = _context.Natiga.FinalTestKind;
            double max_degree = 0;

            byte year = Convert.ToByte(Properties.Settings.Default.year_cod);
            byte grade = Convert.ToByte(_context.Natiga.TestGradeId);
            try
            {
                switch (grade)
                {
                    case 10:
                    case 11:

                    case 1:
                    case 2:
                        switch (year)
                        {
                            case 1:
                            case 2:
                            case 3:
                                max_degree = 4;
                                break;
                            case var expression when year > 5:
                                switch (test_kind)
                                {
                                    case 1:
                                    case 3:
                                        max_degree = 40;
                                        break;
                                    case 2:
                                    case 4:
                                        max_degree = 60;
                                        break;
                                }
                                if (textBox.Name == "txt_scince" ||
                                    textBox.Name == "txt_maharat")
                                {
                                    max_degree = 100;
                                }

                                if (textBox.Name == "txt_tocnolegy" ||
                                    textBox.Name == "txt_social")
                                {
                                    max_degree = 10;
                                }
                                break;
                            case var expression when year > 3:
                                switch (test_kind)
                                {
                                    case 1:
                                    case 3:
                                        max_degree = 100;
                                        break;
                                    case 2:
                                    case 4:
                                        max_degree = 0;
                                        break;
                                }
                                break;
                        }

                        break;
                    case 3:
                        switch (year)
                        {
                            case 1:
                            case 2:
                            case 3:
                                max_degree = 4;
                                break;

                            case var expression when year > 5:
                                switch (test_kind)
                                {
                                    case 1:
                                    case 3:
                                        max_degree = 40;
                                        break;
                                    case 2:
                                    case 4:
                                        max_degree = 60;
                                        break;
                                }
                                if (textBox.Name == "txt_scince" ||
                                    textBox.Name == "txt_maharat")
                                {
                                    max_degree = 100;
                                }
                                break;

                            case var expression when year > 3:
                                switch (test_kind)
                                {
                                    case 1:
                                    case 3:
                                        max_degree = 40;
                                        break;
                                    case 2:
                                    case 4:
                                        max_degree = 60;
                                        break;
                                }
                                break;
                        }
                        break;

                    case 4:
                    case 5:
                    case 6:
                        switch (test_kind)
                        {

                            case 1:
                            case 3:
                                switch (year)
                                {
                                    case var expression when year < 4:
                                        max_degree = 70;
                                        break;
                                    case var expression when year > 3:
                                        max_degree = 40;
                                        if (textBox.Name == "txt_maharat")
                                        {
                                            max_degree = 100;
                                        }
                                        break;

                                }

                                break;
                            case 2:
                            case 4:
                                switch (year)
                                {
                                    case var expression when year < 4:
                                        max_degree = 30;
                                        break;
                                    case var expression when year > 3:
                                        max_degree = 60;
                                        break;
                                }
                                break;
                        }

                        break;

                    case 7:
                    case 8:
                    case 9:
                        switch (test_kind)
                        {
                            case 1:
                            case 3:
                                switch (year)
                                {
                                    case var expression when year < 4:
                                        max_degree = 20;
                                        if (textBox.Name == "txt_scince_practical" || textBox.Name == "txt_tocnolegy_practical")
                                        {
                                            max_degree = 16;
                                        }
                                        break;
                                    case var expression when year > 3:
                                        max_degree = 70;
                                        if (textBox.Name == "txt_scince_practical" || textBox.Name == "txt_tocnolegy_practical")
                                        {
                                            max_degree = 6;
                                        }
                                        if (textBox.Name == "txt_scince" || textBox.Name == "txt_tocnolegy")
                                        {
                                            max_degree = 24;
                                        }
                                        break;
                                }


                                break;
                            case 2:
                            case 4:

                                switch (year)
                                {
                                    case var expression when year < 4:
                                        max_degree = 80;
                                        if (textBox.Name == "txt_scince" || textBox.Name == "txt_tocnolegy")
                                        {
                                            max_degree = 64;
                                        }
                                        break;
                                    case var expression when year > 3:
                                        max_degree = 30;
                                        if (textBox.Name == "txt_scince" || textBox.Name == "txt_tocnolegy")
                                        {
                                            max_degree = 24;
                                        }
                                        break;
                                }


                                break;
                        }

                        break;

                }

                if ((Convert.ToDouble(textBox.Text) > max_degree) || (Convert.ToDouble(textBox.Text) < 0))

                {
                    MSG.ErrorMesg("تأكد من الدرجة ..!");
                    textBox.Text = txt_old.ToString();
                    textBox.Focus();
                }
            }
            catch (Exception e)
            {
                MSG.ErrorMesg(e.Message);
            }
        }

        private void pn_top_MouseDown(object sender, MouseEventArgs e)
        {
            move = 1;
            move_x = e.X;
            move_y = e.Y;
        }

        private decimal Get_Degree(TextBox textBox)
        {
            if (textBox.Text == "غ")
                return 0;

            return Convert.ToDecimal(textBox.Text);
        }

        private void pn_top_MouseMove(object sender, MouseEventArgs e)
        {
            if (move == 1)
            {
                this.SetDesktopLocation(MousePosition.X - move_x, MousePosition.Y - move_y);
            }
        }

        private void pn_top_MouseUp(object sender, MouseEventArgs e)
        {
            move = 0;
        }

        private void btn_close_Click(object sender, EventArgs e)
        {
            btn_close_b_Click(sender, e);
        }

        private void btn_close_b_Click(object sender, EventArgs e)
        {
            Close();
        }

        private void FRM_FINAL_DEGREE_DATA_Load(object sender, EventArgs e)
        {
            txt_ar.TextAlign = HorizontalAlignment.Center;
            txt_din.TextAlign = HorizontalAlignment.Center;
            txt_math.TextAlign = HorizontalAlignment.Center;
            txt_scince.TextAlign = HorizontalAlignment.Center;
            txt_scince_practical.TextAlign = HorizontalAlignment.Center;
            txt_social.TextAlign = HorizontalAlignment.Center;
            txt_english.TextAlign = HorizontalAlignment.Center;
            txt_maharat.TextAlign = HorizontalAlignment.Center;
            txt_tocnolegy.TextAlign = HorizontalAlignment.Center;
            txt_tocnolegy_practical.TextAlign = HorizontalAlignment.Center;
            txt_test_kind.TextAlign = HorizontalAlignment.Center;
            txt_grade.TextAlign = HorizontalAlignment.Center;


            try
            {
                byte test_kind = _context.Natiga.FinalTestKind;
                Get_Data(test_kind);
            }
            catch (Exception ex)
            {
                MSG.ErrorMesg(ex.Message);
            }
        }

        private void txt_ar_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_din_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_math_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_scince_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_scince_practical_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_social_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_english_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_maharat_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_tocnolegy_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_tocnolegy_practical_KeyPress(object sender, KeyPressEventArgs e)
        {
            if (!char.IsControl(e.KeyChar) && !char.IsDigit(e.KeyChar) && (e.KeyChar != '.'))
            {
                e.Handled = true;
            }
        }

        private void txt_ar_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_ar, ar_old);
        }

        private void txt_din_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_din, din_old);
        }

        private void txt_math_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_math, math_old);
        }

        private void txt_scince_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_scince, sinces_old);
        }

        private void txt_scince_practical_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_scince_practical, sinces_practical_old);
        }

        private void txt_social_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_social, social_old);
        }

        private void txt_english_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_english, english_old);
        }

        private void txt_maharat_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_maharat, maharat_old);
        }

        private void txt_tocnolegy_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_tocnolegy, tocnolegy_old);
        }

        private void txt_tocnolegy_practical_TextChanged(object sender, EventArgs e)
        {
            CheckDegree(txt_tocnolegy_practical, tocnolegy_practical_old);
        }

        private void btn_save_Click(object sender, EventArgs e)
        {
            int year = Properties.Settings.Default.year_cod;

            switch (year)
            {
                case 1:
                case 2:
                case 3:
                    if (_context.Natiga.TestGradeId < 4 || _context.Natiga.TestGradeId > 9)
                    {
                        _context.Natiga.FinalTestKind = 3;
                    }
                    break;

                case var expration when year > 3:
                    if (_context.Natiga.TestGradeId < 3 || _context.Natiga.TestGradeId > 9)
                    {
                        _context.Natiga.FinalTestKind = 3;
                    }
                    break;
            }

            try
            {
                Waiting.Start();

                decimal ar = Get_Degree(txt_ar);
                decimal math = Get_Degree(txt_math);
                decimal scince = Get_Degree(txt_scince);
                decimal scince_practical = Get_Degree(txt_scince_practical);
                decimal social = Get_Degree(txt_social);
                decimal english = Get_Degree(txt_english);
                decimal din = Get_Degree(txt_din);
                decimal maharat = Get_Degree(txt_maharat);
                decimal tocnolegy = Get_Degree(txt_tocnolegy);
                decimal tocnolegy_practical = Get_Degree(txt_tocnolegy_practical);
                int studentGolos = _context.Natiga.StudentGolos;
                byte testKind = _context.Natiga.FinalTestKind;

                NATEG.Update_Final_Degree_Data(
                    ar, math, scince, scince_practical, social,
                    english, din, maharat, tocnolegy, tocnolegy_practical,
                    studentGolos, testKind);

                MSG.MyMesg("تم تعديل الدرجات بنجاح ..!");
                this.DialogResult = DialogResult.OK;
                this.Close();

            }
            catch (Exception ex)
            {
                MSG.ErrorMesg(ex.Message);
            }
            finally
            {
                Waiting.Stop();
            }
        }

        private void FRM_FINAL_DEGREE_DATA_Shown(object sender, EventArgs e)
        {
            // Store Old Degrees
            ar_old = txt_ar.Text;
            din_old = txt_din.Text;
            math_old = txt_math.Text;
            sinces_old = txt_scince.Text;
            sinces_practical_old = txt_scince_practical.Text;
            social_old = txt_social.Text;
            english_old = txt_english.Text;
            maharat_old = txt_maharat.Text;
            tocnolegy_old = txt_tocnolegy.Text;
            tocnolegy_practical_old = txt_tocnolegy_practical.Text;
        }
    }
}
