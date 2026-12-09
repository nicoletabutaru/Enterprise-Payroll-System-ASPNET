using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Actualizare : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            IncarcaDate();
        }
    }

    private void IncarcaDate(string filtru = "")
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string sql = "SELECT * FROM ANGAJATI";
            if (!string.IsNullOrWhiteSpace(filtru))
            {
                sql += " WHERE NUME LIKE @f OR PRENUME LIKE @f OR FUNCTIE LIKE @f";
            }
            sql += " ORDER BY NR_CRT ASC";

            SqlCommand cmd = new SqlCommand(sql, conn);
            if (!string.IsNullOrWhiteSpace(filtru))
            {
                cmd.Parameters.AddWithValue("@f", "%" + filtru.Trim() + "%");
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvActualizare.DataSource = dt;
            gvActualizare.DataBind();
        }
    }

    protected void btnCauta_Click(object sender, EventArgs e)
    {
        gvActualizare.PageIndex = 0;
        IncarcaDate(txtCauta.Text);
    }

    protected void btnArataToti_Click(object sender, EventArgs e)
    {
        txtCauta.Text = "";
        gvActualizare.PageIndex = 0;
        IncarcaDate();
    }

    protected void gvActualizare_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvActualizare.PageIndex = e.NewPageIndex;
        IncarcaDate(txtCauta.Text);
    }

    protected void btnSalveazaTot_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlTransaction tran = conn.BeginTransaction();
            try
            {
                foreach (GridViewRow row in gvActualizare.Rows)
                {
                    if (row.RowType == DataControlRowType.DataRow)
                    {
                        int nrCrt = Convert.ToInt32(gvActualizare.DataKeys[row.RowIndex].Value);
                        string nume = ((TextBox)row.FindControl("txtNume")).Text.Trim();
                        string prenume = ((TextBox)row.FindControl("txtPrenume")).Text.Trim();
                        string functie = ((TextBox)row.FindControl("txtFunctie")).Text.Trim();
                        int salar = int.Parse(((TextBox)row.FindControl("txtSalar")).Text);
                        int spor = int.Parse(((TextBox)row.FindControl("txtSpor")).Text);
                        int premii = int.Parse(((TextBox)row.FindControl("txtPremii")).Text);
                        int retineri = int.Parse(((TextBox)row.FindControl("txtRetineri")).Text);

                        if (salar <= 0 || spor < 0 || premii < 0 || retineri < 0)
                            throw new Exception($"Valori invalide la angajatul Nr. {nrCrt}!");

                        string sql = @"UPDATE ANGAJATI 
                                       SET NUME=@Nume, PRENUME=@Prenume, FUNCTIE=@Functie, 
                                           SALAR_BAZA=@Salar, SPOR_PROC=@Spor, PREMII_BRUTE=@Premii, RETINERI=@Retineri 
                                       WHERE NR_CRT=@Id";
                        SqlCommand cmd = new SqlCommand(sql, conn, tran);
                        cmd.Parameters.AddWithValue("@Nume", nume);
                        cmd.Parameters.AddWithValue("@Prenume", prenume);
                        cmd.Parameters.AddWithValue("@Functie", functie);
                        cmd.Parameters.AddWithValue("@Salar", salar);
                        cmd.Parameters.AddWithValue("@Spor", spor);
                        cmd.Parameters.AddWithValue("@Premii", premii);
                        cmd.Parameters.AddWithValue("@Retineri", retineri);
                        cmd.Parameters.AddWithValue("@Id", nrCrt);
                        cmd.ExecuteNonQuery();
                    }
                }

                tran.Commit();
                lblMsgActualizare.ForeColor = System.Drawing.Color.Green;
                lblMsgActualizare.Text = "Toate modificarile au fost salvate tranzactional si salariile au fost recalculate!";
                IncarcaDate(txtCauta.Text);
            }
            catch (Exception ex)
            {
                tran.Rollback();
                lblMsgActualizare.ForeColor = System.Drawing.Color.Red;
                lblMsgActualizare.Text = "Eroare la actualizare (tranzactie anulata): " + ex.Message;
            }
        }
    }
}