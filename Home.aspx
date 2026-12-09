<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .info-card {
            background: #faf5ff;
            border: 1px solid #e9d5ff;
            border-top: 4px solid #7e22ce;
            border-radius: 8px;
            padding: 18px;
            box-shadow: 0 2px 6px rgba(88, 28, 135, 0.08);
        }
        .info-card.accent-red {
            background: #fff1f2;
            border-color: #fecdd3;
            border-top-color: #e11d48;
        }
        .info-card h3 {
            margin-top: 0;
            color: #4c1d95;
            font-size: 16px;
        }
        .info-card.accent-red h3 {
            color: #9f1239;
        }
        .info-card p {
            font-size: 13.5px;
            color: #374151;
            line-height: 1.5;
            margin-bottom: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Panou Principal &amp; Ghid de Operare</h2>
    <p style="color:#4b5563;">Bine ati venit in aplicatia de gestiune a personalului si calcul salarial. Selectati o optiune din meniul superior sau folositi cardurile de ghidaj de mai jos:</p>

    <div class="cards-grid">
        <div class="info-card">
            <h3>1. Adaugare Angajati</h3>
            <p>Inregistrati angajati noi cu validare automata a datelor. Campurile <b>Spor %</b> si <b>Retineri</b> au implicit valoarea 0, iar salariul net se calculeaza automat la salvare.</p>
        </div>

        <div class="info-card accent-red">
            <h3>2. Actualizare Date</h3>
            <p>Cautati rapid angajati dupa nume/prenume sau parcurgeti tabelul pentru a modifica in masa salariile, sporurile, primele si retinerile.</p>
        </div>

        <div class="info-card">
            <h3>3. Stergere Angajati</h3>
            <p>Identificati angajatul dorit prin cautare, selectati inregistrarea exacta (in cazul numelor identice) si confirmati eliminarea din baza de date.</p>
        </div>

        <div class="info-card accent-red">
            <h3>4. Calcul Salarii (Read-Only)</h3>
            <p>Vizualizati situatia completa a tuturor angajatilor, inclusiv deducerile CAS (25%), CASS (10%), Impozit (10%) si suma finala virata pe card.</p>
        </div>

        <div class="info-card">
            <h3>5. Rapoarte Tiparibile (Stat &amp; Fluturasi)</h3>
            <p>Generati <b>Statul de Plata</b> in format A3 orizontal cu totaluri generale sau <b>Fluturasii individuali</b> pe doua coloane, gata de listare sau export PDF.</p>
        </div>

        <div class="info-card accent-red">
            <h3>6. Modificare Procente (Protejat)</h3>
            <p>Actualizati cotele de CAS, CASS si Impozit pe baza parolei criptate. Modificarea recalculeaza automat toate salariile.</p>
        </div>
    </div>
</asp:Content>