using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class StatPlata : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;
    int sumaTotalBrut = 0;
    int sumaViratCard = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblDataStat.Text = DateTime.Now.ToString("dd.MM.yyyy");
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ANGAJATI ORDER BY NR_CRT ASC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvStatPlata.DataSource = dt;
                gvStatPlata.DataBind();
            }
        }
    }

    protected void gvStatPlata_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            sumaTotalBrut += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "TOTAL_BRUT"));
            sumaViratCard += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "VIRAT_CARD"));
        }
        else if (e.Row.RowType == DataControlRowType.Footer)
        {
            e.Row.Cells[7].Text = sumaTotalBrut.ToString("N0");
            e.Row.Cells[13].Text = sumaViratCard.ToString("N0");
        }
    }
}