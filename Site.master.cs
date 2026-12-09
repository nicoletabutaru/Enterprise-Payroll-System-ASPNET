using System;
using System.Web.UI;

public partial class SiteMaster : MasterPage
{
    private readonly string[] imaginiReclame = { "~/Images/ad1.jpg", "~/Images/ad2.jpg", "~/Images/ad3.jpg" };

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblClock.Text = DateTime.Now.ToString("dd/MM/yyyy hh:mm:ss tt");
            IncarcaReclameAleatorii();
        }
    }

    protected void TimerClock_Tick(object sender, EventArgs e)
    {
        lblClock.Text = DateTime.Now.ToString("dd/MM/yyyy hh:mm:ss tt");
    }

    protected void TimerAds_Tick(object sender, EventArgs e)
    {
        IncarcaReclameAleatorii();
    }

    private void IncarcaReclameAleatorii()
    {
        Random rnd = new Random();
        int idx1 = rnd.Next(imaginiReclame.Length);
        int idx2 = (idx1 + 1) % imaginiReclame.Length;
        imgAd1.ImageUrl = imaginiReclame[idx1];
        imgAd2.ImageUrl = imaginiReclame[idx2];
    }
}