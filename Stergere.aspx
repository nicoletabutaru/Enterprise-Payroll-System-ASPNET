<%@ Page Title="Stergere Angajati" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Stergere.aspx.cs" Inherits="Stergere" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Stergere Angajati</h2>
    <p style="color:#475569;">Cautati angajatul dupa Nume si/sau Prenume. Daca exista mai multe persoane cu acelasi nume, selectati inregistrarea dorita din tabel.</p>
    <hr />

    <div style="background:#f1f5f9; padding:12px; border-radius:4px; margin-bottom:15px;">
        <b>Nume: </b><asp:TextBox ID="txtNumeCautat" runat="server" Width="180px" />
        &nbsp;&nbsp;
        <b>Prenume: </b><asp:TextBox ID="txtPrenumeCautat" runat="server" Width="180px" />
        &nbsp;&nbsp;
        <asp:Button ID="btnCautaStergere" runat="server" Text="Cauta Angajat" BackColor="#2563eb" ForeColor="White" BorderStyle="None" Height="28px" Width="120px" OnClick="btnCautaStergere_Click" />
    </div>

    <asp:Label ID="lblMesajStergere" runat="server" Font-Bold="true" />
    <br /><br />

    <asp:GridView ID="gvStergere" runat="server" AutoGenerateColumns="False" DataKeyNames="NR_CRT"
        OnRowDeleting="gvStergere_RowDeleting" CellPadding="8" BorderColor="#CBD5E1" BorderWidth="1px" Width="100%">
        <HeaderStyle BackColor="#991b1b" ForeColor="White" Font-Bold="true" />
        <RowStyle BackColor="#ffffff" />
        <AlternatingRowStyle BackColor="#fef2f2" />
        <Columns>
            <asp:BoundField DataField="NR_CRT" HeaderText="NR. CRT" />
            <asp:BoundField DataField="NUME" HeaderText="NUME" />
            <asp:BoundField DataField="PRENUME" HeaderText="PRENUME" />
            <asp:BoundField DataField="FUNCTIE" HeaderText="FUNCTIE" />
            <asp:BoundField DataField="SALAR_BAZA" HeaderText="SALAR BAZA" />
            <asp:BoundField DataField="VIRAT_CARD" HeaderText="VIRAT CARD" />
            <asp:TemplateField HeaderText="Actiune">
                <ItemTemplate>
                    <asp:Button ID="btnDel" runat="server" CommandName="Delete" Text="Sterge Angajat"
                        BackColor="#dc2626" ForeColor="White" BorderStyle="None" Height="28px" Width="120px"
                        OnClientClick="return confirm('Sunteti sigur ca doriti sa stergeti definitiv acest angajat?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>