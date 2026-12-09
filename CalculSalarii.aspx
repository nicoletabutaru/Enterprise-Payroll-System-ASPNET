<%@ Page Title="Calcul Salarii" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="CalculSalarii.aspx.cs" Inherits="CalculSalarii" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Situatie Calcul Salarii (Read-Only)</h2>
    <p style="color:#475569;">Vizualizarea completa a salariilor calculate. Coloanele pe fundal galben reprezinta valorile calculate automat conform procentelor in vigoare.</p>
    <hr />

    <div style="background:#f1f5f9; padding:12px; border-radius:4px; margin-bottom:15px;">
        <b>Cautare rapida: </b>
        <asp:TextBox ID="txtSearchCalc" runat="server" Width="220px" placeholder="Nume sau prenume..." />
        <asp:Button ID="btnSearchCalc" runat="server" Text="Filtreaza" BackColor="#2563eb" ForeColor="White" BorderStyle="None" Height="26px" Width="90px" OnClick="btnSearchCalc_Click" />
        &nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnRecalculeazaTot" runat="server" Text="Forteaza Recalculare Toate Salariile" BackColor="#0d9488" ForeColor="White" BorderStyle="None" Height="26px" Width="240px" OnClick="btnRecalculeazaTot_Click" />
    </div>

    <asp:Label ID="lblConfirmCalc" runat="server" Font-Bold="true" ForeColor="Green" />
    <br /><br />

    <asp:GridView ID="gvCalcul" runat="server" AutoGenerateColumns="False" AllowPaging="True" PageSize="20"
        OnPageIndexChanging="gvCalcul_PageIndexChanging" CellPadding="6" BorderColor="#CBD5E1" BorderWidth="1px" Width="100%">
        <HeaderStyle BackColor="#1e293b" ForeColor="White" />
        <RowStyle BackColor="#ffffff" />
        <AlternatingRowStyle BackColor="#f8fafc" />
        <Columns>
            <asp:BoundField DataField="NR_CRT" HeaderText="NR.CRT" ItemStyle-BackColor="#fef08a" />
            <asp:TemplateField HeaderText="POZA">
                <ItemTemplate>
                    <asp:Image ID="imgAng" runat="server" ImageUrl='<%# Eval("POZA") %>' Width="40px" Height="40px" Visible='<%# Eval("POZA") != DBNull.Value %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="NUME" HeaderText="NUME" />
            <asp:BoundField DataField="PRENUME" HeaderText="PRENUME" />
            <asp:BoundField DataField="FUNCTIE" HeaderText="FUNCTIE" />
            <asp:BoundField DataField="SALAR_BAZA" HeaderText="SALAR_BAZA" />
            <asp:BoundField DataField="SPOR_PROC" HeaderText="SPOR_%" />
            <asp:BoundField DataField="PREMII_BRUTE" HeaderText="PREMII" />
            <asp:BoundField DataField="TOTAL_BRUT" HeaderText="TOTAL_BRUT" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
            <asp:BoundField DataField="BRUT_IMPOZABIL" HeaderText="BRUT_IMPOZ" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="CAS" HeaderText="CAS" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="CASS" HeaderText="CASS" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="IMPOZIT" HeaderText="IMPOZIT" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="RETINERI" HeaderText="RETINERI" />
            <asp:BoundField DataField="VIRAT_CARD" HeaderText="VIRAT_CARD" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
        </Columns>
    </asp:GridView>
</asp:Content>