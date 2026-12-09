# statistica-medica-short

Portale Quarto dei corsi di Statistica Medica per le Professioni Sanitarie (UniPD). Il sito si genera in `docs/` e lo pubblica GitHub Pages; le slide sono xaringan (`slides/*.Rmd`, con gli `.html` già compilati e copiati così come sono).

## Ancoraggio

| voce | valore |
|---|---|
| commit | automatici, deciso il 2026-11-09; il push lo fa [cl] |
| slug del vault | statistica-medica-short (ricavato dal nome della cartella il 2026-11-09, da confermare) |

## Convenzioni

- Ogni modifica ai sorgenti si committa insieme al render di `docs/` (`quarto render` dalla radice).
- Una pagina per corso e anno in `corsi/<anno>_<cdl>_<sede>.qmd`, linkata dal menu «CdL» di `_quarto.yml`; il link Moodle del corso è `bit.ly/<cdl>-<aa>-moodle`.
- Il calendario delle lezioni nelle pagine dei corsi resta generale (una voce per ambito, senza dettagli fra parentesi), come in `corsi/2026_ortottica_padova.qmd`.
- Le tabelle delle pagine dei corsi 2026 hanno le colonne «Inizio» e «Ore», compilate solo sulla prima riga di ogni giorno: fra parentesi i valori previsti, senza parentesi quelli delle lezioni già fatte. Le ore sono accademiche: una lezione di 4 ore ha una pausa di 15 minuti a metà e finisce 45 minuti prima della fine nominale, quindi dagli orari reali si scrive Ore = fine reale meno inizio, più 45 minuti (8:30-12:00 fa 4h15; precisato da [cl] il 2026-12-09). La tabella sta in un div `table-responsive`, che al telefono la fa scorrere dentro il suo riquadro invece di allargare la pagina.
- Le slide sono deck Quarto revealjs (`slides/0N-*.qmd`), autosufficienti e apribili offline: formule in MathML con il font Latin Modern Math incorporato (`slides/math-font.css`), tema in `slides/statmed.scss`, in stampa (tasto E) tutte le schede in fila (`slides/print-tabs.html`). Dal 2026-11-09 si modificano i `.qmd`; le versioni xaringan in `slides/xaringan/` restano come archivio, e `dev/xaringan2quarto.py` è servito alla migrazione (rilanciarlo sovrascrive i `.qmd`).
- In fondo a ogni sezione e a ogni deck (01-05) c'è una slide con la mappa dei concetti (Mermaid) e l'indice con i link alle slide; la mappa dei blocchi di tutto il corso sta in `slides/index.qmd`. Le slide si includono da `slides/_mappe/`, che `dev/mappe_concetti.py` genera da `dev/concetti.json` (concetti, prerequisiti diretti, blocchi). Se si aggiungono, tolgono o rinominano concetti o slide: si aggiorna `dev/concetti.json`, si renderizza, si rilancia lo script (legge gli id delle slide dagli HTML in `docs/slides/`) e si renderizza di nuovo.
- Le referenze bibliografiche e i link di approfondimento stanno in coda al deck, nella slide «Risorse utili», non nelle slide di contenuto (deciso da [cl] il 2026-11-10); le fonti dei dati degli esempi e i crediti delle immagini in una slide «Fonti» subito dopo, senza didascalie nel corpo (deciso da [cl] il 2026-11-11).
- Il corso non ha più la parte computazionale: nei deck 02-05 niente R, RStudio o Posit Cloud; il deck 01 resta sul sito come facoltativo (deciso da [cl] il 2026-11-10).
- Dopo ogni render, `dev/fix_mathml_accents.py` (post-render in `_quarto.yml`) sistema le barre nel MathML, che Chrome altrimenti disegna fuori posto; poi `dev/fix_math_wrap.py` tiene sulla stessa riga una formula in linea e le parentesi e la punteggiatura attaccate, perché Chrome va a capo subito prima o subito dopo un `<math>`.
- Le larghezze delle colonne della tabella (15/70/15) stanno nel front matter (`tbl-colwidths`), non nella riga `: {tbl-colwidths=...}` sotto la tabella: l'editor visuale di RStudio quella riga la cancella.
