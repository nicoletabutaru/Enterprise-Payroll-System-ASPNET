<%@ Page Title="Adaugare Angajati" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Adaugare.aspx.cs" Inherits="Adaugare" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Adaugare Angajat Nou</h2>
    <p style="color:#475569;">Completati campurile de mai jos. Valorile calculate (Total Brut, CAS, CASS, Impozit, Virat Card) se genereaza automat la salvare.</p>
    <hr />

    <table cellpadding="6" style="max-width: 650px;">
        <tr>
            <td><b>Nume:*</b></td>
            <td>
                <asp:TextBox ID="txtNume" runat="server" Width="220px" />
                <asp:RequiredFieldValidator ID="rfvNume" runat="server" ControlToValidate="txtNume" ErrorMessage="Numele este obligatoriu!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Prenume:*</b></td>
            <td>
                <asp:TextBox ID="txtPrenume" runat="server" Width="220px" />
                <asp:RequiredFieldValidator ID="rfvPrenume" runat="server" ControlToValidate="txtPrenume" ErrorMessage="Prenumele este obligatoriu!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Functie:*</b></td>
            <td>
                <asp:TextBox ID="txtFunctie" runat="server" Width="220px" />
                <asp:RequiredFieldValidator ID="rfvFunctie" runat="server" ControlToValidate="txtFunctie" ErrorMessage="Functia este obligatorie!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Salar Baza (RON):*</b></td>
            <td>
                <asp:TextBox ID="txtSalarBaza" runat="server" Width="220px" />
                <asp:RequiredFieldValidator ID="rfvSalar" runat="server" ControlToValidate="txtSalarBaza" ErrorMessage="Introduceti salarul!" ForeColor="Red" Display="Dynamic" />
                <asp:RangeValidator ID="rvSalar" runat="server" ControlToValidate="txtSalarBaza" Type="Integer" MinimumValue="1" MaximumValue="1000000" ErrorMessage="Salarul trebuie sa fie un numar intreg > 0!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Spor (%):</b></td>
            <td>
                <asp:TextBox ID="txtSpor" runat="server" Width="220px" Text="0" />
                <asp:RangeValidator ID="rvSpor" runat="server" ControlToValidate="txtSpor" Type="Integer" MinimumValue="0" MaximumValue="200" ErrorMessage="Sporul trebuie sa fie intre 0 si 200%!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Premii Brute (RON):</b></td>
            <td>
                <asp:TextBox ID="txtPremii" runat="server" Width="220px" Text="0" />
                <asp:RangeValidator ID="rvPremii" runat="server" ControlToValidate="txtPremii" Type="Integer" MinimumValue="0" MaximumValue="1000000" ErrorMessage="Valoare invalida (>= 0)!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Retineri (RON):</b></td>
            <td>
                <asp:TextBox ID="txtRetineri" runat="server" Width="220px" Text="0" />
                <asp:RangeValidator ID="rvRetineri" runat="server" ControlToValidate="txtRetineri" Type="Integer" MinimumValue="0" MaximumValue="1000000" ErrorMessage="Valoare invalida (>= 0)!" ForeColor="Red" Display="Dynamic" />
            </td>
        </tr>
        <tr>
            <td><b>Poza Angajat (Optional):</b></td>
            <td>
                <asp:FileUpload ID="fuPoza" runat="server" />
            </td>
        </tr>
        <tr>
            <td></td>
            <td style="padding-top:15px;">
                <asp:Button ID="btnSalveaza" runat="server" Text="Salveaza si Calculeaza Salariu" BackColor="#16a34a" ForeColor="White" Font-Bold="true" BorderStyle="None" Height="35px" Width="230px" OnClick="btnSalveaza_Click" />
            </td>
        </tr>
    </table>

    <br />
    <asp:Label ID="lblMesaj" runat="server" Font-Bold="true" />
    <br /><br />

    <asp:DetailsView ID="dvRezultat" runat="server" AutoGenerateRows="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="Solid" BorderWidth="1px" CellPadding="6" Width="400px" Visible="false">
        <HeaderTemplate><b>Rezultat Calcul Salariu Nou Adaugat</b></HeaderTemplate>
        <Fields>
            <asp:BoundField DataField="NR_CRT" HeaderText="NR. CRT" />
            <asp:BoundField DataField="NUME" HeaderText="NUME" />
            <asp:BoundField DataField="PRENUME" HeaderText="PRENUME" />
            <asp:BoundField DataField="TOTAL_BRUT" HeaderText="TOTAL BRUT" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
            <asp:BoundField DataField="CAS" HeaderText="CAS (Pensie)" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="CASS" HeaderText="CASS (Sanatate)" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="BRUT_IMPOZABIL" HeaderText="BRUT IMPOZABIL" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="IMPOZIT" HeaderText="IMPOZIT" ItemStyle-BackColor="#fef08a" />
            <asp:BoundField DataField="VIRAT_CARD" HeaderText="VIRAT CARD" ItemStyle-BackColor="#fef08a" ItemStyle-Font-Bold="true" />
        </Fields>
    </asp:DetailsView>
</asp:Content>