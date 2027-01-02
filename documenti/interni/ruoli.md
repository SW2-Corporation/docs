# Ruoli e rotazione

Ruoli di progetto di SW2 Corporation, con i cambi nel tempo. Secondo la modalità adottata con la decisione VI-2026-12-29.4, `dati/ruoli.csv` continua a registrare i periodi di sprint (il Responsabile in carica per l'intero sprint e le preferenze della matrice di rotazione per gli altri membri) per alimentare il sito e i controlli sulle approvazioni, mentre il turno operativo per singola issue — anche con più ruoli nella stessa giornata — è tracciato in `dati/ore.csv`. Questo file spiega le regole e riporta la tabella delle preferenze per sprint.

## Regole

Decise nella riunione interna del 2026-10-16 (decisioni VI-2026-10-16.2, VI-2026-10-16.3 e VI-2026-10-16.4), fissate nella Dichiarazione degli impegni v1.0.0, approvata il 2026-10-29, aggiornate nella v2.0.0, approvata il 2026-11-29, e precisate nella riunione interna del 2026-12-29 (decisione VI-2026-12-29.4):

- dal 2026-11-03 si lavora per sprint di due settimane, dal martedì al lunedì di due settimane dopo;
- con la decisione VI-2026-12-29.4 (sulla base dei turni più brevi ammessi dalla Dichiarazione degli impegni v2.0.0), il ruolo operativo si assume con la issue e il turno dura finché si lavora con lo stesso ruolo;
- ogni membro può prendere più issue, ma ricopre un solo ruolo alla volta: mentre lavora a una issue ricopre il ruolo indicato, registra le ore in `dati/ore.csv` con quel ruolo e la chiude;
- solo il Responsabile resta in carica per l'intero sprint, non può esserlo per due sprint di fila (compreso il passaggio dalla candidatura al primo sprint) e può prendere anche issue di altri ruoli registrando quelle ore con il ruolo della issue;
- nessuno verifica un proprio prodotto: la verifica spetta a chi non ha lavorato al prodotto (con il ruolo di Verificatore per documenti e verbali; con il ruolo di Verificatore o Amministratore per sito e strumenti);
- la matrice di rotazione indica per ciascuno sprint il Responsabile in carica e le preferenze di ruolo per gli altri membri;
- restano invariati il preventivo orario per ruolo (`dati/preventivo.toml`), il limite individuale tra 80 e 95 ore e l'obbligo per ogni membro di coprire ciascuno dei sei ruoli con ore contate per C9, cioè dallo sprint 2 in poi (VI-2026-11-13.3);
- le consegne del ruolo di Responsabile e delle attività trasversali di sprint si passano all'apertura dello sprint; le issue in corso restano a chi le ha iniziate.

I sei ruoli sono Responsabile, Amministratore, Analista, Progettista, Programmatore e Verificatore.

## Periodo della candidatura

Dal 2026-10-16 al 2026-11-02, fino all'aggiudicazione del 2026-11-03.

| Ruolo | Membro |
|---|---|
| Responsabile | Matteo Bellato |
| Amministratore | Davide Baraldo |
| Analista | Patrizio Eleuteri |
| Analista | Oussama Mahdi |
| Verificatore | Alessandro Paduret |
| Verificatore | David Sirbu |

Progettista e Programmatore non sono assegnati: prima dell'aggiudicazione non ci sono attività di progettazione né di codifica.

## Rotazione per sprint

Matrice della Dichiarazione degli impegni v2.0.0, dall'aggiudicazione del 2026-11-03 alla consegna del 2027-03-19. Dalla decisione VI-2026-12-29.4 la matrice indica per ciascuno sprint il Responsabile in carica e le preferenze di ruolo per gli altri membri, mentre il ruolo operativo viene assunto per singola issue.

| Sprint | Periodo |
|---|---|
| S1 | 2026-11-03 → 2026-11-16 |
| S2 | 2026-11-17 → 2026-11-30 |
| S3 | 2026-12-01 → 2026-12-18 |
| S4 | 2026-12-19 → 2026-12-28 |
| S5 | 2026-12-29 → 2027-01-11 |
| S6 | 2027-01-12 → 2027-01-25 |
| S7 | 2027-01-26 → 2027-02-08 |
| S8 | 2027-02-09 → 2027-02-22 |
| S9 | 2027-02-23 → 2027-03-08 |
| S10 | 2027-03-09 → 2027-03-22 |

Lo sprint 3 è prolungato fino al 2026-12-18 (VI-2026-12-11.5): lo sprint 4 comincia il giorno dopo e mantiene la fine prevista (Norme di Progetto, sezione Issue in corso alla chiusura dello sprint).

| Membro | S1 | S2 | S3 | S4 | S5 | S6 | S7 | S8 | S9 | S10 |
|---|---|---|---|---|---|---|---|---|---|---|
| Davide Baraldo | AN | VE | PO | RE | AN | AM | PR | VE | PO | AM |
| Matteo Bellato | AM | AN | PR | VE | PO | VE | AN | PO | AM | RE |
| Patrizio Eleuteri | RE | AN | VE | PO | PR | RE | PO | AM | VE | PO |
| Oussama Mahdi | AN | RE | AN | VE | AM | PR | RE | PO | VE | PR |
| Alessandro Paduret | PR | AM | RE | AN | VE | PO | PR | RE | PO | VE |
| David Sirbu | VE | PO | AM | PR | RE | AN | VE | PR | RE | VE |

Legenda: RE Responsabile, AM Amministratore, AN Analista, PR Progettista, PO Programmatore, VE Verificatore.

In ogni sprint c'è un solo Responsabile e almeno un Verificatore. Negli sprint 4 e 7, di festività e di esami, non è previsto l'Amministratore. Nello sprint 7 Alessandro Paduret è Progettista (VI-2026-11-13.3): il suo unico turno da Progettista cadeva nello sprint 1, prima delle ore contate per C9.

## Come si aggiorna

- **Apertura o prolungamento di uno sprint**: aggiungere in `dati/ruoli.csv` le righe del periodo (`inizio`, `fine`, `membro`, `ruolo`, con il Responsabile in carica e le preferenze della matrice per gli altri membri), senza sovrapporre i periodi dello stesso membro; se cambiano le date dello sprint, aggiornare la tabella dei periodi di questo file.
- **Cambio di ruolo operativo durante lo sprint**: tracciato per singola issue in `dati/ore.csv` (`data`, `membro`, `ruolo`, `ore`, `riferimento`), anche quando lo stesso membro svolge ruoli diversi su issue diverse nella stessa giornata.
- **Decisioni a verbale**: riportare nel verbale della riunione eventuali modifiche alle regole di rotazione, alle date di sprint o al Responsabile in carica.

## Storico delle modifiche

| Data | Modifica |
|---|---|
| 2026-12-31 | Adeguamento alla decisione VI-2026-12-29.4: ruoli operativi assunti per singola issue, Responsabile in carica per l'intero sprint, matrice come preferenze di sprint e tracciamento su `dati/ore.csv` e `dati/ruoli.csv`. |
| 2026-12-29 | Turni dello sprint 5, dal 2026-12-29 al 2027-01-11, aggiunti a `dati/ruoli.csv` dalla colonna S5: periodo e matrice non cambiano. |
| 2026-12-18 | Sprint 3 prolungato fino al 2026-12-18 (VI-2026-12-11.5) e sprint 4 dal 2026-12-19; regole e matrice allineate alla Dichiarazione degli impegni v2.0.0. |
| 2026-10-30 | Regole e matrice di rotazione allineate alla Dichiarazione degli impegni v1.0.0 (decisione VI-2026-10-30.1). |
| 2026-10-18 | Prima versione: ruoli della candidatura e proposta di rotazione per sprint. |
