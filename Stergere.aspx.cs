using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Stergere : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            CautaAngajati();
        }
    }

    private void CautaAngajati()
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string sql = "SELECT * FROM ANGAJATI WHERE 1=1";
            if (!string.IsNullOrWhiteSpace(txtNumeCautat.Text))
                sql += " AND NUME LIKE @Nume";
            if (!string.IsNullOrWhiteSpace(txtPrenumeCautat.Text))
                sql += " AND PRENUME LIKE @Prenume";

            SqlCommand cmd = new SqlCommand(sql, conn);
            if (!string.IsNullOrWhiteSpace(txtNumeCautat.Text))
                cmd.Parameters.AddWithValue("@Nume", "%" + txtNumeCautat.Text.Trim() + "%");
            if (!string.IsNullOrWhiteSpace(txtPrenumeCautat.Text))
                cmd.Parameters.AddWithValue("@Prenume", "%" + txtPrenumeCautat.Text.Trim() + "%");

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvStergere.DataSource = dt;
            gvStergere.DataBind();

            if (dt.Rows.Count == 0)
            {
                lblMesajStergere.ForeColor = System.Drawing.Color.Red;
                lblMesajStergere.Text = "Nu a fost gasit niciun angajat conform criteriilor introduse!";
            }
            else
            {
                lblMesajStergere.ForeColor = System.Drawing.Color.DarkBlue;
                lblMesajStergere.Text = $"Au fost gasite {dt.Rows.Count} inregistrari. Selectati angajatul pe care doriti sa il stergeti.";
            }
        }
    }

    protected void btnCautaStergere_Click(object sender, EventArgs e)
    {
        CautaAngajati();
    }

    protected void gvStergere_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int nrCrt = Convert.ToInt32(gvStergere.DataKeys[e.RowIndex].Value);
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlTransaction tran = conn.BeginTransaction();
            try
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM ANGAJATI WHERE NR_CRT = @Id", conn, tran);
                cmd.Parameters.AddWithValue("@Id", nrCrt);
                cmd.ExecuteNonQuery();
                tran.Commit();

                CautaAngajati();
                lblMesajStergere.ForeColor = System.Drawing.Color.Green;
                lblMesajStergere.Text = $"Angajatul cu NR. CRT {nrCrt} a fost sters cu succes!";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                lblMesajStergere.ForeColor = System.Drawing.Color.Red;
                lblMesajStergere.Text = "Eroare la stergere: " + ex.Message;
            }
        }
    }
}