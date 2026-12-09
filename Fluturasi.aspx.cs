using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Fluturasi : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) IncarcaFluturasi();
    }

    private void IncarcaFluturasi(string filtru = "")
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

            rptFluturasi.DataSource = dt;
            rptFluturasi.DataBind();
        }
    }

    protected void btnFiltreazaFluturas_Click(object sender, EventArgs e)
    {
        IncarcaFluturasi(txtFiltruFluturas.Text);
    }
}