#import "/modello/documento.typ": documento
#import "/modello/comuni.typ": (
  costo-consuntivo, costo-totale, euro, g, gruppo, ore-membro, preventivo, rif-doc, rif-web, ripartizione,
  tabella-costi, tabella-ore,
)

#show: documento.with(
  titolo: "Piano di Progetto",
  sottotitolo: "Pianificazione operativa, gestione delle risorse, analisi dei rischi e controllo dei costi",
  uso: "esterno",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro: csv("piano-di-progetto.registro.csv"),
)

#set table.cell(breakable: false)

#let pianificazione = toml("/dati/pianificazione.toml")
#let fase-rtb = pianificazione.fase.find(f => f.nome == "Requirements and Technology Baseline")
#let fase-pb = pianificazione.fase.find(f => f.nome == "Product Baseline")
#let ore-rtb = fase-rtb.ore_previste
#let ore-pb = fase-pb.ore_previste
#let ore-totali = ripartizione.map(ore-membro).sum()

// soglia di dati/gruppo.toml con la virgola decimale
#let soglia(nome) = str(gruppo.soglie.at(nome)).replace(".", ",")

#let righe-ore = csv("/dati/ore.csv").slice(1).filter(r => r.len() == 5)
#let righe-ore-c8 = righe-ore.filter(r => r.at(0).trim() <= "2026-11-13")
#let righe-ore-pre-c9 = righe-ore.filter(r => r.at(0).trim() <= "2026-11-23")

#let controllo-coerenza = {
  assert.eq(ore-rtb + ore-pb, ore-totali, message: "Le ore RTB e PB di pianificazione.toml non sommano a 523")
  assert.eq(ore-totali, 523, message: "Il monte ore complessivo deve essere 523")
  assert.eq(righe-ore-pre-c9.len(), 0, message: "Nessuna ora deve risultare contabilizzata prima del 2026-11-24")
}
#let righe-ore-s2 = righe-ore.filter(r => r.at(0).trim() >= "2026-11-17" and r.at(0).trim() <= "2026-11-30")
#let ore-consuntive-s2 = righe-ore-s2.map(r => float(r.at(3).trim())).sum(default: 0.0)
#let costo-consuntivo-s2 = righe-ore-s2.map(r => float(r.at(3).trim()) * preventivo.tariffe.at(r.at(2).trim(), default: 0)).sum(default: 0.0)
#let ore-membro-s2(m) = righe-ore-s2.filter(r => r.at(1).trim() == m).map(r => float(r.at(3).trim())).sum(default: 0.0)
#let costo-membro-s2(m) = righe-ore-s2.filter(r => r.at(1).trim() == m).map(r => float(r.at(3).trim()) * preventivo.tariffe.at(r.at(2).trim(), default: 0)).sum(default: 0.0)
#let fmt-ore(x) = {
  let dec = int(calc.round(x * 10))
  str(calc.quo(dec, 10)) + "," + str(calc.rem(dec, 10))
}

= Introduzione

== Scopo del documento
Questo documento definisce la pianificazione delle attività del gruppo SW2 Corporation per la realizzazione del progetto SpecCheck (capitolato C9), proposto da Zucchetti S.p.A.

Il Piano di Progetto raccoglie l'analisi e la gestione dei rischi, il modello di sviluppo a sprint bisettimanali, la pianificazione delle macro-fasi e dei singoli sprint, la ripartizione delle risorse orarie ed economiche e la rendicontazione separata delle attività svolte su C8 prima del passaggio a C9.

== Scopo del prodotto
SpecCheck è un sistema per la verifica automatica della conformità tra casi d'uso, specifiche OpenSpec (`proposal.md` e `design.md`) e codice sorgente, integrato nell'ambiente OpenCode (versione 2.3.2) tramite estensioni e skill dedicate.

I casi d'uso sono redatti inizialmente in italiano in formato Markdown con diagrammi dichiarativi Mermaid secondo il modello del gruppo (VI-2026-12-01.14 e Norme di Progetto v0.9.0, dopo che Zucchetti S.p.A. ha confermato l'assenza di preferenze aziendali nel verbale esterno 2026-11-26) e organizzati secondo una struttura di file definita autonomamente dal gruppo (VE-2026-11-26.1). Il sistema classifica ogni caso d'uso secondo cinque esiti finiti (`coperto`, `parzialmente coperto`, `non coperto`, `incoerente`, `non determinabile`) (VE-2026-11-26.2) e concentra le prime prove di verifica del codice sul linguaggio TypeScript (VE-2026-11-26.3).

== Glossario
I termini tecnici o con significato specifico nel contesto del progetto sono raccolti nel glossario del gruppo. Alla prima occorrenza nel testo portano il pedice G e rimandano alla voce corrispondente sul sito del gruppo. I titoli delle sezioni non contengono marcature.

== Riferimenti

=== Riferimenti normativi
- #rif-web("Regolamento del progetto didattico di Ingegneria del Software 2026/27 (PD1)", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf", "2026-10-29").
- #rif-doc("Norme di Progetto", "0.10.0").
- #rif-doc("Verbale interno 2026-10-16", "1.0.0"), con le decisioni sugli sprint e sulla rotazione dei ruoli (VI-2026-10-16.3 e VI-2026-10-16.4).
- #rif-doc("Verbale interno 2026-11-03", "1.0.0"), con il recepimento dei rilievi di candidatura sulla flessibilità della ripartizione oraria per ruolo (VI-2026-11-03.2).
- #rif-doc("Verbale interno 2026-11-13", "1.0.0"), con la delibera di passaggio al capitolato C9 e la rideterminazione di preventivo e pianificazione (VI-2026-11-13.1, VI-2026-11-13.2 e VI-2026-11-13.3).
- #rif-doc("Verbale esterno 2026-11-17", "1.0.1") (approvato con firma il 2026-11-19), con le decisioni concordate con Zucchetti S.p.A. all'incontro di avvio (VE-2026-11-17.1 -- VE-2026-11-17.8).
- #rif-doc("Verbale esterno 2026-11-26", "1.0.0") (in attesa di approvazione esterna), con l'allineamento tecnico sui vincoli di SpecCheck e sull'estensione dei casi d'uso (VE-2026-11-26.1 -- VE-2026-11-26.5).
- #rif-doc("Verbale interno 2026-12-01", "1.0.0"), con la formalizzazione del modello dei casi d'uso in italiano con diagrammi Mermaid (VI-2026-12-01.14).

=== Riferimenti informativi
- #rif-web("Capitolato C9: SpecCheck -- Sviluppo di Skills per OpenCode per la verifica della tracciabilità end-to-end da casi d'uso a requisiti e codice sorgente", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf", "2026-11-25").
- #rif-doc("Dichiarazione degli impegni", "2.0.0").
- #rif-doc("Analisi dei Requisiti", "0.1.0"), prima stesura verificata con i casi d'uso, i requisiti e il tracciamento di SpecCheck.
- Diario di bordo 2026-11-30 v1.0.0, con l'avanzamento settimanale al 2026-11-29 e gli obiettivi di chiusura dello sprint 2.
- Standard ISO/IEC 12207:1995: Information Technology -- Software life cycle processes.
- Standard ISO/IEC 9126:2001: Software engineering -- Product quality.

= Analisi e gestione dei rischi

Il gruppo classifica i rischi di progetto in tre categorie per monitorarne la probabilità, l'impatto e le azioni preventive:
- *Rischi tecnologici (RT):* legati a strumenti, integrazioni architetturali e limiti algoritmici;
- *Rischi organizzativi (RO):* legati a pianificazione, comunicazione e stima delle risorse;
- *Rischi personali (RP):* legati a impegni accademici o indisponibilità individuali.

Per ciascun rischio sono indicati probabilità e impatto stimati (Bassa, Media, Alta) insieme alle misure di mitigazione e rilevamento adottate dal gruppo.

#figure(
  table(
    columns: (3.8em, 8.6em, 1fr, auto, auto, 1.15fr),
    table.header([Codice], [Nome], [Descrizione e contesto], [Prob.], [Imp.], [Mitigazione e rilevamento]),
    [RT-01], [Non determinismo dei modelli linguistici], [La componente semantica basata su #g("Large Language Model") (LLM) può produrre risposte variabili sui controlli di conformità.], [Media], [Alta], [Architettura a due livelli con verifiche sintattiche deterministiche e schemi JSON vincolanti; misure di accuratezza su progetto di prova con discrepanze note (VE-2026-11-17.7).],
    [RT-02], [Parsing dei diagrammi e TypeScript], [Complessità nella decodifica di diagrammi testuali o nell'estrazione strutturale da codice TypeScript.], [Media], [Media], [Scelta di Mermaid per i diagrammi dei casi d'uso (issue `#141` conclusa con Norme di Progetto v0.9.0, VI-2026-12-01.14), regole fisse per il testo e prove mirate su TypeScript (VE-2026-11-26.3).],
    [RT-03], [Integrazione OpenCode e OpenSpec], [Evoluzione rapida o modifiche alle interfacce di OpenCode e della CLI di OpenSpec.], [Bassa], [Alta], [Versioni fissate nelle Norme di Progetto (OpenCode 2.3.2, OpenSpec 2.1.1, VE-2026-11-26.4) e isolamento della logica del prodotto dagli adattatori del plugin.],
    [RO-01], [Riallineamento da C8 a C9], [Il cambio di capitolato del 2026-11-13 riduce di circa tre settimane il tempo utile per completare la prima baseline.], [Alta], [Media], [Isolamento a costo zero (0,00\u{a0}€ sul budget C9) delle attività preliminari su C8; incontro di avvio con Zucchetti il 2026-11-17; avvio del #g("Proof of Concept") (PoC) in parallelo all'Analisi dei Requisiti (VE-2026-11-17.8).],
    [RO-02], [Comunicazione asincrona], [Disallineamenti informativi tra i membri durante il lavoro distribuito.], [Bassa], [Media], [Canale Telegram per coordinamento rapido, issue GitHub con assegnatario e scadenza, due riunioni settimanali su Discord e verbalizzazione regolare.],
    [RO-03], [Stima errata del carico], [Sottostima delle ore necessarie per attività nuove con conseguente ritardo sulle milestone.], [Media], [Alta], [Decomposizione in issue con stima esplicita; monitoraggio settimanale in `dati/ore.csv` e controllo EVM di SV e CV a fine sprint.],
    [RP-01], [Sessione esami invernali], [Gli appelli d'esame tra gennaio e febbraio 2027 riducono la disponibilità oraria dei componenti.], [Alta], [Media], [Pianificazione a intensità ridotta (circa 3 ore settimanali a persona) negli sprint 5 -- 7 (2026-12-29 -- 2027-02-08); completamento di Analisi dei Requisiti e PoC entro la candidatura #g("Requirements and Technology Baseline") (RTB).],
    [RP-02], [Indisponibilità individuale], [Imprevisti personali o di salute che impediscono a un componente di completare le issue assegnate.], [Bassa], [Bassa], [Procedura di riassegnazione entro 24 ore nelle Norme di Progetto, rotazione dei ruoli e verifica indipendente su ogni prodotto.],
  ),
  caption: [Riepilogo dei rischi di progetto identificati],
)

= Modello di sviluppo e ciclo di vita

Il progetto adotta un ciclo di vita incrementale articolato in sprint bisettimanali dal martedì al lunedì. Ogni sprint si chiude con il consuntivo orario ed economico, il calcolo delle metriche Earned Value Management (EVM) e la retrospettiva interna.

Il flusso operativo di ogni periodo segue quattro regole:
- *Pianificazione dello sprint:* il Responsabile definisce gli obiettivi, assegna i ruoli secondo la matrice di rotazione e apre le issue su GitHub;
- *Esecuzione e controllo:* i membri operano su branch dedicati. Ogni modifica entra su `main` solo tramite pull request approvata da un verificatore diverso dall'autore;
- *Definition of Ready e #g("Definition of Done"):* un'attività parte con criteri di accettazione chiari e si considera conclusa solo al superamento dei controlli automatici e della verifica indipendente;
- *Chiusura e retrospettiva:* al termine dello sprint il Responsabile consolida le ore in `dati/ore.csv`, confronta Planned Value (PV), Actual Cost (AC) ed Earned Value (EV) e pianifica eventuali correttivi.

= Pianificazione temporale a lungo termine

La pianificazione temporale si articola nelle tre macro-fasi del regolamento didattico, coerenti con `dati/pianificazione.toml`.

== Fase di candidatura (2026-10-12 -- 2026-10-30)
Periodo iniziale di investimento non rendicontato (0 ore a preventivo), dedicato alla costituzione del gruppo, allo studio dei capitolati, agli incontri esplorativi e ai documenti di candidatura consegnati il 2026-10-30.

== Requirements and Technology Baseline (2026-11-03 -- 2027-01-08)
La prima fase a carico del committente copre #ore-rtb ore produttive (sprint 1 -- 5, con contabilizzazione su C9 dal 2026-11-24). L'obiettivo è consolidare l'Analisi dei Requisiti per SpecCheck e dimostrare la fattibilità tecnica delle parti basate su LLM e lettura dei diagrammi tramite il PoC.

Milestone principali:
- *2026-11-03:* Aggiudicazione iniziale del progetto;
- *2026-11-13:* Passaggio al capitolato C9 (SpecCheck) deliberato con verbale VI-2026-11-13;
- *2026-11-17:* Incontro di avvio con Zucchetti S.p.A. (VE-2026-11-17);
- *2026-11-24:* Avvio della contabilizzazione delle ore su C9 in `dati/ore.csv`;
- *2026-12-11:* Candidatura ufficiale alla revisione RTB;
- *2026-12-21:* Valutazione del semaforo da parte del prof. Riccardo Cardin;
- *2027-01-08:* Colloquio formale RTB con il prof. Tullio Vardanega.

== Product Baseline (2027-01-11 -- 2027-03-19)
La seconda macro-fase (#g("Product Baseline"), PB) copre le rimanenti #ore-pb ore del preventivo (sprint 6 -- 10), portando il totale contrattuale a #ore-totali ore. Include la progettazione di dettaglio nella Specifica Tecnica, lo sviluppo e la verifica del #g("Minimum Viable Product") (MVP), la redazione del Manuale Utente e il collaudo finale con Zucchetti S.p.A.

Milestone principali:
- *2027-01-11:* Avvio formale della PB e della Specifica Tecnica;
- *2027-03-03:* Validazione dell'MVP con il proponente Zucchetti S.p.A.;
- *2027-03-08:* Candidatura ufficiale alla revisione PB;
- *2027-03-12:* Valutazione del semaforo PB da parte del prof. Riccardo Cardin;
- *2027-03-19:* Colloquio finale PB con il prof. Tullio Vardanega e fine dei lavori.

== Struttura delle attività (WBS)

Le attività di progetto sono organizzate in sei pacchetti di lavoro nella Work Breakdown Structure (WBS):

#figure(
  table(
    columns: (auto, 1.4fr, 2.8fr),
    table.header([Codice WBS], [Macro-attività], [Descrizione dei pacchetti di lavoro]),
    [WBS 1], [Gestione di progetto], [Coordinamento, pianificazione degli sprint, diari di bordo, controllo economico EVM e gestione dei rischi.],
    [WBS 2], [Analisi dei requisiti], [Redazione dell'Analisi dei Requisiti di SpecCheck con casi d'uso UML (`draw.io`/`.svg`), definizione del formato di ingresso in italiano (Markdown e diagrammi Mermaid), valutazione esplorativa di Use Case Maps e Robustness Diagram (`#158`), raccolta requisiti con i cinque esiti di verifica (`#161`) e tracciamento.],
    [WBS 3], [Progettazione architetturale], [Architettura logica e di integrazione con OpenCode 2.3.2 e OpenSpec 2.1.1, contratti delle interfacce e Specifica Tecnica.],
    [WBS 4], [Sviluppo del software], [Realizzazione del PoC su OpenCode e OpenSpec per la RTB, implementazione dell'analisi su TypeScript e del confronto semantico LLM per l'MVP.],
    [WBS 5], [Verifica e validazione], [Esecuzione dei test di unità, di integrazione, di sistema e di accettazione, prove sul progetto inventato a discrepanze note (VE-2026-11-17.7) e validazione con il proponente.],
    [WBS 6], [Qualità e documentazione], [Aggiornamento delle Norme di Progetto, redazione del Piano di Qualifica, gestione del Glossario e stesura del Manuale Utente.],
  ),
  caption: [Work Breakdown Structure (WBS) di progetto],
)

== Dipendenze e cammino critico

L'analisi delle dipendenze individua la sequenza critica di attività che vincola la data di consegna finale del 2027-03-19:
1. *Studio C9 e avvio con Zucchetti (sprint 2)* $arrow.r$ *Analisi dei Requisiti e PoC (sprint 2 -- 3)*;
2. *Incontro pre-RTB con Zucchetti, candidatura RTB (2026-12-11) e semaforo Cardin (2026-12-21)* $arrow.r$ *Colloquio RTB Vardanega (2027-01-08)*;
3. *Specifica Tecnica e avvio moduli MVP dal 2027-01-18 (sprint 6)* $arrow.r$ *Sviluppo incrementale dell'MVP (sprint 7 -- 8)*;
4. *Suite di test e validazione con Zucchetti (2027-03-03)* $arrow.r$ *Candidatura PB (2027-03-08)*;
5. *Semaforo Cardin PB (2027-03-12)* $arrow.r$ *Colloquio finale PB (2027-03-19)*.

Eventuali ritardi su queste attività richiedono una rapida riallocazione del carico negli sprint successivi per non comprimere le verifiche finali.

= Pianificazione operativa e dettaglio degli sprint

== Sprint 1 (2026-11-03 -- 2026-11-16)

=== Pianificazione iniziale
- *Ruoli (da `dati/ruoli.csv`):* Responsabile: Patrizio Eleuteri; Amministratore: Matteo Bellato; Analisti: Davide Baraldo, Oussama Mahdi; Progettista: Alessandro Paduret; Verificatore: David Sirbu.
- *Attività avviate su C8 (Sonar - Halue S.r.l. SB):* avvio dello studio di fattibilità del capitolato C8, prima bozza dell'Analisi dei Requisiti (attori e macro-casi d'uso), raccolta dei quesiti tecnici per Halue S.r.l. SB e definizione del perimetro preliminare del PoC (come riepilogato in VI-2026-11-13 e nella Dichiarazione degli impegni v2.0.0).

=== Eventi verificatisi e cambio di capitolato
Il 2026-11-13 il committente ha comunicato l'impossibilità di Halue S.r.l. SB di seguire un secondo gruppo sul capitolato C8. Nella riunione dello stesso giorno (verbale VI-2026-11-13), il gruppo ha deliberato il passaggio al capitolato C9 (SpecCheck, Zucchetti S.p.A.) e la rideterminazione del preventivo a #ore-totali ore e #euro(costo-totale).

=== Verifica rispetto ai dati del repository e isolamento delle ore su C8
La verifica su `dati/ore.csv` conferma che il repository contiene *#righe-ore-c8.len() righe* e *0 ore* contabilizzate per il capitolato C8 nel periodo 2026-11-03 -- 2026-11-13, così come 0 ore per la settimana di ripartenza su C9 (2026-11-16 -- 2026-11-23). In base alla decisione VI-2026-11-13.2 e alla Dichiarazione degli impegni v2.0.0, la contabilizzazione su `dati/ore.csv` decorre dal 2026-11-24.

Nel periodo 2026-11-03 -- 2026-11-13 il gruppo ha completato le prime bozze e attività esplorative su C8 (`#120` Analisi dei Requisiti C8, `#121` quesiti per Halue S.r.l. SB, `#122` struttura del Piano di Qualifica, `#123` perimetro preliminare del PoC), senza ancora consuntivare il dettaglio individuale delle ore interne. Tale impegno resta comunque isolato a fondo perduto con impatto *0,00\u{a0}€* sul bilancio di C9.

#figure(
  table(
    columns: (1.5fr, 0.7fr, 1.15fr, 0.8fr, 1.35fr),
    align: (x, y) => if y == 0 { center + horizon } else if x == 1 or x == 3 { right + horizon } else { left + horizon },
    table.header([Ambito di attività], [Ore `ore.csv`], [Ore interne C8], [Costo C9], [Esito contabile]),
    [Attività preliminari C8 (2026-11-03 -- 2026-11-13)], [0 h], [Da quantificare (fuori C9)], [0,00\u{a0}€], [Isolato a fondo perduto (`#120` -- `#123`)],
    [Attività C9 (SpecCheck, fino al 2026-11-16)], [0 h], [0 h], [0,00\u{a0}€], [#ore-totali ore e #euro(costo-totale) intatti],
  ),
  caption: [Rendicontazione dello sprint 1 e separazione delle attività su C8],
)

=== Retrospettiva dello sprint 1
Il cambio di capitolato ha comportato la perdita di circa tre settimane utili, ma il modello documentale e i processi di verifica già predisposti hanno consentito di riorganizzare rapidamente le attività su C9 senza intaccare il budget contrattuale.

== Sprint 2 (2026-11-17 -- 2026-11-30)

=== Pianificazione operativa
Secondo la decisione VI-2026-11-13.2, la settimana 2026-11-17 -- 2026-11-23 è stata dedicata alla ripartenza su C9 (studio del capitolato, incontro di avvio con Zucchetti e aggiornamento normativo) ed è esclusa dal computo di C9. La contabilizzazione in `dati/ore.csv` inizia il 2026-11-24 e copre la seconda settimana dello sprint 2.

- *Ruoli assegnati (da `dati/ruoli.csv`):*
  - Responsabile: Oussama Mahdi (circa il 60% delle ore medie dello sprint);
  - Amministratore: Alessandro Paduret (circa il 60% delle ore medie dello sprint);
  - Analisti: Matteo Bellato, Patrizio Eleuteri;
  - Programmatore: David Sirbu;
  - Verificatore: Davide Baraldo.

=== Obiettivi e stato al 2026-11-30
1. Incontro di avvio con Zucchetti S.p.A. del 2026-11-17 (VE-2026-11-17, approvato con firma il 2026-11-19) e secondo incontro tecnico del 2026-11-26 (VE-2026-11-26, in attesa di approvazione esterna);
2. Approvazione della Dichiarazione degli impegni v2.0.0 a #ore-totali ore e #euro(costo-totale) con consegna al 2027-03-19 (`#132`, chiusa) e riallineamento della pianificazione e del Piano di Progetto (`#131`, in corso al 2026-11-30);
3. Aggiornamento di Norme di Progetto (v0.6.1 al 2026-11-30) e dati del gruppo per C9 (`#145`, PR `#150`, PR `#151`, `#152`, chiuse);
4. Avvio di Analisi dei Requisiti e PoC in parallelo (VE-2026-11-17.8): definizione del formato diagrammi tra Mermaid e PlantUML alla issue `#141` (confermata l'assenza di preferenze aziendali in VE-2026-11-26, tracciata come aperta al 2026-11-29 nel Diario di bordo 2026-11-30 e chiusa la sera del 2026-11-30 a favore di Mermaid, poi formalizzata nelle Norme di Progetto v0.9.0 il 2026-12-03), recepimento dei cinque esiti (`#161`), valutazione esplorativa di Use Case Maps e Robustness Diagram (`#158`), ambiente PoC (`#140`), progetto di prova (`#144`) e prototipo su TypeScript (`#142`, `#157`).

#figure(
  table(
    columns: (auto, 1.2fr, 2.5fr, auto, auto),
    table.header([Issue], [Attività], [Descrizione operativa], [Ruolo], [Stato al 2026-11-30]),
    [\#131], [Pianificazione C9 e PdP], [Riallineare `dati/pianificazione.toml` e redigere la bozza del Piano di Progetto con ore C8 a parte], [RE], [In corso],
    [\#132], [Dichiarazione impegni v2.0.0], [Aggiornare e approvare gli impegni su C9 a #ore-totali ore e #euro(costo-totale)], [RE], [Chiusa],
    [\#138], [Ruoli sprint 2], [Registrare in `dati/ruoli.csv` i ruoli assegnati per lo sprint 2], [AM], [Chiusa],
    [\#139], [Invio verbale VE-2026-11-17], [Inviare il verbale di avvio a Zucchetti chiedendo conferma su `proposal.md` e `design.md`], [RE], [Chiusa],
    [\#140], [Ambiente sviluppo PoC], [Allestire OpenCode 2.3.2 e CLI di OpenSpec 2.1.1 secondo le Norme di Progetto], [AM], [In corso],
    [\#141], [Modello casi d'uso], [Definire il modello Markdown e concludere la scelta tra Mermaid e PlantUML (aperta al 2026-11-29)], [AN], [Chiusa (2026-11-30 sera)],
    [\#142], [Prototipo skill PoC], [Sviluppare il prototipo di confronto tra casi d'uso, `proposal.md` e `design.md`], [PO], [In corso],
    [\#143], [Secondo incontro Zucchetti], [Concordare le date per il secondo allineamento tecnico con Zucchetti], [RE], [Chiusa],
    [\#144], [Progetto di prova], [Preparare il progetto inventato con discrepanze note per misurare SpecCheck], [AN], [In corso],
    [\#145], [Norme strumenti PoC], [Normare strumenti PoC, repository `speccheck` e regole di codifica (PR `#150`, PR `#151`)], [AM], [Chiusa],
    [\#146], [Verbale esterno 2026-11-17], [Redigere e verificare il verbale dell'incontro di avvio con Zucchetti], [AN], [Chiusa],
    [\#152], [Dati gruppo C9], [Aggiornare `dati/gruppo.toml` per capitolato C9 e costo aggiudicato], [VE], [Chiusa],
    [\#154], [Copertine documenti], [Aggiornare le copertine dei documenti al nuovo capitolato], [AM], [In corso],
    [\#157], [Prove PoC su TypeScript], [Impostare le prove del PoC sul codice target TypeScript (VE-2026-11-26.3)], [PO], [In corso],
    [\#158], [Formalismi esplorativi], [Valutare Use Case Maps e Robustness Diagram per flussi multi-attore (VE-2026-11-26.5)], [AN], [In corso],
    [\#159], [Verbale esterno 2026-11-26], [Redigere e pubblicare il verbale del secondo incontro con Zucchetti], [RE], [Chiusa],
    [\#161], [Raccordo bozza AdR], [Recepire lingua italiana, struttura autonoma e cinque esiti nell'AdR (VE-2026-11-26.2)], [AN], [In corso],
  ),
  caption: [Attività e issue operative dello sprint 2 al 2026-11-30],
)

=== Preventivo e consuntivo parziale dello sprint 2
Per la sola settimana contabilizzata dello sprint 2 (dal 2026-11-24) il preventivo prevede 42 ore per 870,00\u{a0}€ (con Responsabile e Amministratore a circa il 60% delle ore medie dello sprint e nessun Progettista previsto). All'istantanea parziale del 2026-11-29 riportata nel Diario di bordo 2026-11-30, `dati/ore.csv` registra *#fmt-ore(ore-consuntive-s2) ore* per un costo effettivo di *#euro(costo-consuntivo-s2)*, in attesa della registrazione delle ore di chiusura del 2026-11-30 in `dati/ore.csv`.

#block(breakable: false, figure(
  table(
    columns: (1.35fr, 1.05fr, 0.72fr, 0.85fr, 0.85fr, 0.88fr),
    align: (x, y) => if y == 0 { center + horizon } else if x <= 1 { left + horizon } else { right + horizon },
    table.header([Componente], [Ruolo], [Ore prev.], [Costo prev.], [Ore reg.], [Costo reg.]),
    [Davide Baraldo], [Verificatore], [9 ore], [135,00\u{a0}€], [#fmt-ore(ore-membro-s2("Davide Baraldo"))\u{a0}ore], [#euro(costo-membro-s2("Davide Baraldo"))],
    [Matteo Bellato], [Analista], [8 ore], [200,00\u{a0}€], [#fmt-ore(ore-membro-s2("Matteo Bellato"))\u{a0}ore], [#euro(costo-membro-s2("Matteo Bellato"))],
    [Patrizio Eleuteri], [Analista], [8 ore], [200,00\u{a0}€], [#fmt-ore(ore-membro-s2("Patrizio Eleuteri"))\u{a0}ore], [#euro(costo-membro-s2("Patrizio Eleuteri"))],
    [Oussama Mahdi], [Responsabile], [4 ore], [120,00\u{a0}€], [#fmt-ore(ore-membro-s2("Oussama Mahdi"))\u{a0}ore], [#euro(costo-membro-s2("Oussama Mahdi"))],
    [Alessandro Paduret], [Amministratore], [4 ore], [80,00\u{a0}€], [#fmt-ore(ore-membro-s2("Alessandro Paduret"))\u{a0}ore], [#euro(costo-membro-s2("Alessandro Paduret"))],
    [David Sirbu], [Programmatore], [9 ore], [135,00\u{a0}€], [#fmt-ore(ore-membro-s2("David Sirbu"))\u{a0}ore], [#euro(costo-membro-s2("David Sirbu"))],
    [*Totale sprint 2*], [*5 ruoli attivi*], [*42\u{a0}ore*], [*870,00\u{a0}€*], [*#fmt-ore(ore-consuntive-s2)\u{a0}ore*], [*#euro(costo-consuntivo-s2)*],
  ),
  caption: [Preventivo e ore registrate dello sprint 2 (al 2026-11-29)],
))

#let delta-ore-s2 = ore-consuntive-s2 - 42.0
#let delta-costo-s2 = costo-consuntivo-s2 - 870.0
#let segno-ore-s2 = if delta-ore-s2 < 0 { "-" + fmt-ore(-delta-ore-s2) } else { "+" + fmt-ore(delta-ore-s2) }
#let segno-costo-s2 = if delta-costo-s2 < 0 { "-" + euro(-delta-costo-s2) } else { "+" + euro(delta-costo-s2) }

Lo scostamento temporaneo (#segno-ore-s2 ore e #segno-costo-s2 rispetto alle 42 ore previste) riflette le ore di verifica e chiusura del 2026-11-30 non ancora inserite in `dati/ore.csv`, che confluiranno nel consuntivo definitivo dello sprint 2. Lo sprint 3 è stato avviato il 2026-12-01 (84 ore preventivate, Responsabile Alessandro Paduret) e si concentra sul prototipo PoC (`#142`, `#157`) e sull'Analisi dei Requisiti (`#161`) dopo la chiusura della issue `#141`, in vista della candidatura RTB del 2026-12-11.

== Prospetto temporale degli sprint

La pianificazione dal 2026-11-03 alla consegna finale del 2027-03-19 si articola in dieci sprint bisettimanali (S1--S10):

#figure(
  table(
    columns: (auto, 1.3fr, 2.8fr, auto),
    table.header([Sprint], [Periodo], [Obiettivi principali e deliverable attesi], [Ore prev.]),
    [Sprint 1], [2026-11-03 -- 2026-11-16], [Attività preliminari su C8 (0 ore in `dati/ore.csv`, isolate a costo zero) e passaggio a C9], [0 ore],
    [Sprint 2], [2026-11-17 -- 2026-11-30], [Ripartenza su C9 (settimana al 2026-11-23 esclusa), incontri Zucchetti, Dichiarazione impegni v2.0.0 e avvio PoC (#fmt-ore(ore-consuntive-s2) ore al 2026-11-29)], [42 ore],
    [Sprint 3], [2026-12-01 -- 2026-12-14], [Formalizzazione modello Mermaid in Norme v0.9.0 (2026-12-03), completamento Analisi dei Requisiti e PoC, incontro pre-RTB e candidatura RTB (2026-12-11)], [84 ore],
    [Sprint 4], [2026-12-15 -- 2026-12-28], [Semaforo Cardin RTB (2026-12-21), correzioni documentali e attività autonome], [72 ore],
    [Sprint 5], [2026-12-29 -- 2027-01-11], [Sessione d'esami (circa 3 ore settimanali a persona); colloquio RTB con Vardanega (2027-01-08) e avvio PB (2027-01-11)], [36 ore],
    [Sprint 6], [2027-01-12 -- 2027-01-25], [Sessione d'esami (circa 3 ore settimanali a persona); progettazione architetturale di dettaglio, Specifica Tecnica e avvio sviluppo MVP dal 2027-01-18], [36 ore],
    [Sprint 7], [2027-01-26 -- 2027-02-08], [Sessione d'esami (circa 3 ore settimanali a persona); consolidamento Specifica Tecnica e proseguimento sviluppo moduli MVP], [36 ore],
    [Sprint 8], [2027-02-09 -- 2027-02-22], [Sviluppo intensivo dell'MVP: analisi sintattica, integrazione OpenCode/OpenSpec, modulo semantico LLM e suite di test], [78 ore],
    [Sprint 9], [2027-02-23 -- 2027-03-08], [Validazione MVP con Zucchetti (2027-03-03), Manuale Utente, test di sistema e candidatura PB (2027-03-08)], [79 ore],
    [Sprint 10], [2027-03-09 -- 2027-03-22], [Semaforo Cardin PB (2027-03-12), correzioni finali e colloquio conclusivo PB con Vardanega (2027-03-19)], [60 ore],
    [*Totale*], [*2026-11-03 -- 2027-03-19*], [*Monte ore complessivo contrattuale su capitolato C9 (attività su C8 escluse a costo zero)*], [*#ore-totali ore*],
  ),
  caption: [Prospetto temporale e programmatico degli sprint S1--S10],
)

= Pianificazione economica e preventivo complessivo

Il costo complessivo dell'appalto è preventivato in #euro(costo-totale) per un monte ore produttivo di #ore-totali ore. Il preventivo si ottiene moltiplicando le ore di ciascun ruolo per le tariffe orarie stabilite dal regolamento PD1:

#block(breakable: false, tabella-costi())

La distribuzione individuale assegna tra 87 e 88 ore produttive per ciascuno dei sei componenti, coprendo tutti i ruoli previsti:

#block(breakable: false, tabella-ore())

Come recepito dal verbale interno 2026-11-03 (VI-2026-11-03.2) a valle dei rilievi di candidatura, la ripartizione oraria individuale per ruolo rappresenta una stima e un obiettivo programmatico verso cui tendere nella gestione settimanale, non un vincolo contrattuale rigido. Eventuali scostamenti operativi vengono compensati nei periodi successivi tramite la ripianificazione di fine sprint, fermi restando il tetto economico di #euro(costo-totale) e l'intervallo di 80--95 ore per persona.

La rotazione dei ruoli garantisce che ciascun componente ricopra tutti e sei i ruoli con ore contabilizzate su C9 (dallo sprint 2 in avanti). Poiché lo sprint 1 non ha ore su C9, nello sprint 7 Alessandro Paduret ricopre il ruolo di Progettista (PR) anziché Programmatore (PO), come stabilito nella Dichiarazione degli impegni v2.0.0:

#figure(
  table(
    columns: (1.5fr, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    table.header([Componente], [S1], [S2], [S3], [S4], [S5], [S6], [S7], [S8], [S9], [S10]),
    [Davide Baraldo], [AN], [VE], [PO], [RE], [AN], [AM], [PR], [VE], [PO], [AM],
    [Matteo Bellato], [AM], [AN], [PR], [VE], [PO], [VE], [AN], [PO], [AM], [RE],
    [Patrizio Eleuteri], [RE], [AN], [VE], [PO], [PR], [RE], [PO], [AM], [VE], [PO],
    [Oussama Mahdi], [AN], [RE], [AN], [VE], [AM], [PR], [RE], [PO], [VE], [PR],
    [Alessandro Paduret], [PR], [AM], [RE], [AN], [VE], [PO], [PR], [RE], [PO], [VE],
    [David Sirbu], [VE], [PO], [AM], [PR], [RE], [AN], [VE], [PR], [RE], [VE],
  ),
  caption: [Matrice di rotazione e copertura dei ruoli negli sprint di progetto],
)

= Controllo economico e temporale

Al termine di ogni sprint il Responsabile calcola gli indicatori standard del metodo Earned Value Management (EVM) sui dati reali di `dati/ore.csv` (il cui costo cumulato attuale ammonta a #euro(costo-consuntivo())):
- *Planned Value (PV):* valore economico pianificato a preventivo fino alla data di controllo:
  $ P V = sum ("ore pianificate" times "tariffa oraria") $
- *Actual Cost (AC):* costo sostenuto in base alle ore consuntivate in `dati/ore.csv`:
  $ A C = sum ("ore consuntivate" times "tariffa oraria") $
- *Earned Value (EV):* valore economico prodotto rispetto all'avanzamento completato (dove $B A C = #euro(costo-totale)$ è il Budget at Completion, ovvero in modo equivalente la somma dei valori pianificati dei pacchetti di lavoro effettivamente completati):
  $ E V = "percentuale di avanzamento reale" times B A C $
- *Cost Variance (CV):* scostamento economico $C V = E V - A C$. Valori negativi segnalano spese superiori al previsto;
- *Schedule Variance (SV):* scostamento temporale $S V = E V - P V$. Valori negativi segnalano ritardo rispetto al piano;
- *Indici di efficienza (CPI e SPI):*
  $ C P I = (E V) / (A C), quad S P I = (E V) / (P V) $
  Un CPI inferiore a #soglia("cpi") o un SPI inferiore a #soglia("spi") attiva misure correttive sullo sprint successivo.

Gli indicatori completi dello sprint 2 (`PV`, `EV`, `CV`, `SV`, `CPI`, `SPI`) saranno calcolati a chiusura dello sprint una volta registrate le ore del 2026-11-30 in `dati/ore.csv` (attualmente `AC` = #euro(costo-consuntivo())).

= Rendicontazione trasparente delle attività pregresse su C8

Come deliberato nel verbale interno 2026-11-13 (VI-2026-11-13.2) e confermato nella Dichiarazione degli impegni v2.0.0, le attività svolte sul capitolato C8 tra il 2026-11-03 e il 2026-11-13 sono riportate separatamente:
- prima bozza dell'Analisi dei Requisiti per il capitolato C8 (identificazione di attori e macro-casi d'uso);
- raccolta dei quesiti tecnici e di dominio per l'incontro con Halue S.r.l. SB;
- definizione del perimetro preliminare del Proof of Concept.

Sul repository della documentazione `dati/ore.csv` registra *#righe-ore-c8.len() righe* per C8 e parte dal 2026-11-24. Le attività svolte su C8 nello sprint 1 (`#120` -- `#123`) e la settimana di ripartenza su C9 (2026-11-16 -- 2026-11-23) restano fuori dal computo economico di SpecCheck, senza alcun addebito al committente per il periodo precedente al 2026-11-24. Il budget contrattuale per C9 resta quindi fermo a #ore-totali ore e #euro(costo-totale).
