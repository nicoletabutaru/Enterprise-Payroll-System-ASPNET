using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

public partial class Adaugare : Page
{
    string connStr = ConfigurationManager.ConnectionStrings["DbConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnSalveaza_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string calePoza = null;
        if (fuPoza.HasFile)
        {
            string ext = Path.GetExtension(fuPoza.FileName).ToLower();
            if (ext == ".jpg" || ext == ".jpeg" || ext == ".png")
            {
                string folderPoze = Server.MapPath("~/PozeAngajati/");
                if (!Directory.Exists(folderPoze)) Directory.CreateDirectory(folderPoze);

                string numeFisier = Guid.NewGuid().ToString() + ext;
                fuPoza.SaveAs(folderPoze + numeFisier);
                calePoza = "~/PozeAngajati/" + numeFisier;
            }
        }

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlTransaction tran = conn.BeginTransaction();
            try
            {
                string sql = @"INSERT INTO ANGAJATI (NUME, PRENUME, FUNCTIE, SALAR_BAZA, SPOR_PROC, PREMII_BRUTE, RETINERI, POZA) 
                               VALUES (@Nume, @Prenume, @Functie, @Salar, @Spor, @Premii, @Retineri, @Poza);
                               SELECT TOP 1 * FROM ANGAJATI ORDER BY NR_CRT DESC;";

                SqlCommand cmd = new SqlCommand(sql, conn, tran);
                cmd.Parameters.AddWithValue("@Nume", txtNume.Text.Trim());
                cmd.Parameters.AddWithValue("@Prenume", txtPrenume.Text.Trim());
                cmd.Parameters.AddWithValue("@Functie", txtFunctie.Text.Trim());
                cmd.Parameters.AddWithValue("@Salar", int.Parse(txtSalarBaza.Text));
                cmd.Parameters.AddWithValue("@Spor", string.IsNullOrEmpty(txtSpor.Text) ? 0 : int.Parse(txtSpor.Text));
                cmd.Parameters.AddWithValue("@Premii", string.IsNullOrEmpty(txtPremii.Text) ? 0 : int.Parse(txtPremii.Text));
                cmd.Parameters.AddWithValue("@Retineri", string.IsNullOrEmpty(txtRetineri.Text) ? 0 : int.Parse(txtRetineri.Text));
                cmd.Parameters.AddWithValue("@Poza", (object)calePoza ?? DBNull.Value);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                tran.Commit();

                dvRezultat.DataSource = dt;
                dvRezultat.DataBind();
                dvRezultat.Visible = true;

                lblMesaj.ForeColor = System.Drawing.Color.Green;
                lblMesaj.Text = "Angajatul a fost adaugat si salariul a fost calculat cu succes! Puteti introduce un alt angajat.";

                txtNume.Text = "";
                txtPrenume.Text = "";
                txtFunctie.Text = "";
                txtSalarBaza.Text = "";
                txtSpor.Text = "0";
                txtPremii.Text = "0";
                txtRetineri.Text = "0";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                lblMesaj.ForeColor = System.Drawing.Color.Red;
                lblMesaj.Text = "Eroare la salvare: " + ex.Message;
            }
        }
    }
}