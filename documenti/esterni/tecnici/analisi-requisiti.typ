#import "/modello/documento.typ": documento
#import "/modello/comuni.typ": gruppo, rif-doc, rif-web, slug
#import "/modello/stile.typ": palette

// Attori, casi d'uso e requisiti stanno nei file di dati accanto al documento: schede, tabelle e
// tracciamento si leggono da lì. I testi dei dati prendono l'apostrofo tipografico, come il testo
// scritto qui.
// Il termine marcato prende l'apostrofo tipografico come il resto del testo; il collegamento
// alla voce del glossario resta quello del termine scritto nei dati.
#let g(termine) = {
  let voce = [#termine.replace("'", "’")#sub[G]]
  let sito = gruppo.gruppo.sito
  if sito == "" { voce } else { link(sito + "glossario.html#" + slug(termine), voce) }
}
#let tipografico(v) = if type(v) == str { v.replace("'", "’") } else if type(v) == array { v.map(tipografico) } else if type(v) == dictionary {
  let d = (:)
  for (k, x) in v { d.insert(k, tipografico(x)) }
  d
} else { v }
#let dati = tipografico(toml("/documenti/esterni/tecnici/analisi-requisiti/casi-uso.toml"))
#let requisiti = tipografico(toml("/documenti/esterni/tecnici/analisi-requisiti/requisiti.toml").req)
// Nei testi dei dati `testo` scrive un identificatore a spaziatura fissa.
#let marca(s) = s.split("`").enumerate().map(((i, t)) => if calc.odd(i) { raw(t) } else { t }).join()

// --- Controlli sui dati e indici usati da schede e tabelle ---
#let tipo-di(r) = r.id.at(1)
#let numero-di(r) = int(r.id.slice(3))
// in ordine di tipo e di numero, comunque siano scritti nel file
#let requisiti = requisiti.sorted(key: r => ("FQPV".position(tipo-di(r)), numero-di(r)))
// Capacità e change di OpenSpec (sezione «Specifiche in OpenSpec»): ogni requisito appartiene a una
// capacità e, se è in una consegna, al change che lo realizza.
#let specifiche = tipografico(toml("/documenti/esterni/tecnici/analisi-requisiti/openspec.toml"))
#let os-capacita = specifiche.capacita
#let os-change = specifiche.change
#let change-di(id) = os-change.find(c => c.id == id)
#let consegna-di(r) = if "change" in r { change-di(r.change).consegna } else { "successive" }
#let nomi-consegna = (PoC: "Proof of Concept", MVP: "Minimum Viable Product", successive: "consegne successive")
#let n-consegna(c, p: none) = requisiti.filter(r => (c == none or consegna-di(r) == c) and (p == none or r.priorita == p)).len()
// requisiti del Proof of Concept che il Minimum Viable Product non toglie dalle specifiche
#let restano-poc(p) = requisiti.filter(r => consegna-di(r) == "PoC" and r.priorita == p and not os-change.any(c => c.at("rimuove", default: ()).contains(r.id))).map(r => r.id)
// Incrementi del documento, dal più vecchio (sezione «Evoluzione del documento»). Ogni requisito
// indica l'incremento in cui è nato e quelli in cui sono cambiati testo, priorità o fonti e, dopo
// l'incremento che li ha introdotti, il metodo di verifica (2), il nome o il criterio di verifica
// (4). Ogni incremento elenca le assunzioni nuove e quelle riviste.
#let incrementi = (
  (
    data: "2026-11-16",
    titolo: [Prima stesura, prima dell'incontro di avvio],
    origine: [Capitolato [N2], presentazione [I2], decisione VI-2026-11-13.1 [N4].],
    contenuto: [Problema e perimetro, assunzioni da proporre a Zucchetti, quindici casi d'uso in tre aree, requisiti con le fonti del capitolato.],
    assunzioni: [nuove da A1 a A33],
    tolti: (),
  ),
  (
    data: "2026-11-23",
    titolo: [Decisioni dell'incontro di avvio],
    origine: [Verbale esterno del 2026-11-17 [N6] e risposta di Zucchetti su `proposal.md` e `design.md` [I21].],
    contenuto: [Decisioni del verbale tra le fonti, con il controllo in compilazione; area «Dai casi d'uso alla proposta» con la pre-proposta (UC5) e l'elicitazione (UC6); verifica di un change (UC9); casi d'uso rinumerati; metodo di verifica di ogni requisito; regole di OpenSpec provate con la versione 2.1.1; RV-30 desiderabile.],
    assunzioni: [riviste A1, A2, A4, A5, A7, A9, A15, da A19 a A25, A28, A33; A17 sostituita: la precedente, sul progetto di prova, è superata dalla decisione VE-2026-11-17.7],
    tolti: (),
  ),
  (
    data: "2026-11-23",
    titolo: [Revisioni indipendenti],
    origine: [Rilievi di cinque giri di revisione del documento.],
    contenuto: [Priorità riviste: RF-2, RF-3, RF-5 e RF-110 obbligatori, RV-29 desiderabile; il sottocaso dell'#g("interpretazione dei casi d'uso") torna in UC5; pre-proposta registrata, change concorrenti, #g("limite di consumo"), prove del Proof of Concept (RV-35, RV-36).],
    assunzioni: [nuova A34; riviste A2, da A4 a A6, A8, A9, da A17 a A20, da A22 a A25, A28, A30, A33],
    tolti: ("RF-60", "RF-106", "RF-150", "RQ-8"),
  ),
  (
    data: "2026-11-23",
    titolo: [Specifiche in OpenSpec e consegne],
    origine: [Osservazioni di Zucchetti su `proposal.md` e `design.md` [I21], proposta del gruppo (assunzione A35) e rilievi di tre revisioni dell'incremento.],
    contenuto: [Nome e criterio di verifica di ogni requisito; #g("capacità") e change di OpenSpec (sezione 6); consegna di ogni requisito; storia dei requisiti e delle assunzioni; modello formale dei documenti di un change (assunzione A35, RF-167, RF-168). Dalle revisioni: RF-130 e RF-162 divisi in due requisiti ciascuno (nascono RF-169 e RF-170), il sistema come soggetto dei requisiti che avevano lo sviluppatore, RV-31 e RV-34 verificati con un test, RF-6 allineato all'aggiunta delle regole mancanti (RF-127).],
    assunzioni: [nuova A35; riviste A4, A5, A7, A23, A33],
    tolti: (),
  ),
  (
    data: "2026-12-04",
    titolo: [Decisioni del 2026-11-26 e allineamento alle Norme di Progetto],
    origine: [Verbale esterno del 2026-11-26 [N7] (issue \#161) e Norme di Progetto v0.9.0 [N3] (VI-2026-12-01.14, issue \#198).],
    contenuto: [Aggiunti [N7] e le decisioni da VE-2026-11-26.1 a VE-2026-11-26.5; analisi iniziale limitata alla sola lingua italiana (RV-15, RV-12) con gli ingressi in inglese spostati nel requisito desiderabile RF-171; autonomia del gruppo sull'organizzazione di file e cartelle; raccordo normativo tra i cinque esiti e «non giudicato» (RF-42); Mermaid 12.3.0 secondo `modello-casi-d-uso/modello.md` come formato obbligatorio dei diagrammi (RV-10) al posto di PlantUML, con RF-115 generalizzato a un secondo formato testuale; citati VE-2026-11-26.3 in RV-13 e VE-2026-11-26.4 in RV-17.],
    assunzioni: [riviste A2, A3, A4, A7, A9, A11, A22, A27],
    tolti: (),
  ),
  (
    data: "2026-12-14",
    titolo: [Roadmap dei change di OpenSpec e registrazione del consumo],
    origine: [Revisione interna delle specifiche in OpenSpec e delle dipendenze tra i change del Minimum Viable Product.],
    contenuto: [Registrazione di modello e consumo estesa alle interpretazioni della pre-proposta (RF-83, UC5) e assegnata insieme al riepilogo del consumo (RF-84) e all'aggiornamento degli esiti correnti per singolo requisito (RF-125) al change sull'esecuzione delle verifiche, anticipato prima della pre-proposta e delle verifiche; esplicitati i requisiti del Proof of Concept completati dalla verifica tra requisiti e codice (RF-56, RF-57, RF-58, RF-76, RF-78, RQ-14).],
    assunzioni: [rivista A19],
    tolti: (),
  ),
  (
    data: "2026-12-16",
    titolo: [Allineamento di riferimenti, esempi e tracciamento delle assunzioni],
    origine: [Revisione interna di coerenza rispetto alle Norme di Progetto [N3], al Glossario [N5], al verbale [N7] e ai formati di SpecCheck.],
    contenuto: [Aggiornati i riferimenti normativi [N3], [N5] e [N7], compresa l'approvazione con firma di [N7]; allineati gli esempi di identificativi dei casi d'uso da `CU` a `UC` in A3 e in otto criteri di verifica (RF-19, RF-24, RF-37, RF-40, RF-107, RF-108, RF-109, RF-110); completato il tracciamento delle assunzioni nelle fonti di sei requisiti (RF-79, RF-126, RF-136, RF-155, RF-157, RF-165).],
    assunzioni: [rivista A3],
    tolti: (),
  ),
  (
    data: "2026-12-18",
    titolo: [Scenari d'errore e valori dei limiti],
    origine: [Revisione interna degli scenari alternativi e dei parametri delle assunzioni, con i risultati del Proof of Concept.],
    contenuto: [Configurazione della verifica non valida distinta da quella mancante (RF-172; UC4.1 e i casi d'uso che la includono); nome del change non valido nella pre-proposta (RF-173, UC5); verifica di un requisito ferma anche senza casi d'uso letti (RF-174, UC10), con RF-61 ristretto alla verifica tra requisiti e codice; regole sui requisiti rimossi da change non archiviati (RF-90, RF-170, RF-176, RF-177), compreso l'arresto di UC10 per un requisito rimosso da un solo change; dettaglio di un caso d'uso senza giudizio (RF-175, UC12); valore proposto del limite di dimensione, unità del limite di consumo e regola del nome di un change.],
    assunzioni: [riviste A7, A15, A17, A19],
    tolti: (),
  ),
  (
    data: "2026-12-24",
    titolo: [Scenari di errore separati],
    origine: [Annuncio del prof. Cardin «Rappresentazione Use-Cases» del 2026-12-12, sulla base di UML 2.5.1 [I3]: uno scenario alternativo, come un'estensione, riporta alle postcondizioni dello scenario principale, un errore no; gli scenari di errore si collegano ai casi d'uso che li rappresentano.],
    contenuto: [Nuova riga «Scenari di errore» nella scheda, dopo gli scenari alternativi e con la stessa numerazione; spostati tra gli scenari di errore gli scenari che terminano senza le postcondizioni; in UC1 lo scenario 3a diviso tra la stessa versione già installata (3a) e una versione più recente (3d, di errore); gli scenari di errore che nascono nella lettura degli ingressi rimandano agli scenari di UC4.1 che li rappresentano. Requisiti invariati.],
    assunzioni: [nessuna],
    tolti: (),
  ),
  (
    data: "2026-12-26",
    titolo: [Lettura e uso degli scenari di errore],
    origine: [Scenari di errore dei casi d'uso dell'incremento precedente (issue \#493) e loro lettura in SpecCheck.],
    contenuto: [Scenari di errore nel formato del testo dei casi d'uso, dopo gli scenari alternativi (RV-11, A4), e nella lettura, dove un testo senza la sezione resta valido (RF-25); scenari di errore nella richiesta di interpretazione della pre-proposta (RF-138, passo 4 di UC5) e tra gli scenari non riportati del giudizio di rispondenza (RF-53).],
    assunzioni: [rivista A4],
    tolti: (),
  ),
  (
    data: "2026-12-29",
    titolo: [Postcondizioni, prove del Proof of Concept e rimandi],
    origine: [Revisione interna prima della Requirements and Technology Baseline (issue \#498): regola delle Norme di Progetto [N3] sugli scenari alternativi, esiti delle prove del Proof of Concept [I23], Piano di Qualifica [I24] e verbale [N7].],
    contenuto: [Postcondizioni di UC2, UC3, UC5, UC12 e UC13 raggiunte anche dai loro scenari alternativi; esiti delle prove di RV-29, RV-30, RV-35 e RV-36 nelle assunzioni, con ciò che resta da provare; rimandi al Piano di Qualifica per test, misure e macchina di riferimento. Requisiti, priorità e scenari invariati.],
    assunzioni: [riviste A2, A25, A33],
    tolti: (),
  ),
)
#let nomi-priorita = (O: "Obbligatorio", D: "Desiderabile", Z: "Opzionale")
// Come si accerta il soddisfacimento di un requisito: i quattro metodi di ISO/IEC/IEEE 29148.
#let metodi-verifica = (T: "test", D: "dimostrazione", I: "ispezione", A: "analisi")
#let verifica-di(r) = r.at("verifica", default: if tipo-di(r) == "V" { "I" } else { "T" })
// le assunzioni della sezione «Assunzioni»
#let assunzioni = 35
#let codici-uc = dati.uc.map(u => u.id)
#let casi-di-capacita(c) = codici-uc.filter(u => requisiti.any(r => r.capacita == c.id and r.fonti.contains(u)))
#let assunzione(f) = f.starts-with("A") and f.slice(1).match(regex("^\\d+$")) != none
// Fonti del capitolato: compiti obbligatori (CO), vincoli (CV) e requisiti opzionali (OP), con i
// codici che questo documento assegna nella tabella delle fonti del capitolato.
#let codici-capitolato = (
  ..range(1, 10).map(n => "CO-" + str(n)),
  ..range(1, 14).map(n => "CV-" + str(n)),
  ..range(1, 4).map(n => "OP-" + str(n)),
)
#let diapositive = ("7", "8", "9")
// Decisioni dei verbali esterni concordate con il proponente.
#let decisioni = (
  ..range(1, 9).map(n => "VE-2026-11-17." + str(n)),
  ..range(1, 6).map(n => "VE-2026-11-26." + str(n)),
)
#let decisione(f) = decisioni.contains(f)
#let fonte-valida(f) = (
  (f.starts-with("C9:") and codici-capitolato.contains(f.slice(3)))
  or (f.starts-with("PR:") and diapositive.contains(f.slice(3)))
  or decisione(f)
  or f == "interno" or codici-uc.contains(f)
  or (assunzione(f) and int(f.slice(1)) in range(1, assunzioni + 1))
)
#for r in requisiti {
  assert(r.priorita in nomi-priorita, message: r.id + ": priorità non ammessa")
  assert(verifica-di(r) in metodi-verifica, message: r.id + ": metodo di verifica non ammesso")
  assert(r.fonti.len() > 0, message: r.id + ": nessuna fonte")
  for f in r.fonti { assert(fonte-valida(f), message: r.id + ": fonte sconosciuta " + f) }
  if r.fonti.contains("interno") {
    assert(r.fonti.any(f => codici-uc.contains(f) or assunzione(f)), message: r.id + ": scelta interna senza caso d'uso né assunzione")
  }
  if r.priorita == "O" {
    assert(r.fonti.any(f => f.starts-with("C9:") or decisione(f)), message: r.id + ": obbligatorio senza fonte nel capitolato né in una decisione")
  }
}
#assert(requisiti.map(r => r.id).dedup().len() == requisiti.len(), message: "codici dei requisiti duplicati")
// Attributi di OpenSpec e storia: ogni requisito ha nome, criterio, capacità e incremento; un
// obbligatorio è in una consegna, un opzionale nelle successive; RV-28 è del Proof of Concept.
#for c in os-change { assert(c.consegna in ("PoC", "MVP"), message: c.id + ": consegna non ammessa") }
#for c in os-change {
  for u in c.casi { assert(codici-uc.contains(u), message: c.id + ": caso d'uso sconosciuto " + u) }
  for t in c.at("rimuove", default: ()) {
    let r = requisiti.find(r => r.id == t)
    assert(r != none and consegna-di(r) == "PoC", message: c.id + ": toglie un requisito non del Proof of Concept " + t)
  }
  for t in c.at("completa", default: ()) {
    let r = requisiti.find(r => r.id == t)
    assert(c.consegna == "MVP" and r != none and consegna-di(r) == "PoC", message: c.id + ": completa un requisito non del Proof of Concept " + t)
  }
}
#for r in requisiti {
  assert(r.at("nome", default: "") != "", message: r.id + ": nome mancante")
  assert(r.at("quando", default: "") != "" and r.at("allora", default: "") != "", message: r.id + ": criterio di verifica incompleto")
  assert(os-capacita.any(c => c.id == r.at("capacita", default: "")), message: r.id + ": capacità sconosciuta")
  if "change" in r { assert(change-di(r.change) != none, message: r.id + ": change sconosciuto " + r.change) }
  assert(r.at("incremento", default: 0) in range(1, incrementi.len() + 1), message: r.id + ": incremento non ammesso")
  for m in r.at("modificato", default: ()) {
    assert(m > r.incremento and m <= incrementi.len(), message: r.id + ": modifica in un incremento non ammesso")
  }
  if r.priorita == "O" { assert(consegna-di(r) != "successive", message: r.id + ": obbligatorio senza consegna") }
  if r.priorita == "Z" { assert(consegna-di(r) == "successive", message: r.id + ": opzionale in una consegna") }
}
#assert(consegna-di(requisiti.find(r => r.id == "RV-28")) == "PoC", message: "RV-28 riguarda il Proof of Concept")
#for c in os-capacita { assert(requisiti.any(r => r.capacita == c.id), message: c.id + ": capacità senza requisiti") }
#for c in os-change { assert(requisiti.any(r => r.at("change", default: "") == c.id), message: c.id + ": change senza requisiti") }
#for i in incrementi { for t in i.tolti { assert(not requisiti.any(r => r.id == t), message: t + ": tolto ma presente") } }
// requisiti che citano ogni caso d'uso
#let per-uc = (:)
#for r in requisiti {
  for f in r.fonti.filter(f => codici-uc.contains(f)) {
    per-uc.insert(f, per-uc.at(f, default: ()) + (r.id,))
  }
}
#for u in dati.uc { assert(u.id in per-uc, message: u.id + ": nessun requisito lo cita") }
// la priorità di un caso d'uso è la più alta tra quelle dei requisiti che ne derivano
#let priorita-uc(id) = {
  let p = requisiti.filter(r => r.fonti.contains(id)).map(r => r.priorita)
  if p.contains("O") { "O" } else if p.contains("D") { "D" } else { "Z" }
}
// ogni decisione del verbale esterno è citata da almeno un requisito, tranne calendario e spunti esplorativi non vincolanti
#for d in decisioni.filter(d => d not in ("VE-2026-11-17.6", "VE-2026-11-26.5")) {
  assert(requisiti.any(r => r.fonti.contains(d)), message: d + ": nessun requisito la cita")
}
// ogni assunzione è citata da almeno un requisito
#for n in range(1, assunzioni + 1) {
  assert(requisiti.any(r => r.fonti.contains("A" + str(n))), message: "A" + str(n) + ": nessun requisito la cita")
}

#show: documento.with(
  titolo: "Analisi dei Requisiti",
  sottotitolo: "Capitolato C9 - SpecCheck: verifica della tracciabilità da casi d’uso a requisiti e codice",
  uso: "esterno",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin", "Zucchetti S.p.A."),
  registro: csv("analisi-requisiti.registro.csv"),
)
#set table.cell(breakable: false)
// In una tabella le prime due righe e le ultime due non si dividono tra due pagine. Le tiene unite
// una cella vuota che occupa due righe in un'ultima colonna di larghezza nulla.
#let vuota = table.cell(inset: 0pt, stroke: none, fill: none)[]
#let righe-unite(righe) = {
  let n = righe.len()
  let unite = table.cell(rowspan: 2, breakable: false, inset: 0pt, stroke: none, fill: none)[]
  righe.enumerate().map(((i, r)) => {
    if n < 4 { r + (vuota,) } else if i == 0 or i == n - 2 { r + (unite,) } else if i == 1 or i == n - 1 { r } else { r + (vuota,) }
  }).flatten()
}
#let celle-unite(colonne, ..celle) = righe-unite(celle.pos().chunks(colonne))
// Un codice e un rimando numerato non si spezzano a fine riga; i termini in inglese non si sillabano.
#show regex("\\b(R[FQPV]-\\d+|C[OV]-\\d+|OP-\\d+|UC\\d+(\\.\\d+)?|V[IE]-\\d{4}-\\d{2}-\\d{2}\\.\\d+)"): box
#show regex("\\b(sezione|sezioni|passo|passi|punto|assunzione|assunzioni|decisione|diapositiva) (A?\\d+(\\.\\d+)*)"): box
#show link: set text(hyphenate: false)
#show regex("\\b(Requirements|Technology|Baseline|Product|Proof|Concept|Minimum|Viable|OpenCode|OpenSpec|SpecCheck|PlantUML|Mermaid|Markdown|TypeScript|PowerShell|plugin|skill|tool|dashboard)\\b"): it => text(hyphenate: false, it)

// La frase che introduce un elenco non resta da sola in fondo alla pagina.
#let introduce(corpo) = block(sticky: true, above: 1em, below: 1em, corpo)
// Rimando a una sezione con il suo numero.
#let sez(etichetta) = ref(etichetta, supplement: [sezione])
// Rimando a una tabella con il suo numero.
#let tab(etichetta) = ref(etichetta, supplement: [tabella])
// I numeri fino a nove si scrivono in lettere.
#let in-lettere(n) = ("zero", "uno", "due", "tre", "quattro", "cinque", "sei", "sette", "otto", "nove").at(n, default: str(n))

= Introduzione

== Scopo del documento
Questo documento raccoglie l'analisi dei requisiti di SpecCheck, il prodotto del capitolato C9 proposto da Zucchetti S.p.A. [N2]. Descrive il problema e il perimetro del prodotto, gli attori, i #g("casi d'uso") e i requisiti individuati dal gruppo SW2 Corporation, ciascuno con la sua priorità. Il gruppo si impegna a soddisfare i requisiti obbligatori. Ogni requisito è tracciato verso la sua fonte e verso i casi d'uso che lo motivano.

Il documento descrive che cosa il prodotto deve fare. Le scelte tecnologiche e architetturali sono materia del #g("Proof of Concept") e della Specifica Tecnica, prevista per la #g("Product Baseline")\; la #sez(<sez-openspec>) descrive come i requisiti diventano le specifiche di #g("OpenSpec") del prodotto, consegna per consegna. Su questi requisiti il gruppo e il proponente concordano il perimetro del #g("Minimum Viable Product") e il gruppo costruisce i test di sistema. Il capitolato esprime i bisogni del proponente e questo documento li traduce in requisiti software [I1]. Secondo il modello a V, i test di accettazione rispondono al capitolato e i test di sistema a questa analisi.

Il capitolato numera i nove compiti obbligatori, che chiama elenco dei requisiti, ma non i vincoli sparsi nel testo né i tre requisiti opzionali. Per tracciarli tutti, questo documento assegna a ciascuno un codice nella #sez(<sez-fonti>).

Con la decisione VI-2026-11-13.1 del verbale interno [N4] il gruppo si è impegnato a concordare con Zucchetti un'interpretazione più vincolata del capitolato, con i formati di ingresso e i criteri di accettazione fissati per iscritto. L'incontro di avvio del 2026-11-17 [N6] ha fissato le prime decisioni: SpecCheck si integra con OpenSpec, i casi d'uso sono in Markdown con i diagrammi in un formato testuale, e un controllo segnala i casi d'uso che la proposta di OpenSpec non riporta. L'incontro del 2026-11-26 [N7] ha precisato lingua iniziale, autonomia su file e cartelle, i cinque esiti della verifica, TypeScript e la conferma di OpenCode 2.3.2; le Norme di Progetto [N3] fissano Mermaid per i diagrammi dei casi d'uso. Le decisioni sono fonti dei requisiti e la #sez(<sez-decisioni>) le riassume. Le assunzioni della #sez(<sez-assunzioni>) sono la proposta del gruppo per i punti ancora aperti. Il documento evolve con il progetto: i requisiti si consolidano con il proponente fino alla #g("Requirements and Technology Baseline") e si aggiornano fino alla Product Baseline [N1], con il ciclo di vita dei documenti delle Norme di Progetto [N3]. La #sez(<sez-evoluzione>) ne descrive gli incrementi. Dai requisiti di questo documento il gruppo ricava le specifiche di OpenSpec con cui realizza SpecCheck nel Proof of Concept e nel Minimum Viable Product (#sez(<sez-openspec>)).

== Scopo del prodotto
Secondo il capitolato [N2], i #g("modelli linguistici") scrivono codice a grande velocità, ma nulla garantisce che quel codice faccia ciò che i casi d'uso e i requisiti chiedevano: il collo di bottiglia non è più la costruzione ma la verifica. Compilatori, analizzatori e test automatici controllano il codice in sé, non la sua rispondenza alle intenzioni che lo hanno motivato.

SpecCheck è un'estensione di #g("OpenCode"), l'#g("agente di codifica") a terminale con cui uno sviluppatore governa un progetto software. Nel #g("progetto verificato"), cioè il progetto esterno su cui lo sviluppatore lavora, SpecCheck verifica due passaggi del #g("tracciamento"): che i casi d'uso raccolti con gli utenti siano riportati correttamente nelle specifiche dei requisiti, e che il codice implementi davvero i requisiti. Mostra lo stato di entrambi in una #g("dashboard") a caratteri, in cui ogni #g("discrepanza") è evidente. SpecCheck verifica e non realizza: il codice resta compito dell'agente e dei programmatori.

Nel progetto verificato le specifiche dei requisiti si scrivono con OpenSpec, lo strumento con cui Zucchetti governa le modifiche al codice [N6]. Ogni modifica è un #g("change") di OpenSpec: una proposta con le motivazioni (`proposal.md`), le scelte tecniche (`design.md`), i requisiti aggiunti o cambiati e l'elenco dei compiti, che l'agente poi applica scrivendo il codice. SpecCheck si innesta a monte: prepara la #g("pre-proposta"), cioè i casi d'uso da cui il change nasce con i loro diagrammi e l'interpretazione del modello, e prima dell'applicazione controlla che la proposta riporti davvero quei casi d'uso.

SpecCheck è fatto delle estensioni previste da OpenCode: #g("skill"), #g("comandi"), #g("tool") deterministici e almeno un #g("plugin")\; uno #g("script di installazione") li installa insieme. La comprensione dei testi e del codice è affidata a un modello linguistico; ciò che deve essere preciso e ripetibile, come la lettura dei file, i conteggi e la dashboard, è calcolato senza il modello.

Nei casi d'uso e nei requisiti «il sistema» indica SpecCheck. Una #g("verifica del tracciamento") di SpecCheck confronta tra loro parti del progetto verificato: nel documento «verifica» ha questo significato, distinto dal processo di verifica del gruppo, tranne nel criterio e nel metodo di verifica di un requisito e nella verifica del documento. «Caso d'uso del progetto» e «requisito del progetto» indicano gli elementi del progetto verificato che SpecCheck legge; i codici UCn e RF-n indicano i casi d'uso e i requisiti di questo documento.

== Glossario
I termini con un significato specifico per il progetto sono definiti nel Glossario del gruppo [N5]. In questo documento ogni termine del Glossario porta il pedice G alla prima occorrenza. I titoli, compresi i titoli delle opere citate tra i riferimenti, non marcano termini.

== Riferimenti
Il testo richiama i riferimenti con la loro sigla: N per i normativi, I per gli informativi. Il sito della documentazione del gruppo è #link(gruppo.gruppo.sito).

#let elenco-riferimenti(sigla, voci) = {
  set par(justify: false)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.8em,
    row-gutter: 0.9em,
    ..voci.enumerate().map(((i, v)) => ("[" + sigla + str(i + 1) + "]", [#v.])).flatten(),
  )
}

=== Riferimenti normativi
#elenco-riferimenti("N", (
  rif-web("Regolamento del progetto didattico di Ingegneria del Software 2026/27 (PD1)", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf", "2026-11-16"),
  rif-web("Capitolato C9 - SpecCheck: sviluppo di skill per OpenCode per la verifica della tracciabilità end-to-end da casi d’uso a requisiti e codice sorgente, Zucchetti S.p.A.", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf", "2026-11-16"),
  rif-web([#rif-doc("Norme di Progetto", "0.22.0"), nel repository della documentazione del gruppo], "https://github.com/SW2-Corporation/docs", "2026-12-29"),
  [Verbale interno del 2026-11-13, v1.0.0 del 2026-11-15, sul sito della documentazione del gruppo, con le decisioni da VI-2026-11-13.1 a VI-2026-11-13.4],
  [#rif-doc("Glossario", "1.3.0") del 2026-12-17, nel repository della documentazione del gruppo],
  [Verbale esterno del 2026-11-17 con Zucchetti S.p.A., v1.0.1 del 2026-11-19, approvato con firma il 2026-11-19, sul sito della documentazione del gruppo, con le decisioni da VE-2026-11-17.1 a VE-2026-11-17.8],
  [Verbale esterno del 2026-11-26 con Zucchetti S.p.A., v1.0.1 del 2026-12-12, approvato con firma il 2026-11-30, sul sito della documentazione del gruppo, con le decisioni da VE-2026-11-26.1 a VE-2026-11-26.5],
))

=== Riferimenti informativi
#elenco-riferimenti("I", (
  rif-web("T05 - Analisi dei requisiti, diapositive del corso di Ingegneria del Software 2026/27", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf", "2026-11-16"),
  rif-web("Presentazione del capitolato C9 - SpecCheck, Zucchetti, 2026", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9p.pdf", "2026-11-16"),
  rif-web("OMG Unified Modeling Language (UML), versione 2.5.1", "https://www.omg.org/spec/UML/2.5.1", "2026-11-16"),
  [ISO/IEC/IEEE 29148:2018, Systems and software engineering, Life cycle processes, Requirements engineering (le qualità di un requisito ben formato)],
  [M. Glinz, On Non-Functional Requirements, 15th IEEE International Requirements Engineering Conference, 2007 (la classificazione dei requisiti in funzionali, di qualità, prestazionali e di vincolo)],
  [ISO/IEC 25010:2023, Systems and software engineering, Systems and software Quality Requirements and Evaluation (SQuaRE), Product quality model (le caratteristiche con cui sono classificati i requisiti di qualità)],
  rif-web("OpenCode, documentazione della linea 2", "https://opencode.ai/docs/", "2026-11-16"),
  rif-web("OpenCode, Plugins", "https://opencode.ai/docs/build/plugins/", "2026-11-23"),
  rif-web("OpenCode, Skills", "https://opencode.ai/docs/skills/", "2026-11-23"),
  rif-web("OpenCode, Migrating from V1", "https://opencode.ai/docs/migrate-v1/", "2026-11-16"),
  rif-web("OpenCode, linea 1: pacchetto opencode-ai, registro npm", "https://www.npmjs.com/package/opencode-ai", "2026-11-23"),
  rif-web("OpenCode, linea 2: pacchetto @opencode/cli, registro npm", "https://www.npmjs.com/package/@opencode/cli", "2026-11-23"),
  rif-web("PlantUML, Use Case Diagram", "https://plantuml.com/use-case-diagram", "2026-11-16"),
  rif-web("Mermaid, Use Case Diagram", "https://mermaid.js.org/syntax/usecase.html", "2026-11-16"),
  rif-web("OMG XML Metadata Interchange (XMI), versione 2.5.1", "https://www.omg.org/spec/XMI/", "2026-11-16"),
  rif-web("Fission-AI, OpenSpec", "https://github.com/Fission-AI/OpenSpec", "2026-11-23"),
  rif-web("Google, Gemma 4 26B A4B, scheda del modello", "https://huggingface.co/google/gemma-4-26B-A4B-it", "2026-11-16"),
  rif-web("Qwen, Qwen3.8-27B, scheda del modello", "https://huggingface.co/Qwen/Qwen3.8-27B", "2026-11-16"),
  rif-web("OpenSpec 2.1.1, schema spec-driven: modelli di proposal.md, design.md, tasks.md e delle specifiche, registro npm", "https://www.npmjs.com/package/@fission-ai/openspec", "2026-11-23"),
  rif-web("OpenCode, Build a plugin: server plugins", "https://opencode.ai/docs/build/plugins/server/", "2026-11-23"),
  rif-web("Risposta di Zucchetti del 2026-11-19 sul valore di proposal.md e design.md come specifiche dei requisiti, riportata nella issue 139 del repository della documentazione del gruppo", "https://github.com/SW2-Corporation/docs/issues/139", "2026-11-23"),
  rif-web("IETF RFC 2119, Key words for use in RFCs to Indicate Requirement Levels", "https://www.rfc-editor.org/rfc/rfc2119", "2026-11-23"),
  rif-web("SpecCheck, repository del prodotto: README, con le prove del Proof of Concept, decisioni di progettazione e test", "https://github.com/SW2-Corporation/speccheck", "2026-12-29"),
  [#rif-doc("Piano di Qualifica", "0.1.0") del 2026-12-27, nel repository della documentazione del gruppo],
))

== Evoluzione del documento <sez-evoluzione>
Il documento cresce per incrementi. Ognuno parte da fonti nuove, come le decisioni prese con il proponente, oppure dai rilievi di una revisione, e la #tab(<tab-incrementi>) ne riassume origine e contenuto, con le assunzioni nuove e quelle riviste. Nelle tabelle dei requisiti, sotto il codice, «incr.» indica l'incremento in cui il requisito è nato e «mod.» quelli in cui ne sono cambiati il testo, la priorità o le fonti e, dopo l'incremento che li ha introdotti, il metodo di verifica (incremento 2), il nome o il #g("criterio di verifica") (incremento 4). La rinumerazione dei casi d'uso dell'incremento 2 non conta come modifica dei requisiti che li citano. Le marche del glossario e i rimandi rinumerati non contano come revisione di un'assunzione. Il codice di un requisito tolto non si riusa. La colonna dei requisiti conta tra i nati quelli ancora presenti: dei quattro tolti nell'incremento 3, RF-60, RF-106 e RQ-8 erano nati nell'incremento 1 e RF-150 nel 2.

Le Norme di Progetto [N3] fanno crescere la versione di un documento solo dopo l'esito positivo della verifica del documento. Per questo un incremento ha una data e non un numero di versione: il registro delle modifiche riporta le versioni verificate, ciascuna con la descrizione di ciò che comprende. La prima, la 0.1.0, comprende gli incrementi da 1 a 5.

#let nati(n) = requisiti.filter(r => r.incremento == n).len()
#let cambiati(n) = requisiti.filter(r => r.at("modificato", default: ()).contains(n)).len()
#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, auto, 1fr, 3.3cm, 0pt),
    align: (x, y) => if x == 0 and y > 0 { center + horizon } else { left + horizon },
    table.header([Incr.], [Data], [Origine e contenuto], [Requisiti], vuota),
    ..righe-unite(incrementi.enumerate().map(((i, inc)) => (
      str(i + 1),
      inc.data,
      [*#inc.titolo.* #inc.origine #inc.contenuto Assunzioni: #inc.assunzioni.],
      [nati: #nati(i + 1) \ modificati: #cambiati(i + 1)#if inc.tolti.len() > 0 [ \ tolti: #inc.tolti.join(", ")]],
    ))),
  ),
  caption: [Incrementi del documento],
) <tab-incrementi>
]

= Descrizione generale

== Obiettivi del prodotto
#introduce[Il capitolato [N2] chiede un sistema che, nel progetto verificato, risponda a tre domande:]
+ *I requisiti riportano tutti i casi d'uso, e li riportano correttamente?* Ogni caso d'uso del progetto deve trovare requisiti che ne determinano la realizzazione; quando non si capisce se un caso d'uso e un requisito descrivono lo stesso argomento, la mancata coincidenza va segnalata. Con OpenSpec la domanda vale anche per ogni change: la proposta e il design devono riportare i casi d'uso da cui il change nasce [N6].
+ *Il codice implementa davvero i requisiti?* Dalla lettura del codice il sistema ricava il comportamento del programma e lo confronta con quanto i requisiti chiedono.
+ *A che punto è la realizzazione?* Una dashboard mostra quali casi d'uso sono riportati nei requisiti e quali requisiti sono realizzati nel codice, e rende evidente ogni discrepanza.

== Funzioni principali
#introduce[Il sistema ha sei funzioni principali. Quattro rispondono ai nove compiti obbligatori del capitolato (#sez(<sez-fonti>)), una alle decisioni prese con il proponente (#sez(<sez-decisioni>)) e una al vincolo CV-2.]
+ *Lettura* (compiti 1, 2, 3 e 6). Il sistema legge i file indicati dalla #g("configurazione della verifica"): i #g("diagrammi dei casi d'uso") e il loro testo, le specifiche di OpenSpec e il codice del progetto. Ne ricava casi d'uso, requisiti, change e #g("collegamenti dichiarati"). La #g("lettura degli ingressi") è deterministica; il #g("controllo degli ingressi") la mostra allo sviluppatore con gli #g("ingressi mancanti"), gli #g("errori di lettura") e le #g("discrepanze degli ingressi").
+ *Pre-proposta* (decisione VE-2026-11-17.2). Il sistema raccoglie i casi d'uso da cui nasce un change, con i loro diagrammi, e chiede al modello linguistico l'interpretazione dei casi d'uso. OpenSpec riporta la pre-proposta in `proposal.md`, così chi legge la proposta capisce se il modello ha compreso i casi d'uso.
+ *Verifica tra casi d'uso e requisiti* (compiti 4 e 5). Per ogni caso d'uso nell'#g("ambito della verifica"), cioè tutto il progetto, un change, un caso d'uso o un requisito, il modello linguistico formula un #g("giudizio") di rispondenza con i requisiti collegati e, per un change, con `proposal.md` e `design.md`; il sistema ne controlla la forma e calcola l'#g("esito") del caso d'uso.
+ *Verifica tra requisiti e codice* (compiti 6, 7 e 8). Per ogni requisito il modello linguistico descrive il comportamento del codice collegato e lo confronta con il requisito; il sistema controlla le #g("evidenze") e registra l'esito.
+ *Dashboard* (compito 9). Il sistema presenta l'avanzamento, le discrepanze in ordine di #g("gravità") e il dettaglio di ogni caso d'uso e requisito del progetto, senza interpellare il modello.
+ *Installazione* (vincolo CV-2). Uno script installa insieme tutte le componenti in OpenCode e aggiunge le regole di SpecCheck alla configurazione di OpenSpec.

Il modello linguistico propone anche i #g("collegamenti dedotti") che mancano negli ingressi. Restano distinti da quelli dichiarati, perché il sistema non può garantirli.

== Utenti e destinatari
#introduce[Dal capitolato e dalla sua presentazione [I2] si ricavano chi usa SpecCheck e chi ne riceve i risultati.]
- *Lo sviluppatore* lavora al progetto verificato con OpenCode: prepara le pre-proposte dei change, avvia la verifica tra casi d'uso e requisiti, quella tra requisiti e codice e quella di un change, legge la dashboard e corregge specifiche o codice. Corrisponde all'attore sviluppatore della sezione 3.
- *L'#g("agente di OpenCode")* attiva da sé le skill quando ritiene che un passo del lavoro le richieda [N2, p. 4]: prima di applicare un change di OpenSpec, oppure dopo aver scritto il codice di un requisito. È un attore non umano.
- *Chi estende SpecCheck* aggiunge skill, comandi, tool o formati seguendo il manuale per chi estende richiesto dal capitolato. Modifica i file di SpecCheck e non lo usa: non è un attore.
- *Zucchetti* è interessata al progetto come dimostrazione di fattibilità e alla solidità dei risultati anche con modelli piccoli [N2, p. 9 e 12]. Aprendo una proposta di OpenSpec, il suo referente vuole ritrovarvi i diagrammi dei casi d'uso e come il sistema li ha interpretati, per capire se il modello ha compreso la richiesta [N6].

== Piattaforma di esecuzione
SpecCheck si installa in OpenCode [I7], agente di codifica open source con licenza MIT. Al 2026-11-23 OpenCode ha due linee mantenute: la 1, la cui ultima versione è la 1.19.6, e la 2, la cui ultima versione è la 2.3.2 del 2026-11-22 [I11, I12]. Zucchetti le usa entrambe; il gruppo fissa la versione da usare per tutto il progetto (decisione VE-2026-11-17.2). Le due linee non sono compatibili per i plugin: un plugin scritto per la linea 1 non funziona nella linea 2 [I10]. Il gruppo adotta la linea 2 nella versione 2.3.2 (assunzione A22), confermata nell'incontro del 2026-11-26 [N7] senza vincoli di aggiornamento (decisione VE-2026-11-26.4): la sua documentazione prevede che un plugin aggiunga viste, pannelli e comandi all'interfaccia a terminale [I8], il modo diretto di realizzare la dashboard che la presentazione vuole "eseguita via Plugin" [I2, diapositiva 9].

#introduce[Nella linea 2 le estensioni che il capitolato chiede [I2, diapositiva 8] sono queste:]
- una skill è un file `SKILL.md` nella cartella delle skill del progetto; OpenCode ne mostra al modello il nome e la descrizione, e il modello la carica quando il compito lo richiede [I9];
- un comando è un file Markdown nella cartella dei comandi, che lo sviluppatore lancia con il suo nome e il cui testo è una richiesta al modello; anche un plugin può aggiungere comandi all'interfaccia a terminale [I8]. Il Proof of Concept ha provato, con OpenCode avviato come server, che il risultato di un comando arriva nella sessione senza passare dal modello (RV-35) [I23]; resta da provare dall'interfaccia a terminale;
- un plugin è un pacchetto TypeScript con una parte che lavora nel server di OpenCode, dove può aggiungere tool, e una parte per l'interfaccia a terminale, che può aprire viste e pannelli [I8];
- un tool è una funzione deterministica che l'agente richiama con argomenti strutturati; nella linea 2 la aggiunge un plugin, che ne dichiara gli argomenti con uno schema JSON [I20].

Zucchetti indica TypeScript o JavaScript come linguaggio dei plugin [N6] e con la decisione VE-2026-11-26.3 [N7] approva TypeScript come linguaggio di partenza per la lettura e la verifica del codice (assunzione A11). OpenCode si collega a molti fornitori di modelli e a servizi compatibili con le API di OpenAI, compresi i modelli eseguiti in locale [I7]. SpecCheck usa il modello configurato in OpenCode (assunzione A19). I due modelli piccoli citati dal capitolato esistono, con licenza Apache 2.0, contesto fino a circa 256.000 token, chiamata dei tool e ingresso anche di immagini: Gemma 4 26B A4B, un modello a esperti con 3,8 miliardi di parametri attivi su 25,2 [I17], e Qwen3.8-27B [I18]. Per sviluppo e test il gruppo usa i modelli gratuiti di OpenCode e modelli open-weight eseguiti in locale; i modelli sulle macchine di Zucchetti si chiedono quando servono (decisione VE-2026-11-17.5).

OpenSpec [I16] è lo strumento open source di gestione delle specifiche indicato dal capitolato come esempio di architettura, fatto di skill, comandi e un eseguibile di appoggio. Al 2026-11-23 l'ultima versione è la 2.1.1 [I19].

#introduce[Con lo schema predefinito `spec-driven` OpenSpec tiene nella cartella `openspec` del progetto:]
- le specifiche principali, una per capacità del sistema, in `specs/<capacità>/spec.md`;
- un change per ogni modifica, in `changes/<nome>/`, con `proposal.md` (motivazioni, cambiamenti, capacità toccate), `design.md` (contesto, obiettivi, decisioni, rischi), `tasks.md` (compiti) e le specifiche delta dei requisiti aggiunti, modificati o rimossi;
- i change applicati, archiviati con la data in `changes/archive/`.

Ogni requisito comincia con l'intestazione `### Requirement:` seguita dal nome, ha un testo con SHALL o MUST e almeno uno scenario con le clausole WHEN e THEN [I19]. Il file `openspec/config.yaml` accetta regole per ciascun documento e indicazioni per l'applicazione dei change, che OpenSpec passa all'agente insieme alle istruzioni di ogni passo [I19]: è il punto in cui SpecCheck si innesta (assunzione A23). Per Zucchetti `proposal.md` e `design.md` possono essere un valido supporto alle specifiche, con un contenuto più gestito: li trova poco formali, a rischio di genericità, rivolti soprattutto alla progettazione e poveri di motivazioni dell'intervento [I21]. Le regole di SpecCheck rispondono a una parte di queste osservazioni, e per il resto il gruppo propone un modello formale dei documenti di un change, da concordare con il proponente (assunzioni A5 e A35).

OpenCode si usa anche senza interfaccia, con il comando `opencode run` e un'uscita in JSON, e da programma con il suo kit di sviluppo [I7]: su questa base il gruppo costruisce i test automatici (RV-18). Il capitolato non fornisce un progetto da verificare: il gruppo prepara un #g("progetto di prova") inventato, con discrepanze inserite di proposito ed elencate in un #g("catalogo delle discrepanze attese") (decisione VE-2026-11-17.7).

== Vincoli generali
#block(breakable: false)[
  I vincoli del capitolato sono requisiti e si trovano nelle sezioni 5.5 e 5.6. In sintesi:
  - un pacchetto unico di skill, comandi, tool e almeno un plugin per OpenCode, installato da un solo script bash o PowerShell;
  - le parti che richiedono precisione, a cominciare dalla dashboard, non sono affidate al modello linguistico;
  - il sistema verifica e non realizza: non modifica casi d'uso, specifiche e codice del progetto verificato;
  - funziona con i modelli grandi, entro un limite di costo, e con i modelli piccoli messi a disposizione da Zucchetti;
  - test automatici che ripetono i casi d'uso principali, Manuale Utente e manuale per chi estende SpecCheck.
]

== Fonti del capitolato <sez-fonti>
Il capitolato non assegna codici ai propri requisiti. Per tracciarli, la #tab(<tab-capitolato>) assegna un codice a ciascun compito obbligatorio (CO), a ciascun vincolo (CV) e a ciascun requisito opzionale (OP), con la pagina del capitolato [N2] in cui si trova. La presentazione del capitolato [I2] è citata con il numero della diapositiva.

#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, auto, 0pt),
    table.header([Codice], [Contenuto nel capitolato], [Pagina], vuota),
    ..celle-unite(3,
      [CO-1], [Lettura di file che rappresentano i diagrammi dei casi d'uso.], [7],
      [CO-2], [Lettura di documentazione aggiuntiva sui casi d'uso.], [7],
      [CO-3], [Lettura delle specifiche dei requisiti.], [7],
      [CO-4], [Confronto tra le informazioni ottenute dai casi d'uso e le specifiche dei requisiti: ogni caso d'uso deve trovare specifiche nei requisiti e può rientrare in più di una.], [7–8],
      [CO-5], [Verifica della rispondenza delle specifiche dei requisiti con quanto indicato nei casi d'uso; la mancata coincidenza va segnalata.], [7–8],
      [CO-6], [Lettura del codice sorgente e comprensione del comportamento del programma.], [7–8],
      [CO-7], [Confronto del comportamento dedotto con le specifiche dei requisiti.], [7–8],
      [CO-8], [Verifica che il programma implementi effettivamente il comportamento richiesto dalle specifiche dei requisiti.], [7–8],
      [CO-9], [Realizzazione di una dashboard sullo stato della realizzazione rispetto alle specifiche dei requisiti: quali casi d'uso sono rilevati nelle specifiche e quali specifiche nel codice.], [7–8],
      [CV-1], [Il prodotto finale è un pacchetto di skill, tool e almeno un plug-in per OpenCode, considerato un prodotto unico.], [9],
      [CV-2], [Un sistema di installazione, anche un semplice script bash o PowerShell, aggiunge in modo unitario le componenti a OpenCode.], [9],
      [CV-3], [La funzionalità che richiede precisione e analisi dei file è realizzata come plug-in per OpenCode o come applicativo esterno richiamato da skill e comandi, perché un modello linguistico non è deterministico.], [9],
      [CV-4], [Il sistema si occupa della verifica, non della realizzazione, che resta ai programmatori.], [7],
      [CV-5], [La dashboard può essere a caratteri, riporta lo stato di avanzamento e rende facilmente percepibile al programmatore ogni discrepanza.], [8–9],
      [CV-6], [Adeguata copertura con test automatici, soprattutto dal Minimum Viable Product, per ripetere in modo automatico i casi d'uso principali.], [9],
      [CV-7], [Modelli grandi con un limite massimo di costo e modelli piccoli, come Gemma 4 26B o Qwen 3.8 27B, senza limitazioni, per verificare la solidità delle realizzazioni anche con modelli ridotti.], [9],
      [CV-8], [Pattern architetturali di comprovata duttilità e robustezza: a ogni iterazione il codice è revisionato, aumentato ed esteso; sistemi fragili non sono idonei.], [10],
      [CV-9], [Un manuale per l'utilizzo e un manuale per chi vuole estendere skill, comandi e tool.], [12],
      [CV-10], [La documentazione minima richiesta dal corso di Ingegneria del Software.], [12],
      [CV-11], [La pubblicazione su GitHub o su un altro repository pubblico, con licenza open source, è titolo preferenziale.], [12],
      [CV-12], [Il materiale da verificare viene da un progetto proprio o da un esempio autorevole disponibile in rete; a fine progetto si potrà verificare anche il materiale del progetto didattico.], [7],
      [CV-13], [Il capitolato consiglia di dedicare il Proof of Concept soprattutto agli algoritmi di confronto e alla lettura dei diagrammi dei casi d'uso; il Minimum Viable Product realizza i requisiti obbligatori.], [9],
      [OP-1], [Dashboard grafica, anche una pagina HTML, per presentare ed esplorare quanto rilevato.], [11],
      [OP-2], [Verifica della copertura del codice da parte delle specifiche: le parti del codice che non derivano da specifiche.], [11],
      [OP-3], [Lettura dei casi d'uso, dei loro diagrammi e delle specifiche da file PDF.], [11],
    ),
  ),
  caption: [Fonti del capitolato e codici assegnati],
) <tab-capitolato>
]

I requisiti minimi del capitolato non si possono modificare in corso d'opera; gli opzionali sì [N2, p. 12]. Per questo il gruppo propone a Zucchetti, con le assunzioni della #sez(<sez-assunzioni>), come soddisfare i compiti obbligatori con il perimetro più piccolo, e tiene fuori dal piano i requisiti opzionali (assunzione A21).

== Decisioni con il proponente <sez-decisioni>
All'incontro di avvio del 2026-11-17 il gruppo e Zucchetti hanno preso le decisioni del verbale esterno [N6] e nell'incontro del 2026-11-26 hanno fissato gli allineamenti del verbale esterno [N7], entrambi approvati con firma dal proponente. Le decisioni che riguardano il prodotto sono fonti dei requisiti, citate con il loro codice; la #tab(<tab-decisioni>) le riassume con il loro effetto sull'analisi. La decisione VE-2026-11-17.6 riguarda il calendario degli incontri e la decisione VE-2026-11-26.5 segnala formalismi esplorativi non vincolanti: nessuna delle due genera requisiti sul prodotto.

#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, 0pt),
    table.header([Codice], [Decisione ed effetto sull'analisi], vuota),
    ..celle-unite(2,
      [VE-2026-11-17.1], [Il perimetro resta quello del capitolato, con tutti i requisiti obbligatori: SpecCheck verifica anche il codice, ma non lo scrive. L'elicitazione dei casi d'uso con un'intervista è un requisito opzionale (UC6). Il gruppo chiede per iscritto se `proposal.md` e `design.md` valgono come specifiche dei requisiti: la risposta li considera un supporto alle specifiche [I21] (assunzioni A5 e A35).],
      [VE-2026-11-17.2], [SpecCheck è un'estensione di OpenCode, con la versione fissata, e si integra con OpenSpec a monte della proposta: la proposta nasce dai casi d'uso e ne mostra i diagrammi con l'interpretazione del sistema (UC5).],
      [VE-2026-11-17.3], [I casi d'uso sono in Markdown, con i diagrammi in Mermaid o in PlantUML e il testo scritto secondo regole fisse, da rivedere con lo studio del proponente sui casi d'uso; la scelta del formato dei diagrammi è stata poi chiusa su Mermaid nelle Norme di Progetto [N3] (VI-2026-12-01.14, assunzioni A2 e A4).],
      [VE-2026-11-17.4], [Un controllo cerca in `proposal.md` e `design.md` i casi d'uso della pre-proposta e segnala quelli che non trova, prima dell'applicazione del change (UC9).],
      [VE-2026-11-17.5], [Sviluppo e test usano i modelli gratuiti di OpenCode e modelli open-weight in locale; i modelli di Zucchetti si chiedono quando servono (assunzione A19).],
      [VE-2026-11-17.6], [Il gruppo incontra il proponente almeno prima della chiusura di questa analisi, del Proof of Concept e del Minimum Viable Product, e a breve per conoscere il suo studio sull'estensione dei casi d'uso. Nell'incontro del 2026-11-26 il proponente ha approfondito il tema con spunti non vincolanti [N7], che non cambiano A4 e RV-11.],
      [VE-2026-11-17.7], [Il materiale di prova è un progetto inventato, con casi d'uso e documenti di OpenSpec che contengono discrepanze note (RV-20).],
      [VE-2026-11-17.8], [Il Proof of Concept parte nello sprint 2, in parallelo a questa analisi, dall'ambiente di sviluppo e dal prototipo del controllo della decisione VE-2026-11-17.4 (assunzione A33).],
      [VE-2026-11-26.1], [Solo lingua italiana per l'analisi iniziale dei casi d'uso e piena autonomia del gruppo nell'organizzazione di file e cartelle di SpecCheck, senza supporto obbligatorio a strutture arbitrarie (assunzioni A3, A4, A7, A27, RV-15, RF-171).],
      [VE-2026-11-26.2], [Cinque esiti finiti per classificare la verifica di ciascun caso d'uso («coperto», «parzialmente coperto», «non coperto», «incoerente», «non determinabile»), raccordati con lo stato tecnico «non giudicato» (assunzione A9, sezione 5.2, RF-42).],
      [VE-2026-11-26.3], [Prime prove di lettura e verifica del codice focalizzate su TypeScript prima di valutare estensioni ad altri linguaggi (assunzione A11, RV-13).],
      [VE-2026-11-26.4], [Mantenimento della versione 2.3.2 di OpenCode fissata nelle Norme di Progetto senza vincoli di aggiornamento (assunzione A22, RV-17).],
      [VE-2026-11-26.5], [Valutazione esplorativa non vincolante di Use Case Maps e Robustness Diagram tra casi d'uso e progettazione; non introduce requisiti sul prodotto né modifica il modello (Norme di Progetto [N3]).],
    ),
  ),
  caption: [Decisioni dei verbali esterni del 2026-11-17 e del 2026-11-26],
) <tab-decisioni>
]

== Perimetro delle consegne
#introduce[Il capitolato (p. 9), la decisione VE-2026-11-17.8 e la proposta del gruppo (assunzione A33) stabiliscono il perimetro delle consegne, riportato nella #tab(<tab-consegne>). La consegna di un requisito è quella che si impegna a realizzarlo. Il Proof of Concept si impegna sui requisiti che servono alla verifica di un change del progetto di prova (RV-28), sulle sue prove desiderabili e sulla pubblicazione del codice (RV-27). I requisiti del prodotto su cui si impegna restano nel Minimum Viable Product, che ne riprende il codice; i vincoli sul Proof of Concept (RV-28, RV-29, RV-30, RV-35, RV-36) no. Un requisito desiderabile che la sua consegna non realizza esce dalle specifiche con un change che lo toglie e passa alle consegne successive. La #sez(<sez-openspec>) elenca i requisiti di ogni consegna per change di OpenSpec.]

#[
#figure(
  table(
    columns: (3.6cm, 1fr),
    table.header([Consegna], [Contenuto]),
    [Proof of Concept, alla Requirements and Technology Baseline],
    [
      - i requisiti dei cinque change del Proof of Concept, #n-consegna("PoC") in tutto: pacchetto per OpenCode, lettura dei casi d'uso e delle specifiche, verifica di un change, prova del giudizio di implementazione, prove sulla linea 2 di OpenCode;
      - lettura dei casi d'uso e delle specifiche di OpenSpec del progetto di prova, e verifica di un change con un riepilogo a caratteri (RV-28);
      - giudizio di implementazione provato su almeno tre requisiti (RV-29);
      - una prova documentata di lettura dei diagrammi da immagini (RV-30);
      - una prova di un comando del plugin che mostra un contenuto senza passare dal modello (RV-35);
      - una prova di un plugin che impedisce l'applicazione di un change con discrepanze alte (RV-36).
    ],
    [Minimum Viable Product, alla Product Baseline],
    [
      - tutti i requisiti obbligatori di questo documento, tranne RV-28 che riguarda il Proof of Concept: quelli del Proof of Concept e altri #n-consegna("MVP", p: "O") nei change del Minimum Viable Product;
      - requisiti desiderabili: quelli del Proof of Concept che restano (#restano-poc("D").join(", ")) e altri #n-consegna("MVP", p: "D") nei change del Minimum Viable Product\;
      - pacchetto installabile con lo script;
      - test automatici che ripetono i casi d'uso obbligatori (RV-18);
      - misure della qualità dei giudizi sul progetto di prova, con un modello grande e uno piccolo (RV-21);
      - Manuale Utente e manuale per chi estende SpecCheck (RV-23, RV-24).
    ],
    [Consegne successive],
    [
      - requisiti desiderabili senza change, da concordare con Zucchetti in base all'avanzamento: #n-consegna("successive", p: "D")\;
      - requisiti opzionali, fuori dal piano finché il proponente non li chiede (assunzione A21): #in-lettere(n-consegna("successive", p: "Z")).
    ],
  ),
  caption: [Perimetro delle consegne],
) <tab-consegne>
]

Alcuni requisiti del Proof of Concept nominano funzioni che arrivano con il Minimum Viable Product: la pre-proposta registrata (RF-155), la deduzione dei collegamenti (RF-42, RF-145), l'interpretazione dei casi d'uso e il giudizio di implementazione (RF-56, RF-57, RF-58, RQ-14), i tipi di verifica del Minimum Viable Product (RF-76) e il riepilogo per requisiti (RF-78). Il Proof of Concept li realizza nei casi che può produrre, quelli del loro criterio di verifica; il change del Minimum Viable Product che aggiunge la funzione li completa nei casi nuovi senza cambiarne il testo, e la #tab(<tab-change>) lo indica.

== Assunzioni <sez-assunzioni>
Il capitolato lascia aperti alcuni punti che l'analisi deve chiudere per scrivere casi d'uso e requisiti verificabili, e le decisioni dei verbali esterni [N6, N7] ne chiudono solo una parte. Per ciascuno dei punti rimasti il gruppo ha scelto l'interpretazione che ritiene più aderente al capitolato e alle decisioni, e che porta al perimetro più piccolo che soddisfa i compiti obbligatori; le assunzioni citano le decisioni da cui partono. Un'assunzione confermata da Zucchetti diventa una decisione del verbale esterno, che la sostituisce come fonte dei requisiti collegati. Alcune assunzioni riguardano scelte che il proponente lascia al gruppo [N6, N7], come la licenza: restano qui perché i requisiti che ne derivano le citano. Un'assunzione smentita porta alla correzione dei requisiti che la citano. Ogni assunzione è citata da almeno un requisito. La #tab(<tab-assunzioni>) elenca le assunzioni.

#[
#figure(
  table(
    columns: (auto, 1fr),
    table.header([Codice], [Assunzione]),
    [A1], [Le parti che il capitolato vuole precise sono calcolate da tool e plugin deterministici di OpenCode: lettura degli ingressi, collegamenti dichiarati, controllo dei giudizi e delle interpretazioni, conteggi, esiti aggregati e dashboard (RV-5). Skill e comandi fanno intervenire il modello linguistico solo nell'interpretazione dei casi d'uso, nei giudizi e nella deduzione dei collegamenti. Il capitolato chiede un plug-in o un applicativo esterno per "questa funzionalità" subito dopo aver descritto la dashboard (p. 9); lo schema di p. 10 e la presentazione [I2, diapositiva 9] mostrano un plug-in che esegue la dashboard (RV-4). Il gruppo legge la richiesta come riferita sia alla dashboard sia ai calcoli che la alimentano (RQ-1, RQ-2).],
    [A2], [Nel Minimum Viable Product il sistema legge i diagrammi dei casi d'uso scritti in Mermaid (versione 12.3.0 [I14]) in file Markdown scritti secondo `modello-casi-d-uso/modello.md` del repository del prodotto (Norme di Progetto [N3], VI-2026-12-01.14, RV-10). La decisione VE-2026-11-17.3 ammette Mermaid o PlantUML e affida la scelta a una prova dei due formati; dopo il confronto tra PlantUML [I13] e Mermaid [I14] e la neutralità confermata da Zucchetti [N7], il gruppo ha scelto Mermaid perché resta testo leggibile direttamente in Markdown anche su GitHub (a supporto della decisione VE-2026-11-17.2) e fissa la versione 12.3.0 nelle Norme di Progetto [N3] perché la sintassi dei diagrammi dei casi d'uso di Mermaid è in beta [I14]. Un secondo formato testuale aggiuntivo in Markdown resta desiderabile (RF-115), senza richiedere PlantUML [I13]. XMI [I15] resta fuori dal piano: la decisione VE-2026-11-17.3 sceglie formati testuali in Markdown. La lettura da immagini resta una funzione da esplorare [N6]: è opzionale (RF-118). Nella prova del Proof of Concept (RV-30) hanno risposto quattro modelli gratuiti su cinque: tutti hanno letto attori e casi d'uso, ma tre hanno sbagliato alcune associazioni [I23]. Una lettura da immagini dovrebbe quindi controllare le relazioni. La lettura da PDF è un requisito opzionale del capitolato (RF-121).],
    [A3], [Dei diagrammi il sistema riconosce attori, casi d'uso con identificativo e nome, associazioni, inclusioni, estensioni e generalizzazioni tra attori e tra casi d'uso (da RF-19 a RF-22). Con Mermaid [I14] gli identificatori nel sorgente possono non ammettere il punto e seguono le regole di `modello-casi-d-uso/modello.md` (Norme di Progetto [N3], VI-2026-12-01.14), mentre l'identificativo del caso d'uso resta la prima parola del suo nome nel diagramma, per esempio «UC3.1 Ricerca delle sale» (RV-10). Come chiarito nella decisione VE-2026-11-26.1 [N7], Zucchetti non impone alcuna convenzione aziendale su file e cartelle: il gruppo definisce in autonomia l'organizzazione dei file e delle cartelle senza supportare gerarchie arbitrarie. Entro tale organizzazione i casi d'uso possono stare in più diagrammi e in più file e si uniscono per identificativo (RF-23). Note, colori, disposizione e confine del sistema non hanno effetto sulla verifica.],
    [A4], [Il testo dei casi d'uso è in Markdown (decisione VE-2026-11-17.3), nello stesso file del diagramma secondo `modello-casi-d-uso/modello.md` (Norme di Progetto [N3], VI-2026-12-01.14). Per la decisione VE-2026-11-26.1 [N7], Zucchetti non impone convenzioni su file e cartelle e lascia al gruppo piena autonomia sulla loro organizzazione, senza supportare strutture arbitrarie. Ogni caso d'uso ha una sezione il cui titolo comincia con il suo identificativo, con le voci attore primario, attori secondari, precondizioni, postcondizioni, scenario principale con passi numerati, scenari alternativi e, se ce ne sono, scenari di errore (RV-11, RF-24, RF-25). Le regole di scrittura proposte dal gruppo tengono bassa l'ambiguità: un solo soggetto e una sola azione per passo, i casi inclusi citati con l'identificativo, i termini del glossario del progetto senza sinonimi. Stanno nella documentazione dei formati di SpecCheck, che nel Minimum Viable Product fa parte del Manuale Utente. Gli spunti metodologici non vincolanti dell'incontro del 2026-11-26 [N7] (approccio basato sui dati, grafo delle dipendenze, decisione VE-2026-11-26.5) non costituiscono vincoli obbligatori in questa versione. Il testo delle voci lo legge il modello linguistico; il formato fissa solo ciò che serve a collegare casi d'uso e requisiti e a citare i passi.],
    [A5], [Il gruppo legge le decisioni VE-2026-11-17.2 e VE-2026-11-17.4 così: il progetto verificato scrive le specifiche dei requisiti con OpenSpec, e contano i requisiti delle specifiche principali e delle specifiche delta dei change non archiviati, con `proposal.md` e `design.md` di ogni change come documenti di supporto. Per Zucchetti possono essere un valido supporto alle specifiche, con un contenuto più gestito: li trova poco formali, a rischio di genericità, rivolti soprattutto alla progettazione e poveri di motivazioni dell'intervento [I21]. Le regole di SpecCheck rispondono a una parte di queste osservazioni. Per la formalità, `proposal.md` ha una sezione dei casi d'uso, con una sottosezione per caso d'uso il cui titolo comincia con l'identificativo (RV-33, RF-129). Per le motivazioni, la sezione riporta la pre-proposta e ogni cambiamento è motivato con il caso d'uso da cui nasce (RF-126). Le specifiche hanno regole proprie: il nome di ogni requisito comincia con il suo identificativo, per esempio «REQ-12 Prestito di un libro», e la descrizione può dichiarare in una riga i casi d'uso da cui il requisito deriva e in un'altra il suo tipo, funzionale se manca (RV-12, RF-26). Un requisito modificato da un change non archiviato prende il posto di quello delle specifiche principali e uno rimosso non vale più; se lo toccano più change, nelle verifiche del progetto vale la versione delle specifiche principali, e non vale se queste non lo contengono (RF-130, RF-169, RF-158). Sul codice la modifica in corso è un #g("avviso") (RF-162, RF-170). Quanto `design.md` debba restare lontano dalla progettazione è da concordare con il proponente; il modello formale che il gruppo propone per i documenti di un change è nell'assunzione A35. Gli altri contenuti dei documenti di OpenSpec non hanno effetto sulla verifica.],
    [A6], [I collegamenti dichiarati sono la base della verifica: i casi d'uso che un requisito dichiara come origine (RF-40) e i #g("marcatori di tracciamento") nel codice (RF-62). Per i casi d'uso e i requisiti senza collegamenti dichiarati il modello linguistico propone collegamenti dedotti: per un caso d'uso o un requisito riceve l'elenco dei casi d'uso o dei requisiti candidati (RF-45, RF-46); per il codice riceve l'indice delle dichiarazioni di ogni file, senza il corpo (RF-67). Il sistema scarta le proposte inesistenti (RF-47), tiene i collegamenti dedotti distinti negli esiti e nella dashboard (RF-48, RF-97) e non li scrive mai nei file del progetto (RF-49). Un collegamento dichiarato sbagliato emerge dal giudizio: «non pertinente» per un requisito (RF-52), parte di codice non pertinente per il codice (RF-71).],
    [A7], [I tipi di ingresso sono tre: i casi d'uso, con diagramma e testo; le specifiche di OpenSpec; il codice con i suoi test. Per la decisione VE-2026-11-26.1 [N7] Zucchetti non impone alcuna struttura di file o cartelle: il gruppo definisce tale organizzazione in autonomia senza supportare strutture arbitrarie, e i percorsi dei tre tipi di ingresso entro la struttura definita dal gruppo stanno in un file di configurazione documentato, che lo sviluppatore scrive a mano o crea in modo guidato (RF-17, da RF-11 a RF-13). Se il file manca (RF-18) o non rispetta il formato documentato (RF-172) la lettura si ferma, perché senza percorsi certi il sistema leggerebbe ingressi diversi da quelli voluti. Il capitolato parla anche di "specifiche di progetto" e di "specifiche formali" (p. 6 e 11): il gruppo le legge come le specifiche di OpenSpec. Dei documenti di progettazione il sistema legge solo `design.md` di ogni change; `tasks.md` non è un ingresso, perché l'elenco dei compiti non interessa ai fini del controllo [N6]. In OpenSpec `design.md` è facoltativo [I19]; SpecCheck ne segnala comunque l'assenza come ingresso mancante, cioè con un avviso, perché la decisione VE-2026-11-17.4 chiede di cercare i casi d'uso anche in `design.md` (RF-165).],
    [A8], [Il capitolato si aspetta casi d'uso già verificati nella sintassi e nel significato (p. 6): il sistema non giudica la qualità dei casi d'uso. Un file che non rispetta il formato concordato produce un errore di lettura con file e riga; i casi d'uso, i requisiti e i marcatori che il sistema non riesce a leggere restano fuori dalla verifica, che prosegue (RF-30, RF-101).],
    [A9], [
      I cinque esiti concordati con il proponente nella decisione VE-2026-11-26.2 [N7] («coperto», «parzialmente coperto», «non coperto», «incoerente», «non determinabile») classificano la verifica semantica di ogni caso d'uso del progetto, mentre «non giudicato» (RF-66, RF-122) è uno stato tecnico di mancato giudizio, registrato come avviso, che in RF-42 precede i cinque esiti quando mancano giudizi o deduzioni necessari o errori di lettura hanno escluso dati, così che un guasto tecnico non sia mai confuso con «non coperto». Il giudizio di rispondenza riguarda un caso d'uso del progetto con tutti gli #g("elementi delle specifiche") collegati: i requisiti e, nella verifica di un change, anche `proposal.md`, senza la sua sezione dei casi d'uso, e `design.md` (RF-145). Assegna a ogni elemento un esito tra «coerente», «incoerente», «non pertinente» e «non determinabile» ed elenca i passi e gli scenari che nessun elemento riporta (RF-52, RF-53). La mancata coincidenza del capitolato (p. 8), chiarita dal proponente [N6], ha due casi: se non si capisce se i testi trattano lo stesso argomento l'esito è «non determinabile», se trattano argomenti diversi è «non pertinente». Nella verifica di un change i #g("casi d'uso da cercare") sono quelli della pre-proposta registrata con il nome del change oppure, se manca, quelli della sezione dei casi d'uso di `proposal.md` (RF-155); un caso d'uso è «non trovato nella proposta» se manca da quella sezione (RF-156) oppure se `proposal.md` e `design.md`, quelli presenti, sono tutti «non pertinenti» (RF-146). «Non giudicato» (RF-66) si assegna quando il sistema non ha ottenuto un giudizio valido perché il modello non ha risposto, la risposta non ha superato il controllo neppure alla seconda richiesta, i testi superavano il limite, la verifica è stata interrotta o ha raggiunto il limite di consumo, oppure la deduzione necessaria non è stata eseguita (RF-57, RF-58, RF-79, RF-80, RF-86, RF-163). Se la lettura degli ingressi ha escluso requisiti o file di codice per errori di lettura, un caso d'uso che risulterebbe «non coperto» è «non giudicato» (RF-122). Nella verifica di un requisito il giudizio di ogni caso d'uso collegato considera tutti i suoi requisiti, anche quelli dedotti in verifiche precedenti (RF-124). L'esito del caso d'uso si calcola senza il modello, con la prima regola che vale (RF-42):
      + giudizio o deduzione necessari e non ottenuti: «non giudicato»;
      + nessun elemento collegato, né dichiarato né dedotto: «non coperto»;
      + almeno un elemento «incoerente»: «incoerente»;
      + tutti gli elementi collegati «non pertinenti»: «non coperto»;
      + nessun elemento «coerente»: «non determinabile»;
      + almeno un passo o uno scenario non riportato: «parzialmente coperto»;
      + altrimenti: «coperto».
    ],
    [A10], [Ogni caso d'uso dei diagrammi ha un esito proprio, compresi i casi inclusi, le estensioni e le specializzazioni (RF-43). Un requisito funzionale senza casi d'uso collegati è una discrepanza, perché il capitolato descrive i requisiti come "nati dai casi d'uso" (p. 8) (RF-44); per gli altri tipi di requisito non lo è, perché spesso non nascono da un caso d'uso.],
    [A11], [Nel Minimum Viable Product il sistema legge codice e test scritti in TypeScript (RV-13), approvato da Zucchetti nella decisione VE-2026-11-26.3 [N7] come linguaggio iniziale su cui concentrare le prove prima di valutare estensioni ad altri linguaggi; un secondo linguaggio è desiderabile (RF-116). TypeScript è il linguaggio in cui si estende OpenCode, e quindi anche quello di SpecCheck: se anche i requisiti di questa analisi sono pubblicati nei formati concordati (RV-31), a fine progetto SpecCheck può verificare il proprio codice.],
    [A12], [Un marcatore di tracciamento è un commento del codice o il nome di un test che contiene una parola chiave seguita dall'identificativo di un requisito, per esempio `@req REQ-12` (RV-14); la parola chiave è da concordare con Zucchetti. Un marcatore in un commento che precede tutte le istruzioni del file, comprese le importazioni, collega il file intero; ogni altro commento collega la dichiarazione che lo segue, cioè una funzione, un metodo o una classe; un marcatore nel nome di un test collega quel test (RF-28).],
    [A13], [Il sistema giudica il codice leggendolo: non esegue il programma né i suoi test. La presentazione [I2, diapositiva 9] dice che la dashboard mostra "lo stato dei test": il gruppo lo legge come il numero di test collegati a ogni requisito dai marcatori (RF-99); l'ultimo esito dei test, letto da un rapporto di esecuzione prodotto dal progetto, è desiderabile (RF-117).],
    [A14], [Gli esiti di un requisito sul codice sono «implementato», «parzialmente implementato», «non conforme», «non implementato» e «non determinabile» (RF-72), più tre esiti che il sistema assegna senza il modello: «non implementato» a un requisito funzionale senza codice collegato quando la deduzione è stata eseguita (RF-64), «non verificabile sul codice» ai requisiti non funzionali (RF-65), «non giudicato» come in A9 (RF-66), anche al posto di «non implementato» quando errori di lettura hanno escluso file di codice (RF-122). Il confronto con il codice riguarda i requisiti funzionali.],
    [A15], [Il sistema rispetta i tempi proposti su progetti fino a 30 casi d'uso, 100 requisiti e 5.000 righe di codice (RP-4). Un giudizio, un'interpretazione o una deduzione non superano un #g("limite di dimensione") dei testi inviati, misurato in caratteri, con un valore predefinito documentato che lo sviluppatore può cambiare (RF-87); oltre il limite il giudizio o l'interpretazione non si ottengono (RF-58) e la deduzione, dei collegamenti come del codice, non è eseguita (RF-68). Per i giudizi e le interpretazioni il gruppo propone 32.000 caratteri, un valore prudente per i modelli open-weight in locale, da rivedere dopo le prove; nel Proof of Concept il valore è fisso e vale per i soli giudizi. Per una deduzione non basta, perché la richiesta contiene tutti i candidati: 100 requisiti lunghi come quelli del progetto di prova, circa 670 caratteri l'uno, superano già i 60.000 caratteri. Il valore predefinito per le deduzioni si fissa con le prove del Minimum Viable Product.],
    [A16], [Le segnalazioni del sistema sono di tre categorie, secondo la #tab(<tab-discrepanze>): discrepanze, con gravità alta o media, avvisi e avanzamento. Un requisito non ancora implementato è avanzamento e non discrepanza: è normale durante lo sviluppo. La dashboard elenca le discrepanze per gravità e poi gli avvisi (RF-100, RF-101, RQ-9, RQ-10).],
    [A17], [La pre-proposta di un change la prepara e la registra SpecCheck su richiesta dello sviluppatore (RF-133, RF-136): raccoglie i casi d'uso indicati con i loro diagrammi e chiede al modello linguistico come li interpreta, cioè l'obiettivo dell'attore primario, il comportamento atteso e le ambiguità del testo (RF-138). La proposta la scrive OpenSpec: le regole di SpecCheck nella sua configurazione chiedono di riportare la pre-proposta nella sezione dei casi d'uso di `proposal.md` (RF-126). Così chi legge la proposta ritrova i diagrammi e capisce se il modello ha compreso i casi d'uso, come chiede il proponente [N6]. Nella verifica del change fa fede la pre-proposta registrata con il nome del change, se c'è, e non la sua copia in `proposal.md` (RF-155); per questo SpecCheck indica di usare lo stesso nome per il change (RF-157) e accetta solo un nome valido anche per OpenSpec 2.1.1 (RF-173): lettere minuscole, cifre e trattini singoli, non all'inizio né alla fine, fino a 200 caratteri. SpecCheck non scrive i file del change (RV-9).],
    [A18], [I criteri di accettazione proposti per i giudizi valgono sul progetto di prova con il modello grande concordato: almeno l'80% delle discrepanze attese trovate, almeno il 70% delle discrepanze segnalate corrette, stesso esito in almeno 4 ripetizioni su 5 per il 90% dei casi d'uso e dei requisiti (RQ-3, RQ-4, RQ-5). Con un modello piccolo le verifiche devono terminare con un esito per ogni caso d'uso e requisito anche quando le risposte non superano il controllo (RQ-6), almeno l'80% dei casi d'uso e dei requisiti deve avere un esito diverso da «non giudicato» (RQ-7), e le stesse misure si riportano senza soglia (RV-21). La solidità con i modelli piccoli chiesta dal capitolato (p. 9) si misura quindi sempre (RV-21); la soglia di RQ-7 resta desiderabile finché Zucchetti non la conferma all'incontro previsto dalla decisione VE-2026-11-17.6.],
    [A19], [SpecCheck usa il modello linguistico configurato in OpenCode e funziona con i modelli concordati con Zucchetti, almeno uno grande e uno piccolo (RQ-13). Per sviluppo e test il gruppo usa i modelli gratuiti di OpenCode e modelli open-weight eseguiti in locale, e chiede a Zucchetti l'accesso ai modelli sulle sue macchine quando serve (decisione VE-2026-11-17.5). Il limite di costo è quello che Zucchetti fissa per i modelli grandi, e il gruppo lo rispetta (RV-22); il limite di consumo è un valore della configurazione che ferma le richieste di una verifica o di una pre-proposta; la verifica è poi registrata come incompleta (RF-86, RF-163). Il limite di consumo si misura in token, perché con i modelli gratuiti e in locale un limite di costo non fermerebbe niente; il suo valore predefinito si fissa con le prove. Anche una richiesta senza risposta ferma le richieste successive della stessa verifica, che è registrata come incompleta (RF-161, RF-79). Il sistema registra modello e #g("consumo") di ogni giudizio e interpretazione (RF-83) e li mostra nel riepilogo (RF-84); lo sviluppatore può scegliere un altro modello per una verifica (RF-85).],
    [A20], [La dashboard è a caratteri e si apre da OpenCode con un comando (RF-92). Mostra l'#g("esito corrente") di ogni caso d'uso e requisito del progetto: per un caso d'uso l'esito dell'ultima verifica tra casi d'uso e requisiti o di un requisito che lo comprende, per un requisito l'esito dell'ultima verifica tra requisiti e codice o di un requisito che lo comprende, con la data della verifica (RF-77). Una verifica su un solo caso d'uso aggiorna solo quel caso d'uso, la verifica di un requisito aggiorna il requisito e i casi d'uso collegati (RF-125), e le quote si calcolano sugli esiti correnti (RF-94, RF-95). La verifica di un change non cambia gli esiti correnti, perché giudica i casi d'uso rispetto ai soli documenti del change: i suoi esiti valgono per il change (RF-149) e la dashboard li mostra a parte (RF-153). I casi d'uso e i requisiti mai verificati si contano su quelli dell'ultima lettura degli ingressi (RF-96). Sono desiderabili l'avviso di esiti non aggiornati (RF-103), le differenze dalla verifica precedente (RF-104), l'apertura dal terminale fuori da OpenCode (RF-105, RF-166) e i risultati in JSON (RV-34).],
    [A21], [I tre requisiti opzionali del capitolato, cioè dashboard grafica, codice che non deriva da specifiche e lettura da PDF, e l'elicitazione dei casi d'uso aggiunta con la decisione VE-2026-11-17.1 restano fuori dal piano del gruppo (da RF-119 a RF-121, RF-142 e RF-143).],
    [A22], [SpecCheck si costruisce sulla linea 2 di OpenCode, nella versione 2.3.2, l'ultima pubblicata al 2026-11-23 [I12], che il gruppo fissa per tutto il progetto secondo la decisione VE-2026-11-17.2 e le Norme di Progetto [N3]; nella decisione VE-2026-11-26.4 [N7] Zucchetti ha confermato il mantenimento della versione 2.3.2 senza richiedere aggiornamenti (RV-17). Le Norme di Progetto la riportano tra gli strumenti e il Manuale Utente indicherà le versioni provate (RV-8). La linea 2 si installa anche su Windows senza strati di compatibilità [I7]. Lo script di installazione in bash per Linux e macOS è obbligatorio (RV-6), quello in PowerShell per Windows è desiderabile (RV-7); prima di installare controlla i prerequisiti (RF-2, RF-3).],
    [A23], [SpecCheck si installa nella configurazione di OpenCode del singolo progetto, così ogni progetto ha la propria versione (RF-1). Se il progetto usa OpenSpec, lo script aggiunge a `openspec/config.yaml` le regole di SpecCheck: per `proposal.md` la sezione dei casi d'uso e la motivazione di ogni cambiamento con il caso d'uso da cui nasce, per le specifiche il formato dei requisiti, per l'applicazione dei change la verifica del change prima di scrivere il codice (RF-126) e, desiderabili, per `design.md` e `tasks.md` le regole del modello formale dell'assunzione A35 (RF-167, RF-168). Lo stesso script aggiorna una versione precedente (RF-7) e rimuove SpecCheck (da RF-8 a RF-10); non sostituisce i componenti se è installata la stessa versione o una più recente (RF-6); con la stessa versione aggiunge comunque le regole, per esempio dopo l'inizializzazione di OpenSpec (RF-127).],
    [A24], [SpecCheck scrive solo la propria configurazione della verifica, la #g("cartella dei risultati"), i propri componenti nella configurazione di OpenCode e le proprie regole nella configurazione di OpenSpec (RV-9). Non scrive casi d'uso, specifiche né codice: propone il testo per dichiarare un collegamento dedotto, ma non lo applica (RF-49); registra e mostra la pre-proposta, che OpenSpec riporta in `proposal.md` (RF-136, RF-157), e i casi d'uso elicitati, che lo sviluppatore salva se li approva (RF-143).],
    [A25], [Lo sviluppatore chiede controllo, pre-proposta, verifica tra casi d'uso e requisiti, verifica tra requisiti e codice e verifica di un change con i comandi (RV-3) oppure a parole all'agente, che esegue la sua richiesta. Dashboard e dettagli arrivano allo sviluppatore senza passare dal modello (RV-32), con comandi aggiunti dal plugin. Il Proof of Concept lo ha provato con OpenCode 2.3.2 avviato come server: un comando del plugin mette un contenuto nella sessione senza avviare il modello (RV-35) [I23]. Resta da provare lo stesso comando dall'interfaccia a terminale. Se la prova non riesce, dashboard e dettagli si aprono dal terminale, fuori da OpenCode, e cambiano le priorità: RF-105 e RF-166 diventano obbligatori con le fonti CO-9 e CV-5 di RF-92, e RF-92 e RV-4 diventano desiderabili. Il capitolato chiede un sistema coordinato di skill per ciascuna delle due verifiche (p. 6): una skill per ogni verifica descrive all'agente quando e come chiederla (RV-2). L'agente chiede da sé la verifica di un change prima di applicarlo (UC9), come chiede la decisione VE-2026-11-17.4, e la verifica di un requisito dopo averne scritto il codice (UC10). Il sistema distingue le verifiche dalla richiesta che riceve, non da chi la fa. Se la verifica di un change ha una discrepanza alta, il riepilogo indica di non applicare il change (RF-152). Che l'agente chieda la verifica prima di applicare il change e che ne segua l'indicazione dipende dal modello: il gruppo misura la prima cosa con RQ-15 e la seconda con RQ-16. Un plugin che intercetta l'applicazione renderebbe il blocco deterministico. Nella prova del Proof of Concept (RV-36), con OpenCode avviato come server e senza modello, il plugin ha rifiutato il permesso di scrivere un file del codice mentre l'ultima verifica di un change aveva una discrepanza alta [I23]; le scritture fatte dalla shell restano fuori dal blocco. Nessuna verifica parte da sola a ogni modifica dei file, per contenere il consumo.],
    [A26], [Un giudizio si riusa senza interpellare il modello quando i testi e il codice che lo hanno prodotto sono invariati e il modello è lo stesso (RF-82). Il sistema riconosce un contenuto invariato dalla sua impronta.],
    [A27], [Per l'analisi iniziale SpecCheck legge casi d'uso e ingressi nella sola lingua italiana, come concordato nella decisione VE-2026-11-26.1 [N7] (RV-15); l'eventuale supporto agli ingressi in inglese è separato in un requisito desiderabile (RF-171). Messaggi, riepiloghi e dashboard restano in italiano (RV-16). La presentazione [I2, diapositiva 8] ammette skill in italiano o in inglese.],
    [A28], [Le discrepanze degli ingressi sono sette: identificativo duplicato, caso d'uso dei diagrammi senza testo, caso d'uso descritto nel testo assente dai diagrammi, requisito che dichiara un caso d'uso inesistente, marcatore che cita un requisito inesistente, caso d'uso inesistente citato nella sezione dei casi d'uso di un `proposal.md` o in una pre-proposta registrata, requisito toccato da più di un change non archiviato (da RF-31 a RF-35, RF-131, RF-158).],
    [A29], [I tempi e i limiti dell'interfaccia sono proposte del gruppo, misurate sul progetto di prova: lettura degli ingressi entro 5 secondi (RP-1), dashboard entro 2 secondi (RP-2), le due verifiche dell'intero progetto entro 15 minuti con il modello grande (RP-3), dashboard leggibile in un terminale di 80 colonne (RQ-11).],
    [A30], [Per ogni giudizio il sistema invia al modello solo i testi e i file collegati al caso d'uso o al requisito giudicato (RQ-14). Il gruppo usa nel progetto solo materiale pubblico.],
    [A31], [I manuali sono scritti in Markdown nel repository del prodotto (RV-23, RV-24). Il manuale per chi estende spiega come aggiungere una skill, un comando e un tool, come chiede il capitolato, e anche un lettore di diagrammi e uno di codice (RV-25); aggiungere un lettore non richiede di modificare quelli esistenti (RQ-12).],
    [A32], [Il codice di SpecCheck è pubblicato fin dall'inizio in un repository pubblico su GitHub con licenza MIT (RV-27).],
    [A33], [Oltre all'ambiente di sviluppo e al prototipo del controllo dei change, con cui il Proof of Concept comincia secondo la decisione VE-2026-11-17.8, il gruppo propone che il Proof of Concept legga i casi d'uso e le specifiche del progetto di prova ed esegua la verifica di un change (RV-28). Il giudizio di implementazione provato su almeno tre requisiti (RV-29) e la prova di lettura dei diagrammi da immagini (RV-30) sono desiderabili, perché il capitolato consiglia queste esplorazioni senza chiederle (p. 9) e il proponente considera le immagini una funzione da esplorare [N6]. Sono desiderabili anche la prova di un comando del plugin che mostra un contenuto senza passare dal modello (RV-35), da cui dipendono RV-4 e RV-32 (assunzione A25), e quella di un plugin che impedisce l'applicazione di un change con discrepanze alte (RV-36). Gli esiti delle prove fatte finora sono nel repository del prodotto [I23]; quelli di RV-30, RV-35 e RV-36 sono riassunti nelle assunzioni A2 e A25. Per RV-29 l'agente di OpenCode, senza componenti di SpecCheck, ha giudicato cinque requisiti in tre sessioni con un modello gratuito: i 15 giudizi sono concordi. I cinque requisiti erano tutti realizzati, quindi la prova non dice se il modello ne riconosce uno realizzato in parte o in modo errato. Questi vincoli sul Proof of Concept non fanno parte del perimetro del Minimum Viable Product, e un change del Minimum Viable Product li toglie dalle specifiche (sezione 6). I requisiti del prodotto su cui il Proof of Concept si impegna, elencati per change nella sezione 6, restano invece nel Minimum Viable Product, che ne riprende il codice; un desiderabile che il Proof of Concept non realizza esce dalle specifiche con un change che lo toglie.],
    [A34], [La copertura adeguata con test automatici che il capitolato chiede (p. 9) si misura sulle righe del codice di SpecCheck: il gruppo propone almeno l'80% (RV-19).],
    [A35], [Zucchetti considera `proposal.md` e `design.md` un supporto alle specifiche e li vuole più gestiti, meno generici e con le motivazioni dell'intervento [I21]. Il gruppo propone un modello formale dei documenti di un change, che usa per le specifiche di SpecCheck (sezione 6) e che le regole di SpecCheck chiedono nei progetti verificati. In `proposal.md` ogni cambiamento è motivato con il caso d'uso da cui nasce, se ne ha uno (RF-126); nelle specifiche di SpecCheck la motivazione cita anche le fonti dei requisiti. In `design.md` ogni decisione riporta le alternative considerate, la motivazione e i requisiti che soddisfa (RF-167). In `tasks.md` ogni compito cita i requisiti che realizza (RF-168): SpecCheck non legge `tasks.md` (assunzione A7), ma un compito che cita il requisito porta l'agente che applica il change a scrivere nel codice e nei test i marcatori di quel requisito (RF-62), su cui si basa la verifica tra requisiti e codice. I requisiti restano nelle specifiche, con l'identificativo nel nome, i casi d'uso e il tipo (RV-12), e con uno scenario per criterio di verifica. Il modello è da confermare con il proponente all'incontro previsto dalla decisione VE-2026-11-17.6.],
  ),
  caption: [Assunzioni dell'analisi],
) <tab-assunzioni>
]

#figure(
  table(
    columns: (1fr, auto, auto, 0pt),
    table.header([Segnalazione], [Verifica], [Categoria], vuota),
    ..celle-unite(3,
      [Caso d'uso del progetto non coperto], [casi d'uso e requisiti, di un requisito], [discrepanza alta],
      [Caso d'uso non trovato nella proposta], [di un change], [discrepanza alta],
      [Requisito o documento del change incoerente con un caso d'uso], [casi d'uso e requisiti, di un change, di un requisito], [discrepanza alta],
      [Requisito non conforme], [requisiti e codice, di un requisito], [discrepanza alta],
      [Caso d'uso del progetto parzialmente coperto], [casi d'uso e requisiti, di un change, di un requisito], [discrepanza media],
      [Requisito funzionale senza caso d'uso], [casi d'uso e requisiti, di un requisito], [discrepanza media],
      [Collegamento non pertinente], [tutte], [discrepanza media],
      [Rispondenza o implementazione non determinabile], [tutte], [discrepanza media],
      [Discrepanza degli ingressi], [lettura degli ingressi, di un change], [discrepanza media],
      [Errore di lettura], [lettura degli ingressi], [avviso],
      [Ingresso mancante], [lettura degli ingressi], [avviso],
      [Change senza casi d'uso], [lettura degli ingressi], [avviso],
      [Pre-proposta non registrata], [di un change], [avviso],
      [Modifica in corso in un change], [requisiti e codice, di un requisito], [avviso],
      [Caso d'uso o requisito non giudicato], [tutte], [avviso],
      [Collegamento dedotto, da dichiarare], [tutte], [avviso],
      [Esiti non aggiornati dopo una modifica dei file], [dashboard], [avviso],
      [Requisito parzialmente implementato o non implementato], [requisiti e codice, di un requisito], [avanzamento],
      [Caso d'uso, requisito o change mai verificato], [dashboard], [avanzamento],
    ),
  ),
  caption: [Segnalazioni e loro categoria (assunzione A16)],
) <tab-discrepanze>

== Fuori ambito <sez-fuori>
#introduce[Il capitolato e le assunzioni escludono dal prodotto:]
- la realizzazione e la correzione di casi d'uso, specifiche e codice: SpecCheck verifica e non realizza [N2, p. 7], e al più propone il testo con cui dichiarare un collegamento dedotto (assunzione A24); la proposta di un change la scrive OpenSpec (assunzione A17) e il codice l'agente [N6];
- l'esecuzione del programma e dei suoi test (assunzione A13);
- il giudizio sulla qualità dei casi d'uso, che arrivano già verificati (assunzione A8);
- il confronto con documenti di progettazione diversi da `design.md` e con l'elenco dei compiti `tasks.md` (assunzione A7);
- agenti di codifica diversi da OpenCode e la linea 1 di OpenCode (assunzione A22);
- l'adozione obbligatoria di Use Case Maps e Robustness Diagram tra casi d'uso e progettazione, tenuti solo come spunti esplorativi non vincolanti (decisione VE-2026-11-26.5, Norme di Progetto [N3]);
- il supporto obbligatorio a strutture arbitrarie di file e cartelle negli ingressi (decisione VE-2026-11-26.1, assunzioni A3, A4, A7);
- i requisiti opzionali del capitolato, finché il gruppo e Zucchetti non li rimettono nel piano (assunzione A21).

= Attori
Gli attori sono i ruoli e i sistemi esterni che interagiscono con SpecCheck, elencati nella #tab(<tab-attori>). Un attore primario avvia un caso d'uso per raggiungere un proprio obiettivo; un attore secondario partecipa a un caso d'uso avviato da altri. Ogni attore è fuori dal confine del sistema.

OpenCode, come applicazione che ospita SpecCheck e ne esegue i componenti, non è un attore. L'agente di OpenCode è il ruolo che OpenCode assume quando, in una sessione di lavoro, chiede da sé una verifica come passo del proprio lavoro: è un attore primario non umano, che avvia la verifica di un change prima di applicarlo (UC9) e la verifica di un requisito dopo averne scritto il codice (UC10). Lo sviluppatore chiede la verifica tra casi d'uso e requisiti, quella tra requisiti e codice e quella di un change, con un comando o a parole all'agente, che esegue la sua richiesta: l'attore primario resta lo sviluppatore (UC7, UC8, UC9). Il sistema distingue le verifiche dalla richiesta che riceve, cioè il tipo di verifica e il suo oggetto (il progetto, un caso d'uso, un change o un requisito), non da chi la fa. Il modello linguistico è un sistema esterno che SpecCheck interpella attraverso OpenCode; può essere lo stesso modello dell'agente, ma come attore conta il ruolo di chi interpreta i casi d'uso e formula i giudizi. OpenSpec non è un attore: SpecCheck ne legge i file e ne completa la configurazione, ma non lo interpella.

#figure(
  table(
    columns: (auto, auto, 1fr, 0pt),
    table.header([Attore], [Tipo], [Descrizione], vuota),
    ..righe-unite(dati.attore.map(a => (a.nome, a.tipo, marca(a.descrizione)))),
  ),
  caption: [Attori del sistema],
) <tab-attori>

= Casi d’uso

== Convenzioni
Le convenzioni di questa sezione e della sezione 5.1 attuano la norma sull'analisi dei requisiti delle Norme di Progetto [N3].

#introduce[I casi d'uso seguono la notazione UML [I3]. Ciascuno descrive un insieme di scenari con lo stesso scopo, al livello dell'obiettivo dell'attore. I sottocasi, con codice UCn.m, sono legati ai casi base dalle relazioni UML:]
- *inclusione* («include»): il caso base esegue sempre il caso incluso e ne conosce solo il risultato; il caso incluso non sa da chi è incluso, non ha un attore primario proprio né passi d'attore;
- *estensione* («extend»): l'estensione interviene in un punto del caso base, il punto di estensione, solo se vale la condizione dichiarata; comportamento e condizione appartengono all'estensione e lo scenario del caso base non la nomina;
- *generalizzazione*: il caso figlio eredita precondizioni e scenario del padre e ne specializza i passi.

L'inclusione raccoglie un comportamento comune a più casi d'uso, come la lettura degli ingressi (UC4.1), la deduzione dei collegamenti (UC7.1, UC8.1) e i giudizi (UC7.2, UC8.2). Quando un giudizio scatta solo al verificarsi di una condizione del caso base, come nella verifica di un requisito (UC10), interviene come estensione. Un caso incluso che in certe situazioni non ha nulla da fare, come la deduzione quando ogni caso d'uso e requisito ha collegamenti dichiarati, lo dice nei propri scenari alternativi. Un'elaborazione interna comune a più casi d'uso diventa un caso incluso quando ha scenari alternativi propri, come la lettura degli ingressi; il calcolo degli esiti non ne ha e resta un passo dello scenario.

Gli scenari alternativi descrivono le varianti che arrivano alle postcondizioni dello scenario principale: una scelta diversa dell'attore, un elenco vuoto, un problema che il sistema registra prima di proseguire. Gli scenari di errore descrivono i casi in cui il caso d'uso termina senza raggiungere le postcondizioni, per esempio un ingresso che manca o una rinuncia dell'attore. Quando l'errore nasce in un caso incluso, lo scenario di errore lo dice con i codici degli scenari che lo rappresentano, come la configurazione mancante o non valida, che nasce negli scenari 1a e 1b della lettura degli ingressi (UC4.1). Il codice di uno scenario alternativo o di errore è il numero del passo in cui comincia seguito da una lettera, unica nel caso d'uso; l'asterisco indica uno scenario che può cominciare a qualunque passo.

#introduce[Ogni caso d'uso ha una scheda con priorità, attore primario, attori secondari, precondizioni, postcondizioni dello scenario principale, evento scatenante, scenario principale, scenari alternativi e scenari di errore (solo i passi che cambiano), note, relazioni, diagramma e requisiti che ne derivano. Valgono tre regole:]
- la priorità di un caso d'uso è la più alta tra le priorità dei requisiti che ne derivano, e un comportamento che deriva solo da requisiti desiderabili o opzionali sta in uno scenario alternativo o in una nota: lo scenario principale di un caso d'uso obbligatorio si prova con i soli requisiti obbligatori;
- un caso incluso non ha un attore primario proprio: lo esegue il caso base, e la riga Incluso da della scheda è solo un rimando;
- gli attori secondari di un caso d'uso comprendono gli attori secondari dei casi che include.

#introduce[Ogni area ha il suo diagramma, con i casi d'uso di primo livello. Ogni caso d'uso di primo livello con inclusioni ha un diagramma che le mostra, posto dopo la sua scheda. La scheda di un sottocaso rimanda al diagramma del suo caso di primo livello. Nei diagrammi valgono tre regole:]
- un attore primario è collegato solo ai casi d'uso che avvia direttamente;
- un attore secondario è collegato al caso d'uso in cui il sistema lo interpella oppure, se il diagramma non mostra quel caso, al caso che lo include;
- la freccia «extend» non riporta il punto di estensione né la condizione, che si leggono nella riga Relazioni della scheda.

#let percorso-diagrammi = "/documenti/esterni/tecnici/analisi-requisiti/diagrammi/"
// Ogni diagramma ha un'etichetta, così il testo lo richiama con il suo numero.
#let diagramma(id, didascalia) = [#figure(
  image(percorso-diagrammi + id + ".svg", width: 100%),
  caption: didascalia,
) #label("fig-" + id)]
#let figura-di(id, maiuscola: false) = ref(label("fig-" + id), supplement: if maiuscola [Figura] else [figura])
#let elenco(voci) = if voci.len() == 1 { voci.at(0) } else { list(..voci) }
#let minuscola(s) = lower(s.first()) + s.slice(1)
#let estende-di(u) = { let e = u.at("estende", default: ()); if type(e) == str { (e,) } else { e } }
#let estensori(id) = dati.uc.filter(e => estende-di(e).contains(id))
#let passi(voci, da: 1) = enum(start: da, ..voci.map(marca))
#let uc-di(id) = dati.uc.find(u => u.id == id)
#let titolo-uc(id) = [#id: #uc-di(id).titolo]
#let punto-di(e, base) = { let p = e.punto; if type(p) == str { p } else { p.at(base) } }
#let al-punto(p) = if p.starts-with("passi") [ai #p] else [al #p]
#for e in dati.uc.filter(e => estende-di(e).len() > 0) { assert("punto" in e, message: e.id + ": estensione senza punto di estensione") }
#let basi-eredita(u) = (
  estende-di(u) + if "generalizza" in u { (u.generalizza,) } else { () }
)
#let attori-di(u) = {
  let propri = u.at("attori", default: ())
  if propri.len() > 0 { propri } else { basi-eredita(u).map(b => attori-di(uc-di(b))).flatten().dedup() }
}
#let secondari-di(u) = u.at("secondari", default: ()) + u.at("include", default: ()).map(i => secondari-di(uc-di(i))).flatten()
#let nomi-attori(ids) = dati.attore.filter(a => ids.contains(a.id)).map(a => a.nome).join(", ")

// Il caso d'uso e gli scenari da cui nasce uno scenario di errore, controllati in compilazione.
#let codice-scenario(s) = s.titolo.split(".").at(0)
#let da-errore(u, a) = if "da" in a {
  let b = uc-di(a.da.uc)
  assert(b != none, message: u.id + " " + codice-scenario(a) + ": caso d'uso " + a.da.uc + " inesistente")
  let codici = (b.at("alternativo", default: ()) + b.at("errore", default: ())).map(codice-scenario)
  for s in a.da.scenari { assert(codici.contains(s), message: u.id + " " + codice-scenario(a) + ": " + a.da.uc + " non ha lo scenario " + s) }
  let elenco-scenari = if a.da.scenari.len() == 1 { a.da.scenari.at(0) } else { a.da.scenari.slice(0, -1).join(", ") + " e " + a.da.scenari.last() }
  [\ Nasce in #titolo-uc(a.da.uc), #if a.da.scenari.len() == 1 [scenario] else [scenari] #elenco-scenari.]
}

#let griglia-scheda(righe) = grid(
  columns: (8.4em, 1fr),
  row-gutter: 0.55em,
  column-gutter: 0.8em,
  ..righe.map(r => (text(weight: "bold", size: 9.5pt, r.at(0)), r.at(1))).flatten(),
)
// La scheda è fatta di pezzi che non si dividono tra due pagine: la testa, le precondizioni, le
// postcondizioni, l'evento scatenante con il primo passo, ogni passo successivo, ogni scenario
// alternativo e di errore, ogni riga finale; le ultime due righe finali formano un solo pezzo.
#let scheda(u) = {
  let est = estende-di(u)
  let inclusori = dati.uc.filter(b => b.at("include", default: ()).contains(u.id))
  // un caso incluso non ha un attore primario proprio: lo esegue il caso base; se è anche
  // un'estensione o una specializzazione, eredita gli attori primari dei casi che estende o specializza
  let incluso = u.at("attori", default: ()).len() == 0 and inclusori.len() > 0
  let primari = attori-di(u)
  assert(incluso or primari.len() > 0, message: u.id + ": nessun attore primario")
  let testa = (
    ([Priorità], nomi-priorita.at(priorita-uc(u.id))),
    (
      if primari.dedup().len() > 1 [Attori primari] else [Attore primario],
      if incluso and primari.len() == 0 [nessuno: caso incluso]
      else if incluso [#nomi-attori(primari) (come estensione; nessuno come caso incluso)]
      else [#nomi-attori(primari)],
    ),
  )
  if secondari-di(u).len() > 0 { testa.push(([Attori secondari], nomi-attori(secondari-di(u)))) }
  let n = u.scenario.len()
  let primi = if n <= 2 { n } else { 1 }
  let pezzi = (
    testa,
    (([Precondizioni], elenco(u.pre.map(marca))),),
    (([Postcondizioni], elenco(u.post.map(marca))),),
    (([Evento scatenante], marca(u.trigger)), ([Scenario principale], passi(u.scenario.slice(0, primi)))),
  )
  for k in range(primi, n) { pezzi.push((([], passi((u.scenario.at(k),), da: k + 1)),)) }
  for (k, a) in u.at("alternativo", default: ()).enumerate() {
    pezzi.push(((if k == 0 [Scenari alternativi] else [], [*#marca(a.titolo)* #passi(a.passi)]),))
  }
  for (k, a) in u.at("errore", default: ()).enumerate() {
    pezzi.push(((if k == 0 [Scenari di errore] else [], [*#marca(a.titolo)* #da-errore(u, a) #passi(a.passi)]),))
  }
  let coda = ()
  if u.at("note", default: ()).len() > 0 { coda.push(([Note], elenco(u.note.map(marca)))) }
  let rel = ()
  if u.at("include", default: ()).len() > 0 { rel.push([Include #u.include.map(titolo-uc).join(", ").]) }
  if est.len() > 0 { rel.push([Estende #est.map(b => [#titolo-uc(b), #al-punto(punto-di(u, b))]).join("; "). Condizione: #marca(minuscola(u.condizione))]) }
  if "generalizza" in u { rel.push([Specializza #titolo-uc(u.generalizza).]) }
  let figli = dati.uc.filter(f => f.at("generalizza", default: "") == u.id)
  if figli.len() > 0 { rel.push([Generalizzazione di #figli.map(f => titolo-uc(f.id)).join(", ").]) }
  let estensioni = estensori(u.id).sorted(key: e => int(punto-di(e, u.id).match(regex("\\d+")).text))
  if estensioni.len() > 0 { rel.push([Punti di estensione: #estensioni.map(e => [#punto-di(e, u.id), #titolo-uc(e.id)]).join("; ").]) }
  if inclusori.len() > 0 { rel.push([Incluso da #inclusori.map(b => titolo-uc(b.id)).join(", ").]) }
  if rel.len() > 0 { coda.push(([Relazioni], elenco(rel))) }
  let figura-scheda = if "diagramma" in u { u.diagramma } else if u.id.contains(".") { uc-di(u.id.split(".").at(0)).at("diagramma", default: none) }
  if figura-scheda != none { coda.push(([Diagramma], figura-di(figura-scheda, maiuscola: true))) }
  coda.push(([Requisiti], per-uc.at(u.id).join(", ")))
  if coda.len() == 1 { pezzi.push(pezzi.pop() + coda) } else {
    for r in coda.slice(0, coda.len() - 2) { pezzi.push((r,)) }
    pezzi.push(coda.slice(-2))
  }
  block(
    width: 100%, breakable: true, stroke: (left: 2pt + palette.accento), inset: (left: 0.8em, y: 0.3em),
    {
      set par(justify: false)
      for (k, p) in pezzi.enumerate() {
        let passo-successivo = k > 0 and p.at(0).at(0) == [] and p.at(0).at(1).func() == enum
        let note-lunghe = p.len() == 1 and p.at(0).at(0) == [Note] and u.at("note", default: ()).len() >= 3
        block(breakable: note-lunghe, sticky: k == 0, above: if k == 0 { 0pt } else if passo-successivo { 0.8em } else { 0.55em }, below: 0pt, griglia-scheda(p))
      }
    },
  )
}

#let livello(id) = if id.contains(".") { 4 } else { 3 }
#let sottocasi(id) = dati.uc.filter(u => u.id.starts-with(id + "."))
#let caso(id) = {
  let u = uc-di(id)
  let figura = if "diagramma" in u { diagramma(u.diagramma, [Diagramma di #u.id, #u.titolo]) }
  heading(level: livello(id), titolo-uc(id))
  scheda(u)
  figura
  for s in sottocasi(id) {
    heading(level: 4, titolo-uc(s.id))
    scheda(s)
  }
}

#for area in dati.area [
  == #area.titolo
  #marca(area.descrizione) La #figura-di(area.diagramma) mostra i casi d'uso dell'area.

  #diagramma(area.diagramma, [Diagramma dell'area «#area.titolo»])
  #for id in area.casi { caso(id) }
]

= Requisiti

== Convenzioni
Ogni requisito ha un codice RT-n: T è il tipo (F funzionale, Q di qualità, P prestazionale, V di vincolo) e n un numero progressivo per tipo. La classificazione segue le lezioni del corso [I1] e Glinz [I5]. I requisiti di vincolo si dividono in vincoli di prodotto (sezione 5.5) e vincoli di progetto (sezione 5.6).

#introduce[Un codice non si riusa e non si rinumera: i codici RF-60, RF-106, RF-150 e RQ-8 appartenevano a requisiti tolti durante la stesura. Un requisito aggiunto dopo la prima stesura prende il numero successivo all'ultimo assegnato. La priorità non fa parte del codice, e un requisito che cambia priorità conserva il proprio codice. Le priorità sono tre:]
- *O*, obbligatorio: è irrinunciabile per uno stakeholder [I1], perché il capitolato lo chiede come obbligatorio, perché lo fissa una decisione presa con il proponente di un verbale esterno [N6, N7], oppure perché senza di esso un requisito obbligatorio non funziona o non si può verificare;
- *D*, desiderabile: non è strettamente necessario ma porta un valore aggiunto riconoscibile [I1], ed è negoziabile in base all'avanzamento;
- *Z*, opzionale: è relativamente utile oppure negoziabile più avanti nel progetto [I1].

Un valore numerico o un formato che il capitolato non stabilisce è una proposta del gruppo: un requisito obbligatorio lo fissa solo quando senza quel valore il compito del capitolato non si potrebbe verificare, come il formato degli ingressi; le soglie di qualità e di prestazione restano desiderabili finché Zucchetti non le conferma, perché i requisiti obbligatori non si modificano in corso d'opera.

Ogni requisito esprime un solo comportamento o una sola proprietà, verificabile [I4], e ha un nome breve, che è anche il suo nome nelle specifiche di OpenSpec. Il rifiuto di un'operazione e il motivo indicato all'attore sono un solo comportamento. Chi fissa un requisito fissa anche come accertarne il soddisfacimento [I1].

#introduce[Per questo ogni requisito ha due attributi di verifica, secondo ISO/IEC/IEEE 29148 [I4]:]
- il criterio di verifica, cioè la situazione da provare e il risultato osservabile, scritto come la frase «quando…, …» che in OpenSpec diventa lo scenario con le clausole WHEN e THEN (#sez(<sez-openspec>));
- il metodo, uno dei quattro della norma: test, dimostrazione davanti al proponente, ispezione del prodotto o dei documenti, analisi di misure.

Il criterio è il caso con cui la consegna accetta il requisito: quando il testo prevede più casi, il criterio ne prova uno rappresentativo e i test della consegna provano anche gli altri. Nelle tabelle il criterio segue il testo del requisito. Sotto la priorità compaiono il metodo, per esteso, e la consegna: la sigla PoC del Proof of Concept, la sigla MVP del Minimum Viable Product oppure «successive». Sotto il codice compare la storia del requisito (#sez(<sez-evoluzione>)). Il Piano di Qualifica [I24] descrive i test e riporta le misure.

#introduce[Ogni requisito ha almeno una fonte, e ogni requisito obbligatorio ne ha almeno una nel capitolato o in una decisione del verbale esterno:]
- il capitolato, con il codice della #tab(<tab-capitolato>)\;
- la presentazione del capitolato, con il numero della diapositiva;
- una decisione del verbale esterno [N6, N7], con il suo codice (#sez(<sez-decisioni>));
- un'assunzione della #sez(<sez-assunzioni>), cioè un'interpretazione del gruppo, da confermare con il proponente quando dipende da lui, citata dai requisiti che cambiano se l'assunzione è smentita;
- un caso d'uso della sezione 4;
- una scelta interna del gruppo, accompagnata dal caso d'uso o dall'assunzione che la motiva.

// Le fonti si leggono sempre nello stesso ordine: compiti, vincoli e opzionali del capitolato,
// diapositive della presentazione, decisioni con il proponente, assunzioni, scelte interne, casi d'uso.
#let numeri(s) = s.matches(regex("\\d+")).map(m => int(m.text))
#let chiave-fonte(f) = {
  let n = if decisione(f) {
    let d = numeri(f)
    ((d.at(0) - 2026) * 10000 + d.at(1) * 100 + d.at(2), d.last())
  } else { numeri(f) }
  let categoria = if f.starts-with("C9:CO-") { 0 } else if f.starts-with("C9:CV-") { 1 } else if f.starts-with("C9:OP-") { 2 } else if f.starts-with("PR:") { 3 } else if decisione(f) { 4 } else if assunzione(f) { 5 } else if f == "interno" { 6 } else { 7 }
  categoria * 100000000 + n.at(0, default: 0) * 1000 + n.at(1, default: 0)
}
#let fonte(f) = if f.starts-with("C9:") [Capitolato C9, #f.slice(3)] else if f.starts-with("PR:") [Presentazione, diapositiva #f.slice(3)] else if decisione(f) [#f] else if f == "interno" [Interno] else if assunzione(f) [Assunzione #f] else [#f]
#let cella-fonti(r) = {
  set par(hanging-indent: 0.8em, spacing: 0.5em)
  r.fonti.sorted(key: chiave-fonte).map(f => par(fonte(f))).join()
}

#let progetto-di(r) = r.at("ambito", default: "") == "progetto"
#let sezioni-rf = (
  preparazione: "Preparazione",
  proposta: "Dai casi d’uso alla proposta",
  verifica: "Verifica del tracciamento",
  esiti: "Consultazione degli esiti",
  opzionali: "Formati aggiuntivi e requisiti opzionali",
)
#for r in requisiti {
  if tipo-di(r) == "F" { assert(r.at("sezione", default: "") in sezioni-rf, message: r.id + ": sezione mancante o sconosciuta") }
}
// Sotto il codice: l'incremento in cui il requisito è nato e quelli in cui è cambiato.
#let storia(r) = {
  let m = r.at("modificato", default: ())
  text(size: 7.5pt, fill: palette.tenue)[incr. #r.incremento#if m.len() > 0 [ \ mod. #m.map(str).join(", ")]]
}
#let sigle-consegna = (PoC: "PoC", MVP: "MVP", successive: "successive")
// Il criterio di verifica è la frase «quando …, …»: le clausole WHEN e THEN dello scenario in OpenSpec.
#let criterio(r) = [quando #marca(r.quando), #marca(r.allora).]
#let tabella-requisiti(t, didascalia, etichetta, progetto: false, sezione: none) = {
  // nome, testo e criterio nella stessa cella; priorità, metodo di verifica e consegna in un'altra
  let righe = requisiti.filter(r => tipo-di(r) == t and progetto-di(r) == progetto and (sezione == none or r.sezione == sezione)).map(r => (
    [#r.id \ #storia(r)],
    [*#marca(r.nome)* \ #marca(r.testo) \ #text(size: 8.5pt)[_Criterio:_ #criterio(r)]],
    [#r.priorita \ #text(size: 8.5pt)[#metodi-verifica.at(verifica-di(r)) \ #sigle-consegna.at(consegna-di(r))]],
    cella-fonti(r),
  ))
  [#figure(
    table(
      columns: (auto, 1fr, auto, 4.8cm, 0pt),
      align: (x, y) => if y == 0 or x == 2 { center + horizon } else { left + horizon },
      table.header([Codice], [Requisito], [Priorità \ metodo \ consegna], [Fonti], vuota),
      ..righe-unite(righe),
    ),
    caption: didascalia,
  ) #label(etichetta)]
}

== Requisiti funzionali
I requisiti funzionali descrivono i comportamenti del sistema verso gli attori. Sono raggruppati per area dei casi d'uso, con gli stessi titoli della sezione 4, più un gruppo per i formati aggiuntivi e i requisiti opzionali del capitolato. In ogni gruppo seguono l'ordine del codice.

#introduce[Gli esiti che il sistema assegna sono di due famiglie, definite dalle assunzioni A9 e A14:]
- per un caso d'uso del progetto: i cinque esiti finiti concordati con Zucchetti nella decisione VE-2026-11-26.2 [N7] («coperto», «parzialmente coperto», «non coperto», «incoerente», «non determinabile») e lo stato tecnico «non giudicato»;
- per un requisito del progetto sul codice: «implementato», «parzialmente implementato», «non conforme», «non implementato», «non determinabile», «non verificabile sul codice», «non giudicato».

«Non determinabile» è un esito del giudizio: il modello non riesce a stabilire la corrispondenza. «Non giudicato» (RF-66, RF-122) è armonizzato con i cinque esiti della decisione VE-2026-11-26.2 [N7] come stato tecnico di mancato giudizio, segnalato come avviso e non come discrepanza di copertura: il sistema non ha ottenuto un giudizio o una deduzione necessari, oppure errori di lettura hanno escluso dei file, e ne registra il motivo. In RF-42 e nell'assunzione A9 «non giudicato» ha precedenza sui cinque esiti di verifica così che un guasto tecnico non produca falsi esiti «non coperto» o «non implementato». Gli esiti di un caso d'uso nella verifica di un change sono gli stessi, ma valgono per quel change e non cambiano gli esiti correnti del progetto (assunzione A20).

Una verifica registrata è «interrotta» se lo sviluppatore l'ha fermata (RF-80), «incompleta» se il modello linguistico non ha risposto (RF-79) o il limite di consumo è stato raggiunto (RF-163), «completa» negli altri casi. I casi d'uso e i requisiti «non giudicati» per un giudizio respinto, per testi oltre il limite o per errori di lettura non rendono incompleta la verifica.

#for (chiave, titolo) in sezioni-rf [
  === #titolo
  #introduce[La #tab(label("tab-rf-" + chiave)) elenca i requisiti funzionali di quest'area.]

  #tabella-requisiti("F", [Requisiti funzionali: #lower(titolo)], "tab-rf-" + chiave, sezione: chiave)
]

== Requisiti di qualità
I requisiti di qualità stabiliscono proprietà misurabili del prodotto e sono elencati nella #tab(<tab-rq>). Ogni requisito indica in testa la caratteristica del modello di qualità di ISO/IEC 25010 [I6] a cui appartiene e la sua sottocaratteristica: idoneità funzionale, affidabilità, capacità di interazione, sicurezza, manutenibilità e flessibilità sono quelle usate qui. Le misure sui giudizi del modello linguistico si fanno sul progetto di prova, dove le discrepanze sono note per costruzione (decisione VE-2026-11-17.7); le soglie sono proposte del gruppo e restano desiderabili finché Zucchetti non le conferma (assunzione A18). Il Piano di Qualifica [I24] riporta queste soglie e le regole con cui si misurano i giudizi.

#tabella-requisiti("Q", [Requisiti di qualità], "tab-rq")

== Requisiti prestazionali
I requisiti prestazionali stabiliscono tempi e volumi e sono elencati nella #tab(<tab-rp>). Il capitolato non indica valori prestazionali: i valori di questa sezione sono proposte del gruppo (assunzioni A15 e A29), da confermare con Zucchetti. Il tempo di una verifica dipende soprattutto dal modello linguistico e dal servizio che lo ospita. Il progetto di prova ha almeno otto casi d'uso, dieci requisiti e cento righe di codice. I tempi si misurano sul progetto di prova, sulla macchina di riferimento descritta nel Piano di Qualifica [I24], come mediana di cinque esecuzioni, ciascuna senza giudizi registrati in precedenza; per RP-3 si registrano anche il modello e il servizio usati, e RP-4 si misura su una copia del progetto di prova ampliata fino ai volumi che indica.

#tabella-requisiti("P", [Requisiti prestazionali], "tab-rp")

== Vincoli di prodotto
I vincoli di prodotto, elencati nella #tab(<tab-rv>), vengono dai vincoli del capitolato, dalle esclusioni della #sez(<sez-fuori>) e dai formati concordati. Un vincolo stabilisce i mezzi con cui il sistema realizza le sue funzioni o i formati che accetta.

#tabella-requisiti("V", [Vincoli di prodotto], "tab-rv")

== Vincoli di progetto
I vincoli di progetto, elencati nella #tab(<tab-vp>), riguardano il modo di lavorare, i test, il materiale di prova e i prodotti da consegnare. Si verificano sul repository, sul progetto di prova, sui test e sulla documentazione. Le procedure che li attuano seguono le Norme di Progetto [N3]; il controllo del consumo dei modelli sarà un impegno del Piano di Progetto.

#tabella-requisiti("V", [Vincoli di progetto], "tab-vp", progetto: true)

== Riepilogo
#let gruppo-di(r) = if progetto-di(r) { "VP" } else { tipo-di(r) }
#let conta(t, p) = requisiti.filter(r => gruppo-di(r) == t and r.priorita == p).len()
#let conta-tipo(t) = requisiti.filter(r => gruppo-di(r) == t).len()
#let gruppi = (F: [Requisiti funzionali], Q: [Requisiti di qualità], P: [Requisiti prestazionali], V: [Vincoli di prodotto], VP: [Vincoli di progetto])
I requisiti obbligatori, tranne RV-28 che riguarda il Proof of Concept, definiscono il perimetro minimo del Minimum Viable Product. I desiderabili entrano nella quota da concordare con Zucchetti e gli opzionali restano fuori finché il proponente non li chiede. Il documento conta #dati.uc.len() casi d'uso, di cui #in-lettere(dati.uc.filter(u => u.id.contains(".")).len()) sottocasi, distribuiti in #in-lettere(dati.area.len()) aree, e #in-lettere(dati.attore.len()) attori. La #tab(<tab-riepilogo>) conta i requisiti per tipo e priorità.

#[
#show figure: set block(breakable: false)
#figure(
  table(
    columns: (1fr, auto, auto, auto, auto),
    align: (x, y) => if x == 0 or y == 0 { left + horizon } else { right + horizon },
    table.header([Tipo], [Obbligatori], [Desiderabili], [Opzionali], [Totale]),
    ..gruppi.keys().map(t => (gruppi.at(t), str(conta(t, "O")), str(conta(t, "D")), str(conta(t, "Z")), str(conta-tipo(t)))).flatten(),
    [*Totale*], [*#gruppi.keys().map(t => conta(t, "O")).sum()*], [*#gruppi.keys().map(t => conta(t, "D")).sum()*], [*#gruppi.keys().map(t => conta(t, "Z")).sum()*], [*#requisiti.len()*],
  ),
  caption: [Requisiti per tipo e priorità],
) <tab-riepilogo>
]

= Specifiche in OpenSpec <sez-openspec>
Il gruppo specifica SpecCheck con OpenSpec, lo strumento con cui Zucchetti governa le modifiche al codice e su cui SpecCheck si innesta [N6], e ne segue il flusso: proposta, specifiche, progettazione, compiti, applicazione e archiviazione. Questo documento resta la fonte dei requisiti. Le specifiche di OpenSpec nei repository del Proof of Concept e del Minimum Viable Product ne sono la forma operativa e si generano dai suoi dati, così ogni requisito ha un solo testo. Ogni repository contiene una copia di questo documento, e un suo test controlla che le specifiche coincidano con i requisiti della copia: quelli delle consegne fino alla sua, tranne quelli che un change toglie. `proposal.md` e `design.md` sono documenti di supporto alle specifiche, come li considera Zucchetti [I21], e seguono il modello formale dell'assunzione A35. Anche i vincoli di progetto, che non descrivono un comportamento del prodotto, stanno nelle specifiche, nella capacità `progetto`. OpenSpec consiglia di non scrivere specifiche per attività come la documentazione o i test [I19]; il gruppo se ne discosta perché così ogni impegno di una consegna ha un solo posto, un criterio di verifica e un test, oppure un motivo scritto, che lo tracciano.

== Struttura e flusso
#introduce[Gli elementi di OpenSpec corrispondono a quelli di questo documento:]
- una specifica principale per ogni capacità con requisiti consegnati, in `openspec/specs/<capacità>/spec.md`, con quei requisiti (#tab(<tab-capacita>));
- un change per ogni parte di una consegna, in `openspec/changes/<change>/`, con i requisiti che quella parte realizza (#tab(<tab-change>)). In `proposal.md` stanno la motivazione con le sue fonti, i casi d'uso da cui nasce il change e i requisiti aggiunti; in `design.md` le decisioni, ciascuna con le alternative considerate, la motivazione e i requisiti soddisfatti; in `tasks.md` i compiti, ciascuno con i requisiti che realizza; nelle specifiche delta i requisiti aggiunti, nella forma della #tab(<tab-forma>), o tolti\;
- l'applicazione di un change ne esegue i compiti: codice e test, che citano con i marcatori i requisiti che realizzano e provano (assunzione A12);
- un change applicato si archivia e le sue specifiche delta entrano nelle specifiche principali. Un requisito che cambia in questo documento cambia nelle specifiche con un nuovo change, che lo modifica. Un change del Minimum Viable Product toglie i vincoli sul Proof of Concept, e un requisito desiderabile che la sua consegna non realizza esce dalle specifiche con un change che lo toglie e passa alle consegne successive.

Il gruppo propone di riprendere le decisioni dei `design.md` nella Specifica Tecnica e di pianificare negli sprint i compiti dei `tasks.md`.

== Forma di un requisito
La #tab(<tab-forma>) mostra come gli attributi di un requisito, nella forma di ISO/IEC/IEEE 29148 [I4], passano in OpenSpec. OpenSpec chiede che il testo di ogni requisito contenga SHALL o MUST e lo vuole nella riga che segue il nome; le parole chiave restano in inglese anche nelle specifiche scritte in un'altra lingua [I19]. Qui la riga è il testo del requisito aperto da `SHALL:`, la parola chiave di RFC 2119 [I22]: nelle specifiche di una consegna ogni requisito è un impegno di quella consegna, mentre la priorità resta quella di questo documento. Le righe `Casi d'uso:` e `Tipo:` sono quelle che SpecCheck legge nei progetti verificati (RV-12): le specifiche di SpecCheck sono scritte nel formato che SpecCheck verifica, e a fine progetto SpecCheck può verificarle (RV-31). Gli altri attributi sono metadati nella forma di OpenSpec, `**Attributo**: valore`, che OpenSpec non conta nel testo del requisito.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([Attributo], [In questo documento], [In OpenSpec]),
    [Identificativo], [codice RT-n], [in testa al nome, dopo `### Requirement:`],
    [Nome], [nome breve], [resto del nome],
    [Enunciato], [testo], [riga che segue il nome, aperta da `SHALL:`],
    [Tipo], [lettera del codice], [riga `Tipo:`, con funzionale, qualità, prestazionale o vincolo],
    [Origine], [casi d'uso tra le fonti], [riga `Casi d'uso:`],
    [Motivazione], [fonti nel capitolato, nelle decisioni e nelle assunzioni], [metadato `**Fonti**:`],
    [Priorità], [O, D, Z], [metadato `**Priorità**:`],
    [Criterio di verifica], [frase «quando…, …»], [`#### Scenario:` con WHEN e THEN],
    [Metodo di verifica], [test, dimostrazione, ispezione, analisi], [metadato `**Verifica**:`],
    [Consegna], [PoC, MVP, successive], [change che lo aggiunge; metadato `**Consegna**:` con il change],
    [Parola chiave], [impegno della consegna], [`SHALL:` in testa all'enunciato],
  ),
  caption: [Attributi di un requisito in OpenSpec],
) <tab-forma>

#let tipi-openspec = (F: "funzionale", Q: "qualità", P: "prestazionale", V: "vincolo")
#let forma-openspec(r) = {
  let casi = r.fonti.filter(f => codici-uc.contains(f))
  let altre = r.fonti.filter(f => not codici-uc.contains(f)).sorted(key: chiave-fonte)
  let righe = ("### Requirement: " + r.id + " " + r.nome, "", "SHALL: " + r.testo, "")
  if casi.len() > 0 { righe.push("Casi d'uso: " + casi.join(", ")) }
  righe += (
    "Tipo: " + tipi-openspec.at(tipo-di(r)),
    "**Priorità**: " + lower(nomi-priorita.at(r.priorita)),
    "**Fonti**: " + if altre.len() > 0 { altre.join(", ") } else { "solo i casi d'uso" },
    "**Verifica**: " + metodi-verifica.at(verifica-di(r)),
    "**Consegna**: " + consegna-di(r) + if "change" in r { " (" + r.change + ")" } else { "" },
    "",
    "#### Scenario: " + r.nome,
    "",
    "- **WHEN** " + r.quando,
    "- **THEN** " + r.allora,
  )
  block(breakable: true, raw(righe.join("\n").replace("’", "'"), block: true, lang: "markdown"))
}
#introduce[Il requisito RF-146, per esempio, nella specifica `verifica-change` diventa:]
#forma-openspec(requisiti.find(r => r.id == "RF-146"))

== Capacità
La #tab(<tab-capacita>) elenca le capacità con i loro requisiti e i casi d'uso che questi citano tra le fonti. Una capacità senza casi d'uso raccoglie vincoli che non nascono da un caso d'uso.

#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, 4.4cm, 0pt),
    table.header([Capacità], [Descrizione e casi d'uso], [Requisiti], vuota),
    ..righe-unite(os-capacita.map(c => (
      raw(c.id),
      [#marca(c.descrizione)#if casi-di-capacita(c).len() > 0 [ Casi d'uso: #casi-di-capacita(c).join(", ").]],
      text(size: 8.5pt, requisiti.filter(r => r.capacita == c.id).map(r => r.id).join(", ")),
    ))),
  ),
  caption: [Capacità di OpenSpec e requisiti],
) <tab-capacita>
]

== Change e consegne
La #tab(<tab-change>) elenca i change di ogni consegna, nell'ordine in cui si applicano, con la motivazione che apre il loro `proposal.md` e i requisiti che realizzano. I requisiti senza change restano alle consegne successive (#sez(<sez-tracciamento-consegne>)).

#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, 5cm),
    table.header([Consegna], [Change e motivazione], [Requisiti]),
    // righe lunghe: possono dividersi tra due pagine
    ..os-change.map(c => (
      c.consegna,
      [#raw(c.id) \ *#marca(c.titolo).* #marca(c.perche)#if c.casi.len() > 0 [ Casi d'uso da cui nasce: #c.casi.join(", ").]#if "rimuove" in c [ Toglie dalle specifiche: #c.rimuove.join(", ").]#if "completa" in c [ Completa nei casi nuovi i requisiti del Proof of Concept #c.completa.join(", ").]],
      text(size: 8.5pt, requisiti.filter(r => r.at("change", default: "") == c.id).map(r => r.id).join(", ")),
    )).flatten(),
  ),
  caption: [Change di OpenSpec e requisiti che realizzano],
) <tab-change>
]

= Tracciamento
Le tabelle di questa sezione derivano dalle fonti dichiarate nella sezione 5 e dalle consegne della #sez(<sez-openspec>). La #tab(<tab-fonti>) va da ogni fonte ai requisiti che la citano, la #tab(<tab-uc>) da ogni caso d'uso ai requisiti che ne derivano, la #tab(<tab-consegne-req>) dalle consegne ai requisiti.

== Dalle fonti ai requisiti
#let per-fonte(f) = requisiti.filter(r => r.fonti.contains(f)).map(r => r.id)
#for c in codici-capitolato { assert(per-fonte("C9:" + c).len() > 0, message: "fonte del capitolato scoperta: " + c) }

Ogni fonte del capitolato ha almeno un requisito che la copre. Le diapositive della presentazione, le decisioni del verbale esterno e le assunzioni completano le fonti.

#let altre-fonti = requisiti.map(r => r.fonti).flatten().dedup().filter(f => not codici-uc.contains(f) and not f.starts-with("C9:")).sorted(key: chiave-fonte)
#[
#set table.cell(breakable: true)
#figure(
  table(
    columns: (auto, 1fr, 0pt),
    table.header([Fonte], [Requisiti], vuota),
    ..righe-unite(codici-capitolato.map(c => ([Capitolato C9, #c], per-fonte("C9:" + c).join(", "))) + altre-fonti.map(f => (fonte(f), per-fonte(f).join(", ")))),
  ),
  caption: [Tracciamento dalle fonti ai requisiti],
) <tab-fonti>
]

== Dai casi d’uso ai requisiti
Ogni caso d'uso è citato da almeno un requisito. La direzione opposta si legge nella colonna Fonti delle tabelle dei requisiti.

#[
#figure(
  table(
    columns: (5.6cm, 1fr, 0pt),
    table.header([Caso d'uso], [Requisiti], vuota),
    ..righe-unite(dati.uc.map(u => (titolo-uc(u.id), per-uc.at(u.id).join(", ")))),
  ),
  caption: [Tracciamento dai casi d'uso ai requisiti],
) <tab-uc>
]

== Dai requisiti alle consegne <sez-tracciamento-consegne>
Ogni requisito obbligatorio è nel Proof of Concept o nel Minimum Viable Product, e i requisiti opzionali restano alle consegne successive. La #tab(<tab-consegne-req>) conta i requisiti per consegna e priorità; i requisiti di ogni change sono nella #tab(<tab-change>).

#[
#show figure: set block(breakable: false)
#figure(
  table(
    columns: (1fr, auto, auto, auto, auto),
    align: (x, y) => if x == 0 or y == 0 { left + horizon } else { right + horizon },
    table.header([Consegna], [Obbligatori], [Desiderabili], [Opzionali], [Totale]),
    ..("PoC", "MVP", "successive").map(c => (if c == "successive" [Consegne successive] else { nomi-consegna.at(c) }, str(n-consegna(c, p: "O")), str(n-consegna(c, p: "D")), str(n-consegna(c, p: "Z")), str(n-consegna(c)))).flatten(),
    [*Totale*], [*#n-consegna(none, p: "O")*], [*#n-consegna(none, p: "D")*], [*#n-consegna(none, p: "Z")*], [*#requisiti.len()*],
  ),
  caption: [Requisiti per consegna e priorità],
) <tab-consegne-req>
]

Restano alle consegne successive: #requisiti.filter(r => consegna-di(r) == "successive").map(r => r.id).join(", ").
