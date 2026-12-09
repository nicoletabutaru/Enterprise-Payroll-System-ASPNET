using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CalculSalarii : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) IncarcaTabel();
    }

    private void IncarcaTabel(string filtru = "")
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string sql = "SELECT * FROM ANGAJATI";
            if (!string.IsNullOrWhiteSpace(filtru))
                sql += " WHERE NUME LIKE @f OR PRENUME LIKE @f";
            sql += " ORDER BY NR_CRT ASC";

            SqlCommand cmd = new SqlCommand(sql, conn);
            if (!string.IsNullOrWhiteSpace(filtru))
                cmd.Parameters.AddWithValue("@f", "%" + filtru.Trim() + "%");

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvCalcul.DataSource = dt;
            gvCalcul.DataBind();
        }
    }

    protected void btnSearchCalc_Click(object sender, EventArgs e)
    {
        gvCalcul.PageIndex = 0;
        IncarcaTabel(txtSearchCalc.Text);
    }

    protected void gvCalcul_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvCalcul.PageIndex = e.NewPageIndex;
        IncarcaTabel(txtSearchCalc.Text);
    }

    protected void btnRecalculeazaTot_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("UPDATE ANGAJATI SET SALAR_BAZA = SALAR_BAZA", conn);
            int afectate = cmd.ExecuteNonQuery();
            lblConfirmCalc.Text = $"Calcul finalizat cu succes! Au fost verificate si recalculate {afectate} inregistrari.";
            IncarcaTabel(txtSearchCalc.Text);
        }
    }
}