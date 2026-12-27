#import "/modello/documento.typ": documento
#import "/modello/comuni.typ": euro, g, gruppo, rif-doc, rif-web, ripartizione

#show: documento.with(
  titolo: "Piano di Qualifica",
  sottotitolo: "Obiettivi di qualità, strategia di verifica, misure e miglioramento",
  uso: "esterno",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro: csv("piano-di-qualifica.registro.csv"),
)

#set table.cell(breakable: false)

#let misure = toml("piano-di-qualifica/misure.toml")
#let requisiti = toml("/documenti/esterni/tecnici/analisi-requisiti/requisiti.toml").req
#let os-change = toml("/documenti/esterni/tecnici/analisi-requisiti/openspec.toml").change

// numeri con la virgola decimale; gli importi passano da euro()
#let num(x) = str(x).replace(".", ",")
#let quantita(x, unita) = if unita == "€" { euro(x) } else { num(x) + unita }

// Metriche di processo. "soglia" è una chiave di dati/gruppo.toml; "limite" è un vincolo fisso.
// verso: max = non superare, min = non scendere sotto, scarto = valore assoluto, none = senza soglia
// da-definire: la metrica avrà una soglia, ma dati/gruppo.toml non la riporta ancora
#let metrica(codice, nome, obiettivo, soglia: none, limite: none, verso: none, unita: "", da-definire: false) = (
  codice: codice,
  nome: nome,
  obiettivo: obiettivo,
  verso: verso,
  unita: unita,
  da-definire: da-definire,
  limite: if soglia != none { gruppo.soglie.at(soglia) } else { limite },
)
#let ore = "\u{a0}h"
#let metriche = (
  metrica(
    "MPC-01",
    [Puntualità dei verbali],
    [Ogni verbale va in verifica subito dopo la riunione],
    soglia: "verbali_ore",
    verso: "max",
    unita: ore,
  ),
  metrica(
    "MPC-02",
    [Tempo di ciclo delle pull request],
    [Nessuna pull request resta ferma],
    soglia: "pull_request_ore",
    verso: "max",
    unita: ore,
  ),
  metrica("MPC-03", [Indice di leggibilità], [Ogni documento si legge senza fatica], soglia: "gulpease", verso: "min"),
  metrica(
    "MPC-04",
    [Azioni tracciate],
    [Ogni azione dei verbali ha una issue],
    soglia: "azioni_tracciate",
    verso: "min",
    unita: "%",
  ),
  metrica(
    "MPC-05",
    [Errori dei controlli automatici],
    [Il ramo `main` rispetta sempre i controlli],
    soglia: "errori_main",
    verso: "max",
  ),
  metrica(
    "MPC-06",
    [Issue riaperte],
    [Il lavoro dichiarato concluso lo è davvero],
    soglia: "issue_riaperte",
    verso: "max",
    unita: "%",
  ),
  metrica(
    "MPC-07",
    [Cicli di miglioramento verificati],
    [Di ogni modifica ai processi si misura l'effetto in tempo],
    soglia: "cicli_verificati",
    verso: "min",
    unita: "%",
  ),
  metrica(
    "MPC-08",
    [Cicli di miglioramento efficaci],
    [Le modifiche ai processi raggiungono l'obiettivo],
    soglia: "cicli_efficaci",
    verso: "min",
    unita: "%",
  ),
  metrica(
    "MPC-09",
    [Copertura della baseline tecnologica],
    [Ogni tecnologia del prototipo ha una decisione accettata],
    soglia: "baseline_tecnologica",
    verso: "min",
    unita: "%",
  ),
  metrica("MPC-10", [Valore conseguito], [Conoscere il valore del lavoro concluso nello sprint], unita: "€"),
  metrica("MPC-11", [Giorni usati e previsti], [Conoscere il tempo usato della fase in corso]),
  metrica("MPC-12", [Ore consumate], [Conoscere il lavoro speso dall'avvio], unita: ore),
  metrica("MPC-13", [Ore previste a oggi], [Conoscere il lavoro atteso dal piano], unita: ore),
  metrica(
    "MPC-14",
    [Scostamento delle ore],
    [Il ritmo di lavoro resta vicino al piano],
    soglia: "scostamento_ore",
    verso: "scarto",
    unita: "%",
  ),
  metrica(
    "MPC-15",
    [Costo consuntivo],
    [La spesa resta entro il costo aggiudicato],
    limite: gruppo.progetto.costo_aggiudicato,
    verso: "max",
    unita: "€",
  ),
  metrica(
    "MPC-16",
    [Voci in ritardo],
    [Nessuna attività o milestone oltre la data prevista],
    soglia: "voci_in_ritardo",
    verso: "max",
  ),
  metrica(
    "MPC-17",
    [Ore per membro],
    [Nessuno supera la propria ripartizione, né 95 ore],
    limite: 100,
    verso: "max",
    unita: "%",
  ),
  metrica("MPC-18", [Avanzamento], [Conoscere attività concluse e milestone raggiunte della fase in corso]),
  metrica(
    "MPC-19",
    [Uso dell'IA dichiarato],
    [Ogni pull request dichiara se e come è stata usata l'intelligenza artificiale (IA)],
    unita: "%",
    da-definire: true,
  ),
)

// Obiettivi sui test, non ancora definiti come metriche nelle Norme di Progetto. I valori stanno in
// [sprint.test] di misure.toml: [ottenuti, totale], una percentuale oppure un testo se manca la misura.
#let misura-test(codice, nome, obiettivo, limite: none) = (
  metrica(codice, nome, obiettivo, limite: limite, verso: if limite != none { "min" }, unita: "%")
)
#let obiettivi-test = (
  misura-test("specificati", [Test di sistema specificati], [Uno per ogni requisito con metodo T], limite: 100),
  misura-test("poc", [Requisiti obbligatori del PoC coperti], [Tutti alla RTB], limite: 100),
  misura-test("obbligatori", [Requisiti obbligatori coperti], [Tutti alla PB]),
  misura-test("eseguiti", [Test automatici eseguiti], [Tutti, salvo quelli di altri sistemi operativi]),
  misura-test("superati", [Test automatici superati], [Tutti quelli eseguiti], limite: 100),
  misura-test("righe", [Copertura delle righe], [≥ 90% (CI); RV-19 chiede l'80%], limite: 90),
  misura-test("funzioni", [Copertura delle funzioni], [≥ 90% (CI)], limite: 90),
  misura-test("rami", [Copertura dei rami], [≥ 80% (CI)], limite: 80),
)

#let testo-soglia(m) = {
  if m.da-definire { [da definire] } else if m.verso == none { [senza soglia] } else if m.verso == "scarto" { [±#quantita(m.limite, m.unita)] } else if (
    m.limite == 0
  ) { [0] } else if m.verso == "max" { [≤ #quantita(m.limite, m.unita)] } else { [≥ #quantita(m.limite, m.unita)] }
}

#let sprint(numero) = misure.sprint.find(s => s.numero == numero)
// misura di uno sprint per una metrica di processo o per un obiettivo sui test
#let leggi(s, m) = {
  if m.codice in s.mpc { return s.mpc.at(m.codice) }
  let v = s.test.at(m.codice)
  if type(v) == array { (valore: v.first() / v.last() * 100, testo: [#v.first() su #v.last()]) } else if (
    type(v) == str
  ) { (testo: v) } else { (valore: v) }
}
#let fuori-soglia(m, misura) = {
  let v = misura.at("valore", default: none)
  if v == none or m.verso == none { false } else if m.verso == "max" { v > m.limite } else if m.verso == "min" {
    v < m.limite
  } else { calc.abs(v) > m.limite }
}
#let cella-misura(m, misura) = {
  let valore = if "testo" in misura { misura.testo } else { quantita(misura.valore, m.unita) }
  let nota = if "nota" in misura { [ \ #text(size: 0.85em, misura.nota)] }
  if fuori-soglia(m, misura) { table.cell(fill: rgb("#FBE3E4"))[*#valore* #sym.triangle.filled.small.t#nota] } else {
    [#valore#nota]
  }
}

// Risposte alle misure fuori soglia di uno sprint: la compilazione si ferma se una manca o è di troppo.
#let risposte(numero, ..righe) = {
  let attese = (metriche + obiettivi-test).filter(m => fuori-soglia(m, leggi(sprint(numero), m)))
  assert.eq(
    attese.map(m => m.codice),
    righe.named().keys(),
    message: "Sprint " + str(numero) + ": le risposte non coincidono con le misure fuori soglia",
  )
  figure(
    table(
      columns: (auto, 1fr, 1.25fr),
      table.header([Misura], [Causa], [Correzione o decisione]),
      ..attese
        .map(m => {
          let misura = leggi(sprint(numero), m)
          let (causa, risposta) = righe.named().at(m.codice)
          ([#m.codice \ *#quantita(misura.valore, m.unita)*], causa, risposta)
        })
        .flatten(),
    ),
    caption: [Misure fuori soglia dello sprint #numero],
  )
}
#let da-decidere = [*Da decidere in retrospettiva:*]

// Requisiti e test
#let metodo(r) = r.at("verifica", default: if r.id.starts-with("RV") { "I" } else { "T" })
#let del-poc(r) = r.at("change", default: "").starts-with("poc-")
#let test-s3 = sprint(3).test
#let n-test(r) = test-s3.requisiti.at(r.id, default: 0)
#let obbligatori = requisiti.filter(r => r.priorita == "O")
#let del-tipo(tipo) = requisiti.filter(r => r.id.starts-with(tipo + "-"))
// consegna che realizza il requisito, come nell'Analisi dei Requisiti
#let consegna(r) = if "change" in r { os-change.find(c => c.id == r.change).consegna } else { "successive" }
// stato di un obiettivo di prodotto: i test già scritti oppure la prova che manca, secondo il metodo
#let stato(r) = if n-test(r) > 0 { [#n-test(r) test] } else {
  (T: [da provare], D: [da dimostrare], I: [da ispezionare], A: [da misurare]).at(metodo(r))
}
// riga finale di una tabella, larga quanto la tabella
#let nota-tabella(colonne, corpo) = table.cell(colspan: colonne, align: left, text(size: 0.85em, corpo))
// i testi dei requisiti contengono markup e prendono l'apostrofo tipografico
#let testo(x) = eval(x.replace("'", "’"), mode: "markup")

= Introduzione

== Scopo del documento
Questo documento fissa gli obiettivi di qualità di SpecCheck e del modo di lavorare del gruppo SW2 Corporation. Dice come il gruppo li verifica, riporta le misure di ogni sprint e le decisioni che ne sono seguite. Le definizioni e le formule delle metriche sono nelle Norme di Progetto.

Il documento cresce a ogni sprint: si aggiungono le misure del periodo, prima della retrospettiva, e poi le decisioni prese. I numeri di issue e pull request senza prefisso sono del repository `docs`.

== Scopo del prodotto
SpecCheck è un'estensione di #g("OpenCode"). Controlla che i #g("casi d'uso"), le specifiche scritte con #g("OpenSpec") e il codice sorgente dicano la stessa cosa, e segnala ogni #g("discrepanza"). Una parte del controllo è affidata al codice e dà sempre lo stesso risultato. L'altra è affidata a un #g("Large Language Model") (LLM), le cui risposte possono cambiare da una volta all'altra: per questo si misura in modo diverso.

== Glossario
I termini con un significato specifico portano il pedice G alla prima occorrenza e rimandano al glossario del gruppo.

== Riferimenti

=== Riferimenti normativi
- #rif-web("Regolamento del progetto didattico di Ingegneria del Software 2026/27 (PD1)", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf", "2026-10-29").
- #rif-doc("Norme di Progetto", "0.21.0"), sezioni Accertamento della qualità, Miglioramento e Metriche.
- #rif-doc("Dichiarazione degli impegni", "2.0.0"), con il costo aggiudicato e la ripartizione delle ore per membro e ruolo.
- #rif-doc("Verbale interno 2026-11-13", "1.0.0"), con la data da cui si contano le ore su C9 (VI-2026-11-13.2).
- #rif-doc("Verbale esterno 2026-11-17", "1.0.1"), con la scelta di provare SpecCheck su un progetto inventato, con discrepanze note (VE-2026-11-17.7).
- #rif-doc("Verbale interno 2026-12-01", "1.0.0"), con la retrospettiva dello sprint 2 e i primi cicli di miglioramento.
- #rif-doc("Verbale interno 2026-12-11", "1.0.0"), con le decisioni sull'uso dell'intelligenza artificiale, sullo stato delle decisioni di progettazione, su questo documento e sulla durata dello sprint 3 (VI-2026-12-11.1, VI-2026-12-11.3, VI-2026-12-11.4, VI-2026-12-11.5).

=== Riferimenti informativi
- ISO/IEC 12207:1995, Information technology, Software life cycle processes: la tassonomia dei processi seguita dalle Norme di Progetto.
- ISO/IEC 25010:2023, Systems and software engineering, Systems and software Quality Requirements and Evaluation (SQuaRE), Product quality model: le caratteristiche con cui l'Analisi dei Requisiti classifica i requisiti di qualità.
- #rif-web("Capitolato C9: SpecCheck", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf", "2026-11-25").
- #rif-doc("Analisi dei Requisiti", "0.3.0"), con i requisiti, i criteri di verifica e le assunzioni citate.
- #rif-doc("Piano di Progetto", "0.1.1"), con preventivo, rischi e indici di costo e di avanzamento.
- #rif-web("GitHub-hosted runners reference", "https://docs.github.com/en/actions/reference/runners/github-hosted-runners", "2026-12-23"), con le caratteristiche della macchina di riferimento.

== Stato della stesura
Il documento copre gli sprint 2 e 3. Lo sprint 1 non ha misure, perché si è svolto quasi tutto sul capitolato precedente. Restano aperti questi punti:
- gli esiti dei cicli di miglioramento e le risposte segnate "da decidere in retrospettiva", attesi dalla retrospettiva del 2026-12-29;
- le metriche di prodotto (MPD) sull'accuratezza dei giudizi, non ancora definite nelle Norme di Progetto (`#188`);
- le soglie dei requisiti di qualità e prestazionali, proposte dal gruppo e da confermare con Zucchetti (assunzioni A18, A25 e A29);
- livelli, codici e obiettivi dei test, che restano una proposta fino alle norme su test e validazione, previste entro il 2027-01-22 (VI-2026-12-01.19);
- la soglia di MPC-19, che manca in `dati/gruppo.toml` (`#497`);
- gli indici di costo e di avanzamento (CPI e SPI), non calcolati finché il valore conseguito non è affidabile (`#497`).

Lo sprint 4 si chiude il 2026-12-28 e le sue misure entrano con il prossimo aggiornamento.

= Obiettivi di qualità

== Qualità di processo
La #ref(<tab-processo>, supplement: [tabella]) riporta un obiettivo per ogni metrica. Le soglie sono lette da `dati/gruppo.toml`, la stessa fonte del cruscotto. MPC-15 e MPC-17 hanno un limite fisso: il costo aggiudicato e la ripartizione personale delle ore, che non supera mai le 95 ore. Le metriche da MPC-10 a MPC-13 e MPC-18 non hanno soglia: servono a leggere le altre. MPC-19 è in vigore dal 2026-12-16 e la sua soglia è da definire: VI-2026-12-11.1 fissa già l'obiettivo, cioè tutte le pull request, ma il valore non è ancora in `dati/gruppo.toml`.

Gli indici di costo e di avanzamento (CPI e SPI) sono definiti nel Piano di Progetto, con una soglia minima di #num(gruppo.soglie.cpi) per il CPI e di #num(gruppo.soglie.spi) per l'SPI. Qui non sono calcolati, perché dipendono entrambi dal valore conseguito. MPC-10 non è affidabile finché le stime non sono riviste (@sez-sprint-3). Inoltre il Piano di Progetto ricava il valore conseguito dalla percentuale di avanzamento, MPC-10 dalle stime delle issue: i due calcoli vanno prima allineati.

#figure(
  table(
    columns: (auto, 1fr, 1.5fr, auto),
    table.header([Codice], [Metrica], [Obiettivo], [Soglia]),
    ..metriche.map(m => (m.codice, m.nome, m.obiettivo, testo-soglia(m))).flatten(),
  ),
  caption: [Obiettivi di qualità di processo],
) <tab-processo>

== Qualità di prodotto
Gli obiettivi di prodotto sono i requisiti di qualità (RQ) e prestazionali (RP) dell'Analisi dei Requisiti, da cui la #ref(<tab-prodotto>, supplement: [tabella]) li legge. I requisiti obbligatori valgono per il #g("Minimum Viable Product") (MVP). Quelli desiderabili diventano vincolanti se Zucchetti ne conferma le soglie. La consegna è il #g("Proof of Concept") (PoC), l'MVP o una consegna successiva. Le condizioni di ogni prova sono nell'Analisi dei Requisiti. L'ultima colonna conta i test già scritti alla fine dello sprint 3 o dice, secondo il metodo di verifica, che cosa manca. Le metriche MPD si aggiungeranno quando saranno definite. Gli obiettivi sui test sono nella @tab-cruscotto-test.

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    inset: (x: 6pt, y: 5pt),
    table.header([Codice], [Requisito], [Priorità, metodo \ e consegna], [Stato]),
    ..requisiti
      .filter(r => r.id.starts-with("RQ") or r.id.starts-with("RP"))
      .map(r => (
        r.id,
        [*#testo(r.nome)* \ #testo(r.testo)],
        [#(O: "obbl.", D: "desid.", Z: "opz.").at(r.priorita), #metodo(r), #consegna(r)],
        stato(r),
      ))
      .flatten(),
  ),
  caption: [Obiettivi di qualità di prodotto (T: test, D: dimostrazione, I: ispezione, A: analisi)],
) <tab-prodotto>

= Strategia di verifica

== Principi
- Ogni modifica passa da una pull request, controllata dagli strumenti e da un membro diverso dall'autore: un Verificatore per documenti, codice e decisioni di progettazione, un Verificatore o l'Amministratore per il sito e gli strumenti.
- Ogni requisito ha un metodo di verifica, scelto nell'Analisi dei Requisiti: test (T), dimostrazione (D), ispezione (I) o analisi (A).
- Ciò che fa il codice si prova con test automatici. Quelli scritti finora non chiamano un modello LLM. Un modello serve invece per i tempi di RP-3 e, in parte, di RP-4 (@sez-macchina). Per i casi d'uso che RV-18 chiede di ripetere a ogni modifica del codice, le norme sui test diranno come ottenere le risposte del modello.
- Ciò che giudica un modello si misura con prove ripetute su un progetto dalle discrepanze note.

== Livelli di test
La #ref(<tab-livelli>, supplement: [tabella]) propone cinque livelli. I test di unità e di integrazione si specificano dopo la progettazione di dettaglio, quindi nella #g("Product Baseline") (PB). I test scritti finora citano nel titolo il requisito che provano e non sono ancora divisi per livello.

#block(breakable: false)[#figure(
  table(
    columns: (auto, 1.2fr, 1.3fr, 1.3fr, 1fr),
    table.header([Livello], [Che cosa prova], [Codice], [Da dove viene la specifica], [Quando]),
    [Unità], [Un modulo da solo], [TU-n], [Specifica Tecnica], [PB],
    [Integrazione], [Più moduli insieme, con OpenCode e OpenSpec], [TI-n], [Specifica Tecnica], [PB],
    [Sistema],
    [Un requisito],
    [TS- seguito dal codice del requisito, per esempio TS-RF-1],
    [Criterio "quando, allora" dell'Analisi dei Requisiti],
    [Dal prototipo in poi],

    [Accettazione],
    [Un compito del capitolato],
    [TA-n],
    [#ref(<tab-accettazione>, supplement: [Tabella])],
    [Validazione dell'MVP],

    [Regressione],
    [Che le modifiche non introducano regressioni],
    [nessuno],
    [Tutti i test automatici già scritti],
    [A ogni pull request e integrazione],
  ),
  caption: [Livelli di test proposti],
) <tab-livelli>]

== Controlli automatici
Il workflow `Verifica` parte a ogni pull request e a ogni integrazione su `main`. Le Norme di Progetto ammettono l'integrazione solo con il controllo verde.

#block(breakable: false)[#figure(
  table(
    columns: (auto, 1fr),
    table.header([Repository], [Controlli]),
    [`docs`],
    [Norme sui documenti e sui dati, indice di leggibilità, test degli strumenti, compilazione di tutti i documenti, generazione del sito],

    [`speccheck`],
    [Struttura del repository e dei commit, controllo dei tipi, test con copertura minima (righe e funzioni 90%, rami 80%), validazione dei progetti di prova con OpenSpec. I test si ripetono su Linux, Windows e macOS; solo l'esito su Linux blocca l'integrazione],
  ),
  caption: [Controlli automatici per repository],
)]

Le soglie di copertura del workflow (CI) sono quelle usate nella @tab-cruscotto-test. Per le righe il gruppo si è dato un limite più severo di RV-19, che chiede l'80%. Per funzioni e rami l'Analisi dei Requisiti non fissa una soglia.

== Test di sistema
Ogni requisito dell'Analisi dei Requisiti ha un #g("criterio di verifica"): "quando" descrive la situazione da provare, "allora" il risultato atteso. Per i requisiti con metodo T questo criterio è la specifica del test di sistema. Il Piano di Qualifica non lo riporta, per non avere due copie da tenere allineate. Per esempio, TS-RP-1 legge cinque volte gli ingressi del #g("progetto di prova") ed è superato se la mediana dei tempi è al massimo 5 secondi.

I requisiti sono #requisiti.len(). Quelli con un altro metodo si accertano con dimostrazione, ispezione o analisi, ma alcuni hanno anche un test. L'ultima colonna conta i requisiti citati da almeno un test alla fine dello sprint 3.

#let conta(elenco) = (
  str(elenco.len()),
  ..("T", "D", "I", "A").map(m => str(elenco.filter(r => metodo(r) == m).len())),
  str(elenco.filter(r => n-test(r) > 0).len()),
)

#block(breakable: false)[#figure(
  table(
    columns: (1fr, auto, auto, auto, auto, auto, auto),
    table.header([Tipo], [Requisiti], [T], [D], [I], [A], [Con test]),
    [Funzionali (RF)], ..conta(del-tipo("RF")),
    [Di qualità (RQ)], ..conta(del-tipo("RQ")),
    [Prestazionali (RP)], ..conta(del-tipo("RP")),
    [Di vincolo (RV)], ..conta(del-tipo("RV")),
    [*Totale*], ..conta(requisiti).map(x => [*#x*]),
    nota-tabella(7)[Requisiti dell'Analisi dei Requisiti v0.3.0. La @tab-cruscotto-test usa la v0.2.1, in vigore alla fine dello sprint 3: i requisiti con metodo T erano #test-s3.specificati.last(), ora sono #requisiti.filter(r => metodo(r) == "T").len().],
  ),
  caption: [Requisiti per metodo di verifica],
) <tab-metodi>]

== Test di accettazione
Ogni test di accettazione risponde a uno dei nove compiti del capitolato (da CO-1 a CO-9). Si esegue sul progetto di prova davanti a Zucchetti, nella validazione prevista il 2027-03-03. Le prove sono una proposta da concordare con l'azienda. L'ultima colonna conta i requisiti obbligatori che coprono il compito.

#let requisiti-del-compito(n) = str(obbligatori.filter(r => r.fonti.contains("C9:CO-" + str(n))).len())

#figure(
  table(
    columns: (auto, 1fr, 2fr, auto),
    table.header([Codice], [Compito], [Prova], [Req.]),
    [TA-1],
    [Leggere i #g("diagrammi dei casi d'uso")],
    [Attori, casi d'uso e relazioni letti coincidono con quelli dei diagrammi],
    requisiti-del-compito(1),

    [TA-2],
    [Leggere la documentazione dei casi d'uso],
    [Descrizione, passi e scenari alternativi letti coincidono con i documenti],
    requisiti-del-compito(2),

    [TA-3],
    [Leggere le specifiche],
    [Proposta, progettazione e requisiti di OpenSpec sono letti per intero, senza #g("errori di lettura")],
    requisiti-del-compito(3),

    [TA-4],
    [Confrontare casi d'uso e specifiche],
    [Ogni caso d'uso è collegato alle specifiche che lo trattano; quello senza specifiche è segnalato],
    requisiti-del-compito(4),

    [TA-5],
    [Segnalare le mancate coincidenze],
    [Un comportamento diverso tra caso d'uso e specifica è segnalato, con i due passi citati],
    requisiti-del-compito(5),

    [TA-6],
    [Leggere il codice sorgente],
    [Per ogni requisito il sistema indica le parti di codice che lo riguardano],
    requisiti-del-compito(6),

    [TA-7],
    [Confrontare comportamento e specifiche],
    [Per ogni requisito il sistema descrive il comportamento del codice e lo confronta con il testo],
    requisiti-del-compito(7),

    [TA-8],
    [Verificare la realizzazione],
    [Ogni requisito ha un #g("esito") motivato; quello realizzato in parte o in modo errato è segnalato],
    requisiti-del-compito(8),

    [TA-9],
    [Mostrare lo stato in una #g("dashboard")],
    [La dashboard riporta casi d'uso trovati nelle specifiche, specifiche trovate nel codice e discrepanze],
    requisiti-del-compito(9),
  ),
  caption: [Test di accettazione proposti],
) <tab-accettazione>

== Misura dei giudizi dei modelli LLM
Un #g("giudizio") può cambiare a parità di ingressi, quindi una sola prova non basta. Le prove seguono queste regole:
+ si usa il progetto di prova, con il suo elenco di discrepanze note, che il modello non deve mai leggere;
+ per RQ-5 le verifiche si ripetono cinque volte (assunzione A18), e ogni ripetizione parte senza giudizi registrati in precedenza;
+ si registrano data, commit, modello, servizio e numero di ripetizioni;
+ si riportano tutti i valori, non solo la media, e le ripetizioni senza risposta contano come fallite;
+ si provano un modello grande e uno piccolo, come chiede il capitolato.

L'elenco attuale è quello del PoC e contiene tre discrepanze. Trovarne due su tre dà il 67%, quindi l'80% chiesto da RQ-3 equivale a trovarle tutte. Per l'MVP RV-20 chiede un catalogo con almeno una discrepanza per ogni tipo.

== Macchina di riferimento <sez-macchina>
I tempi di RP-1, RP-2, RP-3 e RP-4 si misurano sulla macchina di GitHub Actions che esegue già il workflow `Verifica`: Linux, 4 processori virtuali, 16 GB di memoria e 14 GB di disco. Tutti i membri possono usarla e le prove si ripetono nelle stesse condizioni. Ogni misura è la mediana di cinque esecuzioni.

La macchina esegue SpecCheck e OpenCode, non il modello: non ha una GPU e la memoria non basta per i modelli previsti. In RP-3, e in RP-4 per la stessa parte, il modello risponde da un servizio esterno, che pesa più della macchina sul tempo totale. Modello e servizio si registrano insieme al tempo.

#pagebreak(weak: true)
= Misure degli sprint

== Cruscotto di valutazione della qualità <sez-cruscotto>
La #ref(<tab-cruscotto>, supplement: [tabella]) confronta gli sprint con le soglie. Le misure fuori soglia sono in grassetto, su fondo colorato e con il segno #sym.triangle.filled.small.t. Per verbali, pull request, documenti e membri il valore è il caso peggiore dello sprint. MPC-10 riguarda il solo sprint, mentre ore e costi sono cumulati dall'avvio. MPC-11 e MPC-18 riguardano la fase in corso, la #g("Requirements and Technology Baseline") (RTB). La #ref(<tab-cruscotto-test>, supplement: [tabella]) fa lo stesso per gli obiettivi sui test, compresa la copertura dei requisiti del PoC.

#let tendenze = (
  "MPC-01": [Peggiora: un verbale su due oltre la soglia],
  "MPC-02": [La mediana scende, ma poche pull request restano ferme molto a lungo],
  "MPC-03": [Stabile; il minimo è di un documento già approvato, i nuovi vanno da 53 a 59],
  "MPC-04": [Stabile al massimo],
  "MPC-05": [Peggiora con l'avvio del codice del prodotto],
  "MPC-06": [Stabile, lontana dalla soglia],
  "MPC-07": [Prima misura: nessun esito a verbale in tempo],
  "MPC-08": [Misurabile dopo la retrospettiva del 2026-12-29],
  "MPC-09": [Prima misura: nessuna decisione accettata],
  "MPC-10": [Cresce, ma non è affidabile: si veda la sezione dello sprint 3],
  "MPC-11": [Usato il 69% dei giorni della fase],
  "MPC-12": [Nello sprint 3 si sono aggiunte 86 ore],
  "MPC-13": [Il piano ne chiedeva 63 in più],
  "MPC-14": [Migliora molto, ma resta sotto il piano],
  "MPC-15": [Speso il 26% del costo aggiudicato],
  "MPC-16": [Peggiora: slitta la candidatura alla RTB],
  "MPC-17": [Cresce con il lavoro, lontana dal limite],
  "MPC-18": [Quasi ferma: un'attività in più, nessuna milestone],
  "MPC-19": [Prima misura, su una sola pull request],
  "specificati": [Prima misura, obiettivo raggiunto],
  "poc": [Prima misura, obiettivo raggiunto],
  "obbligatori": [Prima misura: gli altri 84 requisiti sono dell'MVP],
  "eseguiti": [Il codice del PoC è nato con i suoi test],
  "superati": [Stabile al massimo],
  "righe": [Prima misura, ben sopra la soglia],
  "funzioni": [Prima misura, ben sopra la soglia],
  "rami": [Prima misura, ben sopra la soglia],
)

#figure(
  table(
    columns: (1.45fr, auto, 0.95fr, 1fr, 1.75fr),
    inset: (x: 5pt, y: 3.6pt),
    table.header([Metrica], [Soglia], ..misure.sprint.map(s => [Sprint #s.numero]), [Tendenza]),
    ..metriche
      .map(m => (
        [#m.codice \ #m.nome],
        testo-soglia(m),
        ..misure.sprint.map(s => cella-misura(m, leggi(s, m))),
        tendenze.at(m.codice),
      ))
      .flatten(),
  ),
  caption: [Cruscotto: misure di processo degli sprint 2 e 3],
) <tab-cruscotto>

#block(breakable: false)[#figure(
  table(
    columns: (1.3fr, 1.2fr, 0.8fr, 0.8fr, 1.4fr),
    inset: (x: 6pt, y: 5pt),
    table.header([Misura], [Obiettivo], ..misure.sprint.map(s => [Sprint #s.numero]), [Tendenza]),
    ..obiettivi-test
      .map(m => (m.nome, m.obiettivo, ..misure.sprint.map(s => cella-misura(m, leggi(s, m))), tendenze.at(m.codice)))
      .flatten(),
    nota-tabella(5)[Lo sprint 3 usa l'Analisi dei Requisiti v0.2.1. Con la v0.3.0 i requisiti con metodo T passano da #test-s3.specificati.last() a #requisiti.filter(r => metodo(r) == "T").len(), gli obbligatori tra questi da #test-s3.obbligatori.last() a #obbligatori.filter(r => metodo(r) == "T").len() e gli obbligatori del PoC da #test-s3.poc.last() a #obbligatori.filter(r => metodo(r) == "T" and del-poc(r)).len().],
  ),
  caption: [Cruscotto: misure dei test degli sprint 2 e 3],
) <tab-cruscotto-test>]

=== Indicazioni per gli sprint successivi <sez-indicazioni>
- *Verifiche (MPC-02).* Nello sprint 3 metà delle pull request è entrata in meno di cinque ore. Nello sprint 4, al 2026-12-25, 16 su 26 hanno superato le #num(gruppo.soglie.pull_request_ore) ore e la mediana è di 72, pur con due Verificatori. Il ritardo va cercato ogni giorno, non a fine sprint.
- *Ore (MPC-14).* Alla fine dello sprint 3 mancavano 102,5 ore alle 234 previste per la fase, che finisce il 2027-01-08. Servono 4,9 ore al giorno, e nello sprint 3 sono state 4,8. Il piano ne chiede 72 allo sprint 4 e 36 allo sprint 5: se lo sprint 4 non le raggiunge, lo scarto non si chiude.
- *Miglioramento (MPC-08).* Cinque cicli su sette hanno già mancato l'obiettivo (@tab-cicli). Se la retrospettiva li chiude, la prima misura di MPC-08 sarà sotto la soglia del #num(gruppo.soglie.cicli_efficaci)%. I prossimi cicli vanno misurati a metà sprint, quando si può ancora correggere.
- *Test.* Alla fine dello sprint 3 il PoC era coperto. Con l'Analisi dei Requisiti v0.3.0 manca solo il test di RF-172 (`#496`). Con l'MVP conta la copertura dei requisiti obbligatori: ogni requisito nuovo deve entrare su `main` con il suo test.

== Raccolta delle misure
Le misure degli sprint 2 e 3 sono state raccolte il 2026-12-23, dopo la chiusura, perché il documento non esisteva ancora. Dallo sprint 4 si raccolgono l'ultimo giorno dello sprint. MPC-03, MPC-04 e MPC-05 vengono dai controlli automatici. Quelle da MPC-11 a MPC-18 seguono le formule del cruscotto del sito, ricalcolate all'ultimo giorno di ogni sprint. Le altre sono calcolate a mano dai dati di GitHub e dai verbali, su entrambi i repository.

I test sono quelli dell'ultima integrazione di ogni sprint su `main` di `speccheck`, eseguiti su Linux. Un requisito è coperto se almeno un test ne cita il codice; si contano solo i requisiti con metodo T. I conteggi dello sprint 3 usano i requisiti in vigore alla sua chiusura (Analisi dei Requisiti v0.2.1).

MPC-05 conta le esecuzioni fallite per un errore reale. Sono escluse 12 esecuzioni dello sprint 3, annullate mentre il controllo su macOS aspettava una macchina libera (`docs#481`).


== Sprint 2 (2026-11-17 -- 2026-11-30)
Lo sprint della ripartenza su C9 ha due misure fuori soglia.

#risposte(
  2,
  MPC-02: (
    [Le pull request `#155` e `#160` avevano le ultime correzioni di venerdì. L'approvazione o l'integrazione è arrivata tra domenica e lunedì.],
    [La retrospettiva del 2026-12-01 non ha preso una decisione. Il problema è tornato nello sprint 3. #da-decidere la proposta per MPC-02 nella @sez-sprint-3.],
  ),
  MPC-14: (
    [Il piano distribuisce le ore della fase dal 2026-11-03. Le ore su C9 si contano invece dal 2026-11-24 (VI-2026-11-13.2).],
    [Nessuna correzione delle ore: lo scarto viene dal cambio di capitolato e doveva ridursi con il lavoro. Nello sprint 3 è sceso a un terzo. #da-decidere la proposta per MPC-14 nella @sez-sprint-3.],
  ),
)

== Sprint 3 (2026-12-01 -- 2026-12-18) <sez-sprint-3>
Nello sprint 3 il gruppo ha completato il PoC, ma non i documenti per candidarsi alla RTB. Lo sprint è durato quattro giorni in più (VI-2026-12-11.5).

#risposte(
  3,
  MPC-01: (
    [La riunione è finita venerdì 2026-12-11 e la pull request del verbale è stata aperta il lunedì sera.],
    [#da-decidere scrivere la bozza durante la riunione e aprire la pull request in giornata.],
  ),
  MPC-02: (
    [Un solo Verificatore per 250 pull request. Cinque sono rimaste quattro giorni senza verifica. Altre due dipendevano da una bozza ferma dal 2026-11-30. La `#164` di `docs`, approvata il primo giorno, ha atteso una settimana.],
    [I due Verificatori dello sprint 4 finora non bastano (@sez-indicazioni). #da-decidere ogni giorno il Responsabile sollecita le pull request aperte da più di 24 ore, e nessuna dipende da una bozza.],
  ),
  MPC-05: (
    [Il 2026-12-10 un test di installazione è fallito su Windows. Il 2026-12-13 due pull request, integrate a due minuti di distanza, hanno cambiato in modo opposto lo stesso controllo.],
    [Il test è passato all'esecuzione successiva. Il controllo doppio è stato corretto in meno di un'ora (`#449`). #da-decidere integrare solo branch aggiornati con `main`.],
  ),
  MPC-07: (
    [La verifica di sei cicli era fissata al 2026-12-15. Lo sprint è stato poi prolungato e la retrospettiva è passata al 2026-12-29.],
    [Le misure sono pronte nella @tab-cicli e gli esiti andranno a verbale il 2026-12-29. #da-decidere legare la verifica di un ciclo alla retrospettiva e non a un giorno fisso.],
  ),
  MPC-09: (
    [Le decisioni di progettazione erano su `main` ancora come "proposta": la regola sugli stati non era stata applicata.],
    [VI-2026-12-11.3: verificarle e portarle ad "accettata" prima della candidatura (`#443`, ancora aperta).],
  ),
  MPC-14: (
    [Pesano ancora le tre settimane senza ore su C9. Nello sprint 3 le ore sono state 86, contro le 63 previste.],
    [#da-decidere ridistribuire le ore residue della fase quando sarà fissata la nuova data della candidatura.],
  ),
  MPC-16: (
    [La candidatura prevista per il 2026-12-11 è slittata con i documenti da cui dipende. Due voci sul PoC sono concluse dal 2026-12-09, ma la pianificazione non lo riporta: i ritardi reali sono otto.],
    [VI-2026-12-11.4: completare questo documento prima della candidatura (`#446`). #da-decidere nuove date per la candidatura e le voci collegate, e aggiornamento della pianificazione a ogni attività conclusa.],
  ),
)

Il valore conseguito nello sprint 3 (#euro(sprint(3).mpc.MPC-10.valore)) è più del doppio del costo registrato (#euro(sprint(3).mpc.MPC-15.valore - sprint(2).mpc.MPC-15.valore)). Lo scarto viene quasi tutto dal Programmatore: le issue concluse valevano 177 ore stimate, più delle #ripartizione.map(r => r.Programmatore).sum() previste per tutto il progetto, e quelle registrate sono 19.

Il Programmatore ha confermato di aver usato IA generativa. È la causa più probabile dello scarto, ma il suo peso non è misurato. Le pull request del codice non dichiarano quest'uso, perché sono precedenti alla regola, in vigore dal 2026-12-16. Possono pesare anche le molte issue piccole, per lo più stimate mezz'ora. Finché le stime non sono riviste, il gruppo non usa MPC-10 per giudicare l'avanzamento.

#da-decidere aprire un ciclo di miglioramento sulle stime.
- *Modifica:* dallo sprint 5 ogni issue si stima prima di iniziare, tenendo conto dell'uso dell'IA, della rilettura e dei test. Le stime delle issue già concluse non cambiano.
- *Obiettivo e metrica proposti:* per ogni ruolo, le stime delle issue concluse nello sprint e le ore registrate nello sprint differiscono al massimo del 20% delle ore registrate.
- *Verifica:* nella retrospettiva dello sprint 5, che si chiude il 2027-01-11. Prima si controlla, su un campione di issue dello sprint 3, che le ore registrate siano complete.

== Misure del prodotto

=== Test
Alla fine dello sprint 3, sul commit #raw(test-s3.commit) di `speccheck`, i test automatici sono #test-s3.eseguiti.last(). Su Linux ne sono stati eseguiti #test-s3.eseguiti.first(), tutti superati; gli altri riguardano un altro sistema operativo. Coprono i #test-s3.poc.last() requisiti obbligatori del PoC da provare con test. Alla fine dello sprint 2 c'era un solo test.

Tra gli obiettivi di prodotto della @tab-prodotto, solo RQ-1 e RQ-14 hanno già un test. Gli altri riguardano l'MVP, le consegne successive o le prove con i modelli.

Due cautele servono a leggere questi numeri. Un test che cita un requisito non lo prova sempre per intero. Una copertura alta, poi, non dice nulla sulla bontà dei giudizi del modello, che oggi non hanno ancora una misura.

=== Prove con i modelli LLM
Le tre prove svolte finora rispondono a dubbi di progettazione. RV-21 chiede di riportare qui le misure dei giudizi con il modello grande (RQ-3, RQ-4 e RQ-5) e con un modello piccolo (RQ-6 e RQ-7): non ci sono ancora.

#block(breakable: false)[#figure(
  table(
    columns: (1fr, 1.4fr, 1.5fr),
    table.header([Prova], [Risultato], [Che cosa ne segue]),
    [Leggere un diagramma dal sorgente (`docs#141`): tre modelli, cinque ripetizioni per formato],
    [Con Mermaid due errori, in una sola risposta su 15],
    [I diagrammi li legge il codice e non il modello: questi errori non possono più accadere],

    [Giudicare se il codice realizza cinque requisiti (`docs#312`, 2026-12-10): un modello, tre ripetizioni valide],
    [15 giudizi su 15 concordi e corretti],
    [Mancano requisiti realizzati in parte o in modo errato: la prova non dice se il modello li riconosce],

    [Leggere un diagramma da un'immagine (`docs#242`, 2026-12-11): cinque modelli, tre ripetizioni],
    [Attori e casi d'uso sempre giusti. Un modello legge tutte le relazioni, tre ne sbagliano, uno non risponde],
    [La lettura da immagini resta opzionale e richiede un controllo delle relazioni],
  ),
  caption: [Prove con i modelli LLM],
)]

= Valutazione e miglioramento

== Retrospettive
- *Sprint 2* (2026-12-01): ha funzionato la ripartenza su C9. Cinque problemi del modo di lavorare hanno aperto altrettanti cicli di miglioramento.
- *Sprint 3*: la retrospettiva è prevista il 2026-12-29. Discuterà le misure fuori soglia della @sez-sprint-3.

== Cicli di miglioramento
Il verbale indicato riporta problema, causa e modifica. Qui si misura solo l'effetto, al 2026-12-25. L'esito è provvisorio: diventa definitivo con la retrospettiva, che decide se confermare la modifica, cambiarla o toglierla. I cicli aperti sono sette e nessuno è ancora chiuso. Cinque vengono dalla retrospettiva dello sprint 2 (da VI-2026-12-01.1 a VI-2026-12-01.5), uno dall'esame delle Norme di Progetto nella stessa riunione (VI-2026-12-01.6) e uno dalla riunione del 2026-12-11 (VI-2026-12-11.1).

Quest'ultimo conta le pull request integrate dopo la `docs#460`, che ha messo in vigore la norma il 2026-12-16, e fino al 2026-12-25. MPC-19 dello sprint 3 si ferma invece al 2026-12-18 e ne conta una sola, la `docs#462`.

#figure(
  table(
    columns: (auto, 1.15fr, 1.15fr, 1.3fr, auto),
    inset: (x: 6pt, y: 5pt),
    table.header([Decisione], [Obiettivo], [Metrica], [Effetto misurato], [Verifica ed esito]),
    [VI-2026-12-01.1],
    [Nessun contenuto privato negli spazi pubblici],
    [Contenuti privati trovati],
    [Un caso residuo],
    [2026-12-15 \ non raggiunto],

    [VI-2026-12-01.2],
    [Nessuna issue riassegnata alla chiusura dello sprint 3],
    [Issue riassegnate],
    [Una (`#451`), per indisponibilità dell'assegnatario: le Norme di Progetto lo ammettono],
    [2026-12-15 \ da valutare],

    [VI-2026-12-01.3],
    [Ogni pull request dichiara come cambia la versione del documento],
    [Pull request che seguono la regola],
    [13 su 17],
    [2026-12-15 \ non raggiunto],

    [VI-2026-12-01.4],
    [Approvazione di un verbale esterno su `main` entro 72 ore],
    [Ore tra risposta e integrazione],
    [Circa 14 giorni per l'unica approvazione ricevuta],
    [2026-12-15 \ non raggiunto],

    [VI-2026-12-01.5],
    [Nessun materiale di lavoro negli spazi pubblici],
    [Issue e commenti usati per materiale di lavoro],
    [Repository privato creato il 2026-12-04; issue e commenti da contare],
    [2026-12-15 \ da misurare],

    [VI-2026-12-01.6],
    [Le issue sulle norme decise il 2026-12-01 concluse in tempo],
    [Issue concluse entro la scadenza],
    [6 su 14; molte altre in ritardo di uno o due giorni],
    [2026-12-15 \ non raggiunto],

    [VI-2026-12-11.1],
    [Ogni pull request dichiara l'uso dell'IA],
    [Pull request con la dichiarazione completa],
    [26 su 27: manca nella `docs#459`, aperta prima della norma e integrata nello sprint 4],
    [2026-12-29 \ non raggiunto],
  ),
  caption: [Cicli di miglioramento aperti],
) <tab-cicli>

Gli obiettivi mancati hanno un tratto comune: le regole sono state scritte, ma nessuno ne controllava l'applicazione durante lo sprint. #da-decidere per ogni nuovo ciclo, indicare chi misura l'effetto a metà sprint.

== Azioni aperte
Sono le issue aperte che incidono sugli obiettivi di questo documento. Quelle oltre la scadenza vanno ripianificate nella retrospettiva.

#block(breakable: false)[#figure(
  table(
    columns: (auto, 1.4fr, 1.4fr, auto),
    table.header([Issue], [Azione], [Obiettivo], [Scadenza]),
    [`#185`],
    [Lista di controllo per il codice del prodotto],
    [Verifiche uniformi delle pull request di `speccheck`],
    [2026-12-04],

    [`#188`], [Metriche sull'accuratezza dei giudizi], [Misurare RQ-3 e RQ-4], [2026-12-09],
    [`#443`], [Decisioni di progettazione accettate], [MPC-09 al 100%], [2026-12-18],
    [`#452`],
    [Incongruenze delle Norme di Progetto],
    [Regole univoche su sprint, versioni e pianificazione],
    [2026-12-18],

    [`#446`], [Verifica di questo documento], [Candidatura alla RTB (MPC-16)], [2026-12-28],
    [`#496`], [Test di RF-172 in `speccheck`], [Requisiti obbligatori del PoC tutti coperti], [2026-12-28],
    [`#497`],
    [Metriche, soglie e controlli nelle Norme di Progetto],
    [Soglia di MPC-19, calcolo di CPI e SPI, data di verifica dei cicli (MPC-07)],
    [2027-01-11],
  ),
  caption: [Azioni aperte al 2026-12-27],
)]

Dopo la prima raccolta si sono chiuse la `#476`, con i marcatori nel progetto di prova, e la `#487`, con la norma su questo documento. Le norme su test e validazione, attese entro il 2027-01-22, non hanno ancora una issue. #da-decidere aprirla e assegnarla.

== Valutazione complessiva
In vista della RTB il prodotto è più avanti dei processi:
- *Prodotto:* il PoC è completo e provato, salvo il test di RF-172 (`#496`). Manca la misura più importante, cioè quanto sono affidabili i giudizi del modello.
- *Processi:* azioni tracciate e leggibilità sono stabili. Sono deboli la chiusura dei cicli di miglioramento, l'accettazione delle decisioni e l'aggiornamento della pianificazione.
- *Rischio per lo sprint 5:* coincide con la sessione d'esami e ha di nuovo un solo Verificatore, la condizione che nello sprint 3 ha rallentato le pull request. #da-decidere limitare le pull request aperte insieme.

Per candidarsi alla RTB servono ancora le decisioni di progettazione accettate, l'incontro con Zucchetti per confermare requisiti e soglie, e questo documento approvato. La prima misura di RQ-3 e RQ-4 è l'obiettivo di qualità più urgente dopo la candidatura, seguita da RQ-5 e dalle prove con un modello piccolo (RQ-6 e RQ-7).

= Appendice: requisiti realizzati
La #ref(<tab-realizzati>, supplement: [tabella]) elenca i #requisiti.filter(del-poc).len() requisiti del PoC, tutti realizzati alla fine dello sprint 3, con il metodo di verifica e il numero di test che ne citano il codice. RF-172 è stato aggiunto il 2026-12-25 per un comportamento già presente nel codice, ma non ha ancora un test proprio. Un test che cita RF-17 controlla che la lettura si fermi con un errore, non che gli altri file restino chiusi. Il test mancante è nella `#496`. Altri #requisiti.filter(r => not del-poc(r) and n-test(r) > 0).len() requisiti hanno già qualche test, ma fanno parte dell'MVP.

#let realizzati = requisiti.filter(del-poc)
#let meta = calc.ceil(realizzati.len() / 2)

#figure(
  {
    table(
      columns: (auto, 1fr, auto, auto, auto, 1fr, auto, auto),
      inset: (x: 4pt, y: 2.4pt),
      table.header([Codice], [Nome], [Met.], [Test], [Codice], [Nome], [Met.], [Test]),
      ..range(meta)
        .map(i => (i, i + meta).map(j => {
          let r = realizzati.at(j, default: none)
          if r == none { ([], [], [], []) } else { (r.id, testo(r.nome), metodo(r), str(n-test(r))) }
        }))
        .flatten(),
    )
  },
  caption: [Requisiti realizzati nel PoC (T: test, D: dimostrazione, I: ispezione)],
) <tab-realizzati>
