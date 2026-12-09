<%@ Page Title="Actualizare Date" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Actualizare.aspx.cs" Inherits="Actualizare" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Actualizare Date Angajati</h2>
    <p style="color:#475569;">Puteti cauta un angajat dupa nume/prenume sau puteti edita direct valorile pentru mai multi angajati consecutiv (navigare cu Tab / sageti). Coloanele galbene se recalculeaza automat la salvare.</p>
    <hr />

    <!-- Zona de Cautare (optimizata pentru 1000+ angajati) -->
    <div style="background:#f1f5f9; padding:12px; border-radius:4px; margin-bottom:15px;">
        <b>Cautare angajat (Nume / Prenume / Functie): </b>
        <asp:TextBox ID="txtCauta" runat="server" Width="250px" placeholder="Ex: Popescu..." />
        <asp:Button ID="btnCauta" runat="server" Text="Cauta" BackColor="#2563eb" ForeColor="White" BorderStyle="None" Height="26px" Width="80px" OnClick="btnCauta_Click" />
        <asp:Button ID="btnArataToti" runat="server" Text="Afiseaza Toti" BackColor="#64748b" ForeColor="White" BorderStyle="None" Height="26px" Width="100px" OnClick="btnArataToti_Click" />
    </div>

    <asp:Label ID="lblMsgActualizare" runat="server" Font-Bold="true" />
    <br /><br />

    <!-- Tabel cu editare directa in masa (toate inregistrarile editabile simultan + paginare) -->
    <asp:GridView ID="gvActualizare" runat="server" AutoGenerateColumns="False" DataKeyNames="NR_CRT"
        AllowPaging="True" PageSize="15" OnPageIndexChanging="gvActualizare_PageIndexChanging"
        CellPadding="6" BorderColor="#CBD5E1" BorderWidth="1px" Width="100%">
        <HeaderStyle BackColor="#1e293b" ForeColor="White" Font-Bold="true" />
        <RowStyle BackColor="#ffffff" />
        <AlternatingRowStyle BackColor="#f8fafc" />
        <Columns>
            <asp:BoundField DataField="NR_CRT" HeaderText="Nr." ReadOnly="True" />
            <asp:TemplateField HeaderText="NUME">
                <ItemTemplate><asp:TextBox ID="txtNume" runat="server" Text='<%# Eval("NUME") %>' Width="100px" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="PRENUME">
                <ItemTemplate><asp:TextBox ID="txtPrenume" runat="server" Text='<%# Eval("PRENUME") %>' Width="100px" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="FUNCTIE">
                <ItemTemplate><asp:TextBox ID="txtFunctie" runat="server" Text='<%# Eval("FUNCTIE") %>' Width="100px" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="SALAR_BAZA">
                <ItemTemplate><asp:TextBox ID="txtSalar" runat="server" Text='<%# Eval("SALAR_BAZA") %>' Width="75px" TextMode="Number" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="SPOR_%">
                <ItemTemplate><asp:TextBox ID="txtSpor" runat="server" Text='<%# Eval("SPOR_PROC") %>' Width="50px" TextMode="Number" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="PREMII">
                <ItemTemplate><asp:TextBox ID="txtPremii" runat="server" Text='<%# Eval("PREMII_BRUTE") %>' Width="65px" TextMode="Number" /></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="RETINERI">
                <ItemTemplate><asp:TextBox ID="txtRetineri" runat="server" Text='<%# Eval("RETINERI") %>' Width="65px" TextMode="Number" /></ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="TOTAL_BRUT" HeaderText="TOTAL BRUT" ReadOnly="True" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
            <asp:BoundField DataField="CAS" HeaderText="CAS" ReadOnly="True" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="CASS" HeaderText="CASS" ReadOnly="True" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="IMPOZIT" HeaderText="IMPOZIT" ReadOnly="True" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="VIRAT_CARD" HeaderText="VIRAT CARD" ReadOnly="True" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
        </Columns>
    </asp:GridView>

    <br />
    <asp:Button ID="btnSalveazaTot" runat="server" Text="Salveaza Modificarile si Recalculeaza" BackColor="#16a34a" ForeColor="White" Font-Bold="true" BorderStyle="None" Height="38px" Width="280px" OnClick="btnSalveazaTot_Click" />
</asp:Content>