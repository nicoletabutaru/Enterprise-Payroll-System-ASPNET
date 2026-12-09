<%@ Page Title="Fluturasi Salariu" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Fluturasi.aspx.cs" Inherits="Fluturasi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .fluturas-box {
            border: 1px dashed #334155;
            padding: 15px 25px;
            margin-bottom: 20px;
            page-break-inside: avoid;
            background-color: #ffffff;
        }
        .fluturas-grid {
            width: 100%;
            border-collapse: collapse;
            font-family: 'Courier New', Courier, monospace;
            font-size: 14px;
        }
        .fluturas-grid td { padding: 4px 10px; }
        .col-val { text-align: right; font-weight: bold; padding-right: 40px !important; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="no-print" style="background:#f1f5f9; padding:12px; border-radius:4px; margin-bottom:20px;">
        <b>Filtrare Fluturas (Nume / Prenume): </b>
        <asp:TextBox ID="txtFiltruFluturas" runat="server" Width="200px" placeholder="Lasati gol pentru TOTI..." />
        <asp:Button ID="btnFiltreazaFluturas" runat="server" Text="Afiseaza" BackColor="#2563eb" ForeColor="White" BorderStyle="None" Height="28px" Width="90px" OnClick="btnFiltreazaFluturas_Click" />
        &nbsp;&nbsp;&nbsp;
        <button type="button" onclick="window.print()" style="background:#16a34a; color:white; border:none; padding:8px 16px; font-weight:bold; cursor:pointer;">
            Tipareste Fluturasi
        </button>
    </div>

    <!-- Repeater care genereaza fiecare fluturas pe 2 coloane conform punctului 4.b -->
    <asp:Repeater ID="rptFluturasi" runat="server">
        <ItemTemplate>
            <div class="fluturas-box">
                <div style="margin-bottom:8px; font-weight:bold;">DATA: <%= DateTime.Now.ToString("dd.MM.yyyy") %></div>
                <table class="fluturas-grid">
                    <tr>
                        <td>NR.CRT.</td>
                        <td class="col-val"><%# Eval("NR_CRT") %></td>
                        <td>IMPOZIT</td>
                        <td class="col-val"><%# Eval("IMPOZIT") %></td>
                    </tr>
                    <tr>
                        <td>NUME</td>
                        <td class="col-val"><%# Eval("NUME") %></td>
                        <td>CAS (Pensie)</td>
                        <td class="col-val"><%# Eval("CAS") %></td>
                    </tr>
                    <tr>
                        <td>PRENUME</td>
                        <td class="col-val"><%# Eval("PRENUME") %></td>
                        <td>CASS (Sanatate)</td>
                        <td class="col-val"><%# Eval("CASS") %></td>
                    </tr>
                    <tr>
                        <td>FUNCTIE</td>
                        <td class="col-val"><%# Eval("FUNCTIE") %></td>
                        <td>RETINERI</td>
                        <td class="col-val"><%# Eval("RETINERI") %></td>
                    </tr>
                    <tr>
                        <td>SALAR_BAZA</td>
                        <td class="col-val"><%# Eval("SALAR_BAZA") %></td>
                        <td><b>VIRAT_CARD</b></td>
                        <td class="col-val" style="font-size:16px; border-top:1px solid #000;"><%# Eval("VIRAT_CARD") %></td>
                    </tr>
                    <tr>
                        <td>SPOR_%</td>
                        <td class="col-val"><%# Eval("SPOR_PROC") %></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>PREMII_BRUTE</td>
                        <td class="col-val"><%# Eval("PREMII_BRUTE") %></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>TOTAL_BRUT</td>
                        <td class="col-val"><%# Eval("TOTAL_BRUT") %></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>BRUT_IMPOZABIL</td>
                        <td class="col-val"><%# Eval("BRUT_IMPOZABIL") %></td>
                        <td></td>
                        <td></td>
                    </tr>
                </table>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>