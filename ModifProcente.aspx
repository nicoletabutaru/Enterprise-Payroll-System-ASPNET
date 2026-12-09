<%@ Page Title="Modificare Procente" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ModifProcente.aspx.cs" Inherits="ModifProcente" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Modificare Procente Contributii si Impozit (MODIF_PROCENTE)</h2>
    <p style="color:#475569;">Accesul la modificarea cotelor procentuale este protejat prin parola criptata. Dupa salvare, salariile tuturor angajatilor se recalculeaza automat.</p>
    <hr />

    <table cellpadding="8" style="max-width:550px; background:#f8fafc; border:1px solid #cbd5e1; padding:15px;">
        <tr>
            <td><b>CAS - Pensie (%):*</b></td>
            <td>
                <asp:TextBox ID="txtCAS" runat="server" Width="120px" />
                <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtCAS" ErrorMessage="*" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td><b>CASS - Sanatate (%):*</b></td>
            <td>
                <asp:TextBox ID="txtCASS" runat="server" Width="120px" />
                <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtCASS" ErrorMessage="*" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td><b>Impozit pe venit (%):*</b></td>
            <td>
                <asp:TextBox ID="txtImpozit" runat="server" Width="120px" />
                <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="txtImpozit" ErrorMessage="*" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td colspan="2"><hr /></td>
        </tr>
        <tr>
            <td><b>Parola Curenta (Obligatorie):*</b></td>
            <td>
                <asp:TextBox ID="txtParolaCurenta" runat="server" TextMode="Password" Width="200px" />
                <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtParolaCurenta" ErrorMessage="Introduceti parola!" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td><b>Parola Noua (Optional):</b></td>
            <td>
                <asp:TextBox ID="txtParolaNoua" runat="server" TextMode="Password" Width="200px" placeholder="Lasati gol daca nu schimbati" />
            </td>
        </tr>
        <tr>
            <td></td>
            <td style="padding-top:10px;">
                <asp:Button ID="btnSalveazaProcente" runat="server" Text="Actualizeaza Procente & Recalculeaza" BackColor="#1d4ed8" ForeColor="White" Font-Bold="true" BorderStyle="None" Height="36px" Width="260px" OnClick="btnSalveazaProcente_Click" />
            </td>
        </tr>
    </table>

    <br />
    <asp:Label ID="lblMsgProcente" runat="server" Font-Bold="true" />
</asp:Content>