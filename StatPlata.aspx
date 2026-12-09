<%@ Page Title="Stat de Plata" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="StatPlata.aspx.cs" Inherits="StatPlata" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @page { size: A3 landscape; margin: 15mm; }
        .stat-table { width: 100%; border-collapse: collapse; font-size: 13px; }
        .stat-table th, .stat-table td { border: 1px solid #000; padding: 6px; text-align: right; }
        .stat-table th:nth-child(2), .stat-table td:nth-child(2),
        .stat-table th:nth-child(3), .stat-table td:nth-child(3),
        .stat-table th:nth-child(4), .stat-table td:nth-child(4) { text-align: left; }
        .stat-footer { font-weight: bold; background-color: #e2e8f0; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="no-print" style="background:#f1f5f9; padding:12px; border-radius:4px; margin-bottom:20px;">
        <b>Luna / Titlu fisier PDF (Bonus): </b>
        <asp:TextBox ID="txtNumeRaport" runat="server" Width="250px" Text="Stat_Plata_Noiembrie_2026" />
        &nbsp;&nbsp;
        <button type="button" onclick="seteazaTitluSiPrinteaza()" style="background:#16a34a; color:white; border:none; padding:8px 16px; font-weight:bold; cursor:pointer;">
            Tipareste / Salveaza PDF (Format A3)
        </button>
    </div>

    <script>
        function seteazaTitluSiPrinteaza() {
            var numeFisier = document.getElementById('<%= txtNumeRaport.ClientID %>').value;
            if (numeFisier) document.title = numeFisier;
            window.print();
        }
    </script>

    <!-- Formatul raportului conform punctului 4.a -->
    <div style="text-align:center; margin-bottom:15px;">
        <h2 style="margin:0;">STAT DE PLATA</h2>
        <div>DATA GENERARII: <b><asp:Label ID="lblDataStat" runat="server" /></b></div>
    </div>

    <asp:GridView ID="gvStatPlata" runat="server" AutoGenerateColumns="False" ShowFooter="True"
        CssClass="stat-table" OnRowDataBound="gvStatPlata_RowDataBound">
        <HeaderStyle BackColor="#cbd5e1" Font-Bold="true" />
        <FooterStyle CssClass="stat-footer" />
        <Columns>
            <asp:BoundField DataField="NR_CRT" HeaderText="NR.CRT" FooterText="Total:" />
            <asp:BoundField DataField="NUME" HeaderText="NUME" />
            <asp:BoundField DataField="PRENUME" HeaderText="PRENUME" />
            <asp:BoundField DataField="FUNCTIE" HeaderText="FUNCTIE" />
            <asp:BoundField DataField="SALAR_BAZA" HeaderText="SALAR_BAZA" />
            <asp:BoundField DataField="SPOR_PROC" HeaderText="SPOR_%" />
            <asp:BoundField DataField="PREMII_BRUTE" HeaderText="PREMII_BRUTE" />
            <asp:BoundField DataField="TOTAL_BRUT" HeaderText="TOTAL_BRUT" />
            <asp:BoundField DataField="BRUT_IMPOZABIL" HeaderText="BRUT_IMPOZABIL" />
            <asp:BoundField DataField="CAS" HeaderText="CAS (25%)" />
            <asp:BoundField DataField="CASS" HeaderText="CASS (10%)" />
            <asp:BoundField DataField="IMPOZIT" HeaderText="IMPOZIT (10%)" />
            <asp:BoundField DataField="RETINERI" HeaderText="RETINERI" />
            <asp:BoundField DataField="VIRAT_CARD" HeaderText="VIRAT_CARD" />
        </Columns>
    </asp:GridView>
</asp:Content>