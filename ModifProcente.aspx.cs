using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class ModifProcente : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT TOP 1 CAS_PROC, CASS_PROC, IMPOZIT_PROC FROM SETARI_PROCENTE", conn);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtCAS.Text = dr["CAS_PROC"].ToString();
                    txtCASS.Text = dr["CASS_PROC"].ToString();
                    txtImpozit.Text = dr["IMPOZIT_PROC"].ToString();
                }
            }
        }
    }

    protected void btnSalveazaProcente_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("SP_ActualizeazaProcenteSiRecalculeaza", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@ParolaIntrodusa", txtParolaCurenta.Text);
            cmd.Parameters.AddWithValue("@NouCAS", decimal.Parse(txtCAS.Text.Replace(',', '.'), System.Globalization.CultureInfo.InvariantCulture));
            cmd.Parameters.AddWithValue("@NouCASS", decimal.Parse(txtCASS.Text.Replace(',', '.'), System.Globalization.CultureInfo.InvariantCulture));
            cmd.Parameters.AddWithValue("@NouImpozit", decimal.Parse(txtImpozit.Text.Replace(',', '.'), System.Globalization.CultureInfo.InvariantCulture));
            cmd.Parameters.AddWithValue("@ParolaNoua", string.IsNullOrWhiteSpace(txtParolaNoua.Text) ? (object)DBNull.Value : txtParolaNoua.Text);

            SqlParameter paramRez = new SqlParameter("@Rezultat", SqlDbType.Int) { Direction = ParameterDirection.Output };
            cmd.Parameters.Add(paramRez);

            cmd.ExecuteNonQuery();
            int rez = (int)paramRez.Value;

            if (rez == 1)
            {
                lblMsgProcente.ForeColor = System.Drawing.Color.Green;
                lblMsgProcente.Text = "Procentele au fost actualizate si toate salariile au fost recalculate automat!";
            }
            else if (rez == -1)
            {
                lblMsgProcente.ForeColor = System.Drawing.Color.Red;
                lblMsgProcente.Text = "ACCES RESPINS: Parola introdusa este incorecta!";
            }
            else
            {
                lblMsgProcente.ForeColor = System.Drawing.Color.Red;
                lblMsgProcente.Text = "A aparut o eroare la actualizarea bazei de date.";
            }
        }
    }
}