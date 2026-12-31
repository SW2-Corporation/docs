#import "/modello/documento.typ": documento
#import "/modello/comuni.typ": g, rif-doc, rif-web

#show: documento.with(
  titolo: "Norme di Progetto",
  sottotitolo: "Processi, procedure, strumenti e metriche del gruppo",
  uso: "interno",
  destinatari: ("Membri del gruppo SW2 Corporation",),
  registro: csv("norme-di-progetto.registro.csv"),
)

= Introduzione

== Scopo del documento
Questo documento fissa il modo di lavorare del gruppo SW2 Corporation. Descrive i processi che il gruppo svolge, le attività di ogni processo, le procedure da seguire passo per passo, gli strumenti da usare e le metriche con cui il gruppo si misura.

Le norme sono esecutive: dicono cosa fare, quando e come, senza lasciare spazio all'arbitrio. Ogni altro documento del gruppo le cita come riferimento normativo.

Le norme si scrivono prima di svolgere un'attività. Il documento cresce quindi nel tempo: la sezione di un'attività non ancora normata dice entro quando lo sarà.

== Scopo del prodotto
Il prodotto è SpecCheck, oggetto del capitolato C9 proposto da Zucchetti S.p.A. È un'estensione di #g("OpenCode") che fa due controlli: che i #g("casi d'uso") siano riportati correttamente nelle specifiche dei requisiti, scritte con #g("OpenSpec"), e che il codice realizzi i requisiti.

== Glossario
I termini con un significato specifico per il progetto stanno nel glossario del gruppo, pubblicato sul sito della documentazione. Nei documenti ogni termine del glossario porta il pedice G alla prima occorrenza. I titoli non marcano termini.

== Riferimenti

=== Riferimenti normativi
- #rif-web("Regolamento del progetto didattico di Ingegneria del Software 2026/27 (PD1)", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf", "2026-10-18").
- #rif-web("Capitolato C9: SpecCheck – Sviluppo di Skills per OpenCode per la verifica della tracciabilità end-to-end da casi d'uso a requisiti e codice sorgente", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf", "2026-11-25").
- #rif-doc("Dichiarazione degli impegni", "2.0.0"), con le regole di rotazione dei ruoli.
- #rif-doc("Verbale interno 2026-10-16", "1.0.0"), con le decisioni sul modo di lavorare del gruppo.
- #rif-doc("Verbale interno 2026-11-02", "1.0.0"), con le decisioni sulle procedure operative.
- #rif-doc("Verbale esterno 2026-11-17", "1.0.1"), con le decisioni sull'estensione di OpenCode, sul formato dei casi d'uso letti da SpecCheck, sui modelli LLM, sull'avvio dello sviluppo e sulla cadenza degli incontri (VE-2026-11-17.2, VE-2026-11-17.3, VE-2026-11-17.5, VE-2026-11-17.6, VE-2026-11-17.8).
- #rif-doc("Verbale esterno 2026-11-26", "1.0.0"), con la decisione sui formalismi tra casi d'uso e progettazione (VE-2026-11-26.5).
- #rif-doc("Verbale interno 2026-12-01", "1.0.0"), con le decisioni sulla corrispondenza privata, sulle issue in corso alla chiusura dello sprint, sulla versione dei documenti nelle pull request, sull'approvazione dei verbali esterni, sul repository privato lavoro, su chi scrive le modifiche alle norme, sul Glossario e sulle parti superate delle norme, di normare l'analisi dei requisiti, la progettazione, l'analisi dei rischi e la gestione dei problemi, apertura e chiusura dello sprint, gli incontri di avanzamento e la candidatura alle revisioni, di rinviare le norme su test, validazione, versione e rilascio del prodotto e di riportare gli strumenti del modello dei casi d'uso e i modelli LLM (VI-2026-12-01.1, VI-2026-12-01.2, VI-2026-12-01.3, VI-2026-12-01.4, VI-2026-12-01.5, VI-2026-12-01.6, VI-2026-12-01.8, VI-2026-12-01.9, VI-2026-12-01.10, VI-2026-12-01.11, VI-2026-12-01.13, VI-2026-12-01.14, VI-2026-12-01.18, VI-2026-12-01.19, VI-2026-12-01.20).
- #rif-doc("Verbale interno 2026-12-11", "1.0.0"), con le decisioni sull'uso dell'IA generativa, sullo stato delle decisioni di progettazione e sul Piano di Qualifica (VI-2026-12-11.1, VI-2026-12-11.3, VI-2026-12-11.4).
- #rif-doc("Verbale interno 2026-12-29", "1.0.0"), con le decisioni sui cicli di miglioramento e sui ruoli operativi assunti per singola issue (VI-2026-12-29.2, VI-2026-12-29.4).

=== Riferimenti informativi
- ISO/IEC 12207:1995, Information technology, Software life cycle processes: la tassonomia dei processi usata in questo documento.
- #rif-web("Capitolati d'appalto 2026/27", "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/Capitolati.html", "2026-10-18").
- #rif-web("K. Schwaber, J. Sutherland, The Scrum Guide, novembre 2020", "https://scrumguides.org/scrum-guide.html", "2026-10-20").
- #rif-web("Processi di ciclo di vita, lezione T02 di Ingegneria del Software 2026/27", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf", "2026-11-15").
- #rif-web("Gestione di progetto, lezione T04 di Ingegneria del Software 2026/27", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf", "2026-11-15").
- #rif-web("Progettazione software, lezione T06 di Ingegneria del Software 2026/27", "https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T06.pdf", "2026-12-02").
- #rif-web("OpenCode, Plugins", "https://opencode.ai/docs/build/plugins/", "2026-11-23").
- #rif-web("OpenSpec, Documentation", "https://openspec.dev/docs/", "2026-11-23").
- #rif-web("Object Management Group, Unified Modeling Language, versione 2.5.1, dicembre 2017", "https://www.omg.org/spec/UML/2.5.1/", "2026-12-02").
- #rif-web("M. Nygard, Documenting Architecture Decisions, novembre 2011", "https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions", "2026-12-02").
- #rif-web("Mermaid, Class diagrams", "https://mermaid.js.org/syntax/classDiagram.html", "2026-12-02").
- #rif-web("Mermaid, Sequence diagrams", "https://mermaid.js.org/syntax/sequenceDiagram.html", "2026-12-02").

== Struttura del documento
I processi seguono la tassonomia di ISO/IEC 12207:1995, adattata al progetto. Un processo è un insieme di attività, mai un documento o un prodotto. Ogni processo ha:
- uno scopo;
- le aspettative, cioè i risultati che il gruppo si attende;
- le attività, ognuna con quando si svolge, ingressi e uscite;
- le procedure numerate passo per passo;
- gli strumenti, con il modo d'uso;
- le metriche, con codice e definizione.

Le definizioni delle metriche stanno nell'ultima sezione. Le soglie stanno solo in `dati/gruppo.toml`, le misure nel Piano di Qualifica.

= Processi primari

== Fornitura

=== Scopo e aspettative
Il processo di fornitura regola i rapporti del gruppo con il proponente, Zucchetti S.p.A., e con il committente, dall'aggiudicazione alla consegna del prodotto. Il gruppo si aspetta incontri regolari con il proponente (VE-2026-11-17.6), verbali esterni approvati dal proponente e candidature complete alle revisioni di avanzamento, entro le date di `dati/pianificazione.toml`.

=== Incontri esplorativi con i proponenti
Quando: tra la scelta della rosa e la scelta del capitolato. Ingressi: il capitolato e le domande del gruppo. Uscite: il verbale esterno approvato dal proponente.

Procedura:
+ Il Responsabile scrive al proponente dalla casella del gruppo e propone tre date. L'oggetto indica il gruppo e il capitolato.
+ La coppia assegnata al capitolato prepara agenda e domande, in ordine di valore. Le domande riguardano il perimetro dell'MVP, le tecnologie imposte, i dati disponibili, i criteri di accettazione, la cadenza degli incontri e l'uso futuro del prodotto.
+ All'incontro un membro fa da portavoce e un altro da redattore.
+ Entro 48 ore il redattore scrive il verbale esterno, secondo la procedura dei verbali.
+ Il Responsabile manda il verbale al proponente dalla casella del gruppo e chiede l'approvazione. Per registrare l'approvazione e salvare la copia firmata vale la procedura Approvazione di un verbale esterno.

Strumenti: casella email del gruppo, piattaforma video scelta dal proponente, repository della documentazione. Metriche: MPC-01.

=== Candidatura
Quando: dal 2026-10-19 al 2026-10-30. Ingressi: i capitolati, i verbali degli incontri, il regolamento. Uscite: Valutazione dei capitolati, Dichiarazione degli impegni, Lettera di Presentazione, tutti pubblicati sul sito.

Procedura:
+ Gli Analisti scrivono la Valutazione dei capitolati: tutti i capitolati, i criteri, il confronto e la scelta motivata.
+ Il Responsabile scrive la Dichiarazione degli impegni: ore per membro e ruolo, regole di rotazione, costo e data di consegna.
+ I Verificatori verificano i due documenti. Chi ha scritto un documento non lo verifica.
+ Il Responsabile approva i due documenti con la riga di approvazione nel registro.
+ Il Responsabile scrive la Lettera di Presentazione, che elenca i prodotti consegnati con i link.
+ Il gruppo controlla il sito: lettera in cima, verbali dal più recente, interni separati dagli esterni, nessuna bozza.
+ Il Responsabile invia la candidatura dalla casella del gruppo, con i soli link e nessun allegato, la mattina del 2026-10-30.

Strumenti: repository della documentazione, sito, casella email del gruppo. Metriche: MPC-03, MPC-05.

=== Incontri di avanzamento con il proponente
Quando: dopo l'aggiudicazione, almeno prima di chiudere l'Analisi dei Requisiti, il #g("PoC") e l'MVP (VE-2026-11-17.6). Il Responsabile registra ogni incontro come attività in `dati/pianificazione.toml`, prima della candidatura alla revisione che chiude il prodotto. Ingressi: lo stato dei prodotti da chiudere, le domande aperte, i verbali esterni precedenti. Uscite: il verbale esterno approvato dal proponente e le issue delle azioni.

Tra un incontro e l'altro il gruppo si allinea con il proponente via email, dalla casella del gruppo. Una risposta che cambia requisiti o decisioni si porta all'incontro successivo, perché entri in un verbale esterno.

Procedura:
+ Il Responsabile apre una issue per l'incontro e scrive al proponente dalla casella del gruppo per fissare la data, con un anticipo ragionevole sulla fine dell'attività pianificata.
+ Gli Analisti e chi lavora al prodotto da chiudere preparano ordine del giorno e domande, in ordine di valore, nel repository `lavoro`. L'ordine del giorno dice cosa il gruppo mostra e quali decisioni chiede.
+ Il giorno prima il Responsabile manda l'ordine del giorno al proponente dalla casella del gruppo.
+ All'incontro il Responsabile fa da portavoce. Il redattore è un altro membro, scelto come per le riunioni interne.
+ Entro 48 ore il redattore scrive il verbale esterno, secondo la procedura dei verbali.
+ Il Responsabile manda il verbale al proponente dalla casella del gruppo e chiede l'approvazione. Per registrare l'approvazione e salvare la copia firmata vale la procedura Approvazione di un verbale esterno.

Strumenti: casella email del gruppo, piattaforma video scelta dal proponente, repository della documentazione e repository `lavoro`. Metriche: MPC-01, MPC-04.

=== Candidatura alle revisioni di avanzamento
Quando: per la #g("RTB") e per la #g("PB"), alle date di `dati/pianificazione.toml`, solo se i prodotti soddisfano le attese della revisione. Ingressi: i prodotti della revisione. Uscite: la Lettera di Presentazione, la candidatura inviata, l'esito del semaforo e del colloquio.

Il regolamento divide ogni revisione in due parti. Prima il prof. Cardin vaglia i prodotti e dà un esito «a semaforo». Solo con il semaforo verde segue il colloquio con il prof. Vardanega.

I prodotti della revisione sono:
- per la RTB: Analisi dei Requisiti, Piano di Progetto, Piano di Qualifica, Norme di Progetto, Glossario, verbali, e il PoC nel repository `speccheck`, con le decisioni di progettazione che ne motivano le tecnologie;
- per la PB: gli stessi documenti aggiornati, la Specifica Tecnica, il Manuale Utente e l'MVP nel repository `speccheck`. Tra il semaforo e il colloquio il proponente valuta l'MVP in un incontro di avanzamento.

Procedura:
+ Il Responsabile mette la candidatura all'ordine del giorno dell'ultima riunione prima della data pianificata. Il gruppo controlla i prodotti uno per uno e decide a verbale se candidarsi o rinviare. Se rinvia, la data prevista della milestone in `dati/pianificazione.toml` non cambia: lo scostamento resta visibile nel cruscotto.
+ Il Responsabile approva ogni documento con registro della revisione, con la riga di approvazione nel registro.
+ Il Responsabile scrive la Lettera di Presentazione in un branch dedicato. La lettera elenca i prodotti consegnati, con versione e link, e descrive in breve lo stato di avanzamento. Un Verificatore la verifica e la integra.
+ Il gruppo controlla il sito: lettera in cima, documenti della revisione approvati con la versione indicata nella lettera, nessuna bozza. Controlla anche che il repository `speccheck` sia pubblico.
+ Il Responsabile invia la candidatura ai docenti dalla casella del gruppo, con il link al sito e nessun allegato. Nella issue scrive la riga che fa da evidenza dell'email. In `dati/pianificazione.toml` scrive la `data_effettiva` della milestone della candidatura.
+ Alla risposta del prof. Cardin il Responsabile avvisa il gruppo su Telegram in giornata e scrive la `data_effettiva` della milestone del semaforo. Per ogni correzione richiesta apre una issue, con la richiesta scritta con parole proprie, un assegnatario e una scadenza prima del colloquio. La riunione successiva conferma le issue a verbale.
+ Con il semaforo verde il Responsabile concorda la data del colloquio dalla casella del gruppo. La data prevista della milestone non cambia: a colloquio svolto il Responsabile ne scrive la `data_effettiva`. Le correzioni entrano nei documenti prima del colloquio, con una nuova versione e la riga di approvazione.
+ Dopo il colloquio la riunione successiva registra l'esito e apre un'azione per ogni correzione richiesta.

Strumenti: repository della documentazione, sito, casella email del gruppo, Telegram. Metriche: MPC-05.

== Sviluppo

=== Scopo e aspettative
Il processo di sviluppo produce il software del capitolato: prima il PoC, poi l'MVP. Dal 2026-11-17 il gruppo sviluppa il PoC in parallelo all'Analisi dei Requisiti (VE-2026-11-17.8). Il gruppo si aspetta tecnologie motivate e dimostrate dal PoC, e codice tipizzato, provato da test automatici e integrato su `main` solo dopo una verifica indipendente.

Il gruppo norma ogni attività prima di avviarla.

=== Analisi dei requisiti
Quando: prima della RTB e poi prima della PB, nei periodi di `dati/pianificazione.toml`. Ingressi: il capitolato e la sua presentazione, i verbali degli incontri con il proponente, gli esiti delle prove del PoC. Uscite: l'Analisi dei Requisiti, con casi d'uso, requisiti e tracciamento.

L'Analisi dei Requisiti è un documento tecnico esterno con registro. Dopo l'introduzione (che può includere l'evoluzione del documento) ha queste sezioni, in quest'ordine:
- descrizione generale: obiettivi e funzioni del prodotto, utenti, piattaforma di esecuzione, vincoli generali, fonti del capitolato con i loro codici, decisioni con il proponente, perimetro delle consegne, assunzioni da confermare con il proponente e ciò che resta fuori ambito;
- attori;
- casi d'uso, preceduti dalle relative convenzioni e raggruppati per area;
- requisiti, preceduti dalle relative convenzioni e divisi per tipo, con eventuali formati aggiuntivi e un riepilogo per tipo e priorità;
- specifiche in OpenSpec (quando il prodotto si integra con OpenSpec): struttura e flusso, forma di un requisito, capacità, change e consegne;
- tracciamento.

Regole dei casi d'uso:
- Un caso d'uso segue la notazione UML 2 e descrive gli scenari in cui un attore raggiunge un obiettivo. Ha il codice UCn, con n progressivo. Un sottocaso, legato al caso base da un'inclusione, un'estensione o una generalizzazione, ha il codice UCn.m. Un codice non si riusa e non si rinumera.
- Ogni caso d'uso ha una scheda con queste righe, in quest'ordine: priorità, attore o attori primari, attori secondari, precondizioni, postcondizioni, evento scatenante, scenario principale, scenari alternativi, scenari di errore, note, relazioni, diagramma e requisiti che ne derivano. Le righe attori secondari, scenari alternativi, scenari di errore, note e relazioni si omettono quando non hanno contenuto. La riga diagramma segue le regole dei diagrammi.
- I passi dello scenario principale sono numerati. Uno scenario alternativo o di errore prende il numero del passo da cui parte e una lettera, per esempio 3a, e riporta solo i passi che cambiano. La lettera è unica nel caso d'uso, tra scenari alternativi e di errore. L'asterisco indica uno scenario che può partire da qualunque passo.
- Uno scenario alternativo arriva alle postcondizioni dello scenario principale. Uno scenario che termina senza raggiungerle, per un errore o una rinuncia, è uno scenario di errore. Un'estensione segue la regola degli scenari alternativi, quindi non modella un errore. Se l'errore nasce in un caso incluso, lo scenario di errore cita il caso e i suoi scenari che lo rappresentano.
- La priorità di un caso d'uso è la più alta tra quelle dei requisiti che ne derivano. Un caso incluso non ha un attore primario proprio (lo esegue il caso base); un'estensione o una specializzazione che non interagisce con un attore primario eredita gli attori primari dei casi base e li riporta nella riga Attori primari. Gli attori secondari di un caso d'uso comprendono quelli dei casi che include.

Regole dei diagrammi:
- Ogni area ha un diagramma con i suoi casi d'uso di primo livello. Un caso di primo livello con inclusioni ha un diagramma che le mostra, dopo la sua scheda, e la riga diagramma della scheda lo richiama. La scheda di un sottocaso rimanda al diagramma del suo caso di primo livello. Un caso di primo livello senza inclusioni compare solo nel diagramma della sua area, e la sua scheda non ha la riga diagramma.
- Un attore primario è collegato solo ai casi d'uso che avvia. Un attore secondario è collegato al caso d'uso in cui il sistema lo interpella oppure, se il diagramma non mostra quel caso, al caso che lo include.
- La freccia «extend» non riporta né il punto di estensione né la condizione, che stanno nelle relazioni della scheda.
- I diagrammi si disegnano con draw.io (salvandone il sorgente `.drawio` ed esportando il diagramma in formato `.svg` incluso dal sorgente Typst nella cartella dedicata accanto al documento), oppure direttamente in Typst nel sorgente del documento. Ogni strumento o pacchetto Typst usato per i diagrammi entra prima nella tabella degli strumenti, con la sua versione.

Regole dei requisiti:
- Il codice di un requisito è la lettera R, la lettera del tipo, un trattino e un numero progressivo per tipo, per esempio RF-12. I tipi sono F funzionale, Q di qualità, P prestazionale e V di vincolo. I requisiti di vincolo si dividono in vincoli di prodotto e vincoli di progetto. Un codice non si riusa e non si rinumera, e non contiene la priorità.
- Le priorità sono tre, con la loro sigla. Obbligatorio (O): il capitolato o una decisione presa con il proponente lo chiede come obbligatorio, oppure senza di esso un altro requisito obbligatorio non funziona o non si può verificare. Desiderabile (D): porta un valore aggiunto riconoscibile ed è negoziabile in base all'avanzamento. Opzionale (Z): non è atteso e dà valore in più al prodotto.
- Ogni requisito esprime un solo comportamento o una sola proprietà, ha un nome breve e un criterio di verifica osservabile (nella forma «quando…, …») ed è accertato con uno dei quattro metodi ISO/IEC/IEEE 29148: test, dimostrazione, ispezione o analisi.
- Ogni requisito ha almeno una fonte: una fonte del capitolato con il suo codice, una diapositiva della presentazione, una decisione di un verbale, un'assunzione, un caso d'uso oppure una scelta interna motivata. Un requisito obbligatorio ha almeno una fonte nel capitolato o in una decisione presa con il proponente.

Il tracciamento ha due tabelle principali, ricavate dalle fonti dei requisiti: dalle fonti ai requisiti e dai casi d'uso ai requisiti, e può aggiungere il riepilogo dai requisiti alle consegne. Ogni fonte del capitolato ha almeno un requisito, ogni assunzione è citata da almeno un requisito e ogni caso d'uso è fonte di almeno un requisito.

Procedura:
+ L'Analista apre la issue e il branch `documento/analisi-requisiti` (o `documento/analisi-requisiti-argomento` per modifiche mirate).
+ L'Analista scrive casi d'uso e requisiti con queste regole. Un'assunzione resta tale finché il proponente non la conferma in un verbale esterno: da allora la decisione del verbale la sostituisce come fonte dei requisiti collegati. Se il proponente la smentisce, l'Analista corregge i requisiti che la citano.
+ L'Analista prepara le domande aperte per il proponente. Il Responsabile le invia dalla casella del gruppo, oppure il gruppo le pone all'incontro che precede la chiusura dell'Analisi dei Requisiti (VE-2026-11-17.6).
+ L'Analista segue la procedura per scrivere un documento con registro. Il verificatore controlla anche le fonti di ogni requisito e la completezza delle tabelle del tracciamento.

Strumenti: Typst con il modello del gruppo, draw.io, repository della documentazione. Metriche: MPC-03.

=== Progettazione
Quando: prima del codice che introduce o cambia una tecnologia, una libreria, un modello #g("LLM"), un componente, un'interfaccia tra componenti o verso l'esterno, oppure un formato di file che SpecCheck legge o scrive. Non la richiedono le modifiche interne a un componente né le prove di una scelta. Ingressi: i requisiti e il perimetro del PoC dell'Analisi dei Requisiti, le decisioni dei verbali, le prove del PoC. Uscite: le decisioni di progettazione verificate, nel repository del prodotto.

Per il regolamento il PoC è una baseline tecnologica e non architetturale: la sua architettura non vincola quella dell'MVP. Nel periodo della RTB la progettazione motiva prima ogni tecnologia, framework, libreria e modello LLM del PoC, poi descrive l'architettura del PoC, limitata a come le tecnologie lavorano insieme.

Ogni decisione di progettazione è un file `decisioni/nn-titolo.md` del repository del prodotto, dove nn è un numero progressivo di due cifre che non si riusa. Segue il formato #g("Architecture Decision Record") (ADR) di M. Nygard, con in più le alternative e le fonti. Qui «decisione» indica una decisione di progettazione; quelle prese in riunione sono le decisioni dei verbali.

Il file inizia con numero e titolo e ha queste sezioni, in ordine:
- Stato: "proposta", "accettata" con la data, oppure "sostituita" con il numero della nuova decisione;
- Contesto: il problema, i requisiti con la versione dell'Analisi dei Requisiti, le decisioni dei verbali e i criteri di confronto;
- Decisione: la scelta, se riusa un prodotto esistente o lo costruisce, e la versione provata di ogni tecnologia;
- Alternative: le opzioni confrontate e il motivo per cui ogni opzione non scelta è scartata;
- Conseguenze: i vincoli sull'architettura, i limiti e i rischi, cosa cambia nel codice e nei test;
- Fonti: le prove del PoC, con il link e il comando che le ripete, e la documentazione tecnica consultata. I riferimenti web hanno la data di ultimo accesso.

Regole:
- Una scelta non imposta confronta in una tabella almeno due opzioni che risolvono lo stesso problema, compresa quella scelta, con gli stessi criteri. I criteri vengono dai requisiti, anche non funzionali, e dai vincoli di progetto.
- La conoscenza che il gruppo ha già di una tecnologia conta come vincolo di progetto, ma non basta da sola a motivare una scelta.
- Una tecnologia imposta dal capitolato o da una decisione dei verbali esterni ha comunque la sua decisione. Il contesto cita il vincolo e le alternative dicono quali opzioni esclude.
- Una scelta di tecnologia si accetta solo con una prova nel PoC che ne mostra adeguatezza e interoperabilità. Per una tecnologia già su `main` è un test o un esempio. Per una nuova è una pull request di prova, con il resoconto nella descrizione, che non si integra prima dell'accettazione.
- La pull request del codice che dipende da una scelta, comprese le dipendenze nuove, cita la decisione accettata.
- La versione in uso è quella della tabella degli strumenti. Serve una decisione nuova solo per cambiare tecnologia o versione principale.
- Una decisione non contraddice le decisioni dei verbali: per cambiarne una serve prima una nuova decisione dei verbali.
- Una decisione accettata cambia solo per errori di scrittura o per diventare "sostituita", quando una decisione nuova cambia la scelta.
- Una decisione può coprire più tecnologie legate tra loro. L'architettura del PoC sta invece in una sola decisione, che cita il perimetro dell'Analisi dei Requisiti e contiene solo i componenti che servono ai suoi casi d'uso.

Notazione dei diagrammi:
- Strumento: Mermaid, nei blocchi `mermaid` della decisione, perché GitHub lo mostra nei file Markdown e i diagrammi restano testo, confrontabile nelle pull request. È uno strumento della documentazione: il formato dei diagrammi che SpecCheck legge si sceglie con una decisione propria. Per i casi d'uso letti da SpecCheck il formato è Mermaid, in file Markdown scritti secondo `modello-casi-d-uso/modello.md` del repository del prodotto (VE-2026-11-17.3, VI-2026-12-01.14).
- Tipi: i diagrammi seguono UML 2.5.1. Nel periodo della RTB se ne usano due: il diagramma dei componenti per la struttura, scritto come diagramma delle classi di Mermaid, e il diagramma di sequenza per le interazioni.
- Struttura: ogni componente del PoC è una classe `<<component>>` senza attributi né operazioni. OpenCode, la CLI di OpenSpec e i modelli LLM sono classi `<<interface>>` con le sole operazioni che il PoC usa. Le relazioni sono solo dipendenze «use» e realizzazioni. Il `namespace` di Mermaid non si usa.
- Sequenza: lo scenario principale di un caso d'uso del perimetro, tra attori, componenti e sistemi esterni. Un messaggio sincrono si scrive `->>`, la risposta `-->>`, un messaggio asincrono `-)`.
- Esclusi: Use Case Maps e Robustness Diagram (VE-2026-11-26.5), finché una decisione dei verbali non li adotta.
- Controllo: il Progettista esegue questo comando dalla radice del clone, con le versioni della tabella degli strumenti. La cartella `../diagrammi/` sta fuori dal repository e va creata prima.
  ```sh
  npx -y -p @mermaid-js/mermaid-cli@12.2.0 -p mermaid@12.3.0 \
    mmdc -i decisioni/nn-titolo.md -o ../diagrammi/nn-titolo.md
  ```
  Il comando trova solo gli errori di sintassi: il verificatore lo ripete e guarda le immagini.

Procedura:
+ Chi ha bisogno di una decisione apre la issue nel repository del prodotto, con il problema, i requisiti coinvolti e il ruolo di Progettista, assunto da chi prende la issue.
+ Il Progettista scrive nella issue i criteri di confronto. Se una scelta di tecnologia non ha ancora una prova, apre la issue della prova con il ruolo di Programmatore.
+ Il Progettista scrive la decisione nel branch `progettazione/argomento`, con lo stato "proposta". Apre la pull request e chiede la verifica a un membro diverso da sé, che assume il ruolo di Verificatore e usa la lista di controllo dei prodotti di progettazione.
+ A esito positivo il Progettista porta lo stato ad "accettata", con la data. Se il numero è già usato su `main`, lo cambia con il successivo al più alto. Il verificatore controlla la modifica e integra la pull request.

Scadenze:
- Entro il 2026-12-09, la fine prevista del PoC, le scelte fatte prima di questa norma hanno la loro decisione, anche in una sola pull request.
- Prima della candidatura alla RTB il Progettista controlla che ogni tecnologia, framework, libreria e modello LLM del PoC compaia in una decisione accettata, e apre una issue per ogni mancanza. Nella riunione successiva il gruppo conferma la baseline tecnologica con una decisione a verbale, che elenca le decisioni di progettazione accettate.
- Entro il 2027-01-11 si norma la progettazione dell'MVP, con la Specifica Tecnica, prima di avviarla. La Specifica Tecnica riprende le decisioni accettate.

Strumenti: repository del prodotto, Mermaid, mermaid-cli. Metriche: MPC-02, MPC-09.

=== Codifica del PoC
Quando: a ogni modifica del codice nel repository del prodotto. Ingressi: la issue con i criteri di accettazione. Uscite: codice e test integrati su `main`.

Regole:
- Le regole su linguaggio di programmazione, tipi, import e test valgono per il codice del prodotto: `src/`, `test/` e `.opencode/plugins/speccheck/`. Gli script della prova dei formati, in `modello-casi-d-uso/prova-formati/`, non fanno parte del prodotto e non seguono queste regole: il file `README.md` della prova ne spiega l'uso e riporta il comando che li esegue.
- Lo script `installa.sh` è in bash, quindi non segue le regole su linguaggio di programmazione, tipi e import. Valgono le altre: nomi, commenti e messaggi in italiano, test in `test/` e nessun segreto. Lo script usa `set -euo pipefail`, così si ferma al primo errore.
- Il codice dei progetti di prova, in `esempi/*/codice/`, segue le stesse regole su linguaggio di programmazione, tipi e import. I suoi nomi possono essere in inglese, se sono quelli del change che realizza.
- Il codice è in TypeScript. Il controllo dei tipi usa la modalità `strict` del file `tsconfig.json` del repository.
- Il codice usa solo sintassi che Node.js toglie senza trasformarla (`erasableSyntaxOnly`): niente `enum`, `namespace` né proprietà dichiarate nei parametri dei costruttori.
- Gli import locali riportano l'estensione `.ts`, per esempio `import { descriviStato } from "./stato.ts"`.
- Nomi, commenti e messaggi sono in italiano. Restano in inglese i nomi imposti dalle interfacce di OpenCode e di OpenSpec.
- Solo il punto d'ingresso del plugin e gli adattatori verso l'esterno usano l'interfaccia dei plugin di OpenCode. Il resto del codice non dipende da OpenCode.
- La logica si prova con test automatici che non richiedono OpenCode né un LLM. I test stanno in `test/`, in file con il suffisso `.test.ts`, e usano il modulo `node:test` di Node.js.
- I casi d'uso dei progetti di prova di `esempi/` seguono il formato dei casi d'uso letti da SpecCheck, fissato nella norma della progettazione.
- L'architettura del prodotto e le motivazioni delle tecnologie seguono la norma della progettazione. Queste regole non le fissano.
- Il repository non contiene segreti. Chiavi, password e token stanno nelle variabili d'ambiente o nella configurazione locale di OpenCode.
- Ogni dipendenza ha la versione esatta in `package.json` e in `package-lock.json`. Una dipendenza nuova entra solo dopo che la tabella degli strumenti di queste norme la riporta. La regola vale anche per il `package.json` di `modello-casi-d-uso/`.

Modelli LLM (VE-2026-11-17.5, VI-2026-12-01.14):
- Per lo sviluppo e le prove del PoC si usano i modelli gratuiti di OpenCode, modelli open-weight eseguiti in locale e, con la procedura che segue, i modelli sulle macchine di Zucchetti.
- Il modello che usa il PoC lo sceglie una decisione di progettazione, tra quelli ammessi per lo sviluppo e le prove.

Accesso ai modelli di Zucchetti:
+ Chi ha bisogno di un modello che i membri non possono eseguire apre una issue con il modello, l'uso previsto e la prova o la decisione che lo richiede, e la assegna al Responsabile.
+ Il Responsabile chiede l'accesso a Zucchetti dalla casella del gruppo e riporta nella issue la richiesta e la risposta.
+ Se Zucchetti concede l'accesso, il modello si usa per lo sviluppo e le prove come gli altri modelli ammessi.

Procedura:
+ Il Programmatore apre nel repository del prodotto il branch della issue.
+ Il Programmatore scrive i test della logica, poi il codice che li supera.
+ Il Programmatore esegue in locale `npm run verifica`, cioè controllo dei tipi e test, e corregge ogni errore.
+ Il Programmatore apre la pull request secondo la procedura della gestione della configurazione.

Strumenti: Node.js, npm, TypeScript con `@types/node`, bash, Mermaid, OpenCode, CLI di OpenSpec, modelli LLM ammessi, repository del prodotto, issue, casella email del gruppo. Metriche: MPC-02, MPC-05.

= Processi di supporto

== Documentazione

=== Scopo e aspettative
La documentazione registra ciò che il gruppo decide, pianifica e produce. Il gruppo si aspetta documenti leggibili, coerenti tra loro, verificati da una persona diversa dall'autore e pubblicati solo quando approvati.

=== Ciclo di vita di un documento
Ogni documento con registro passa per quattro stati.
- Bozza: il documento è in lavorazione. Il registro non ha righe, oppure ha solo righe precedenti all'approvazione. Una bozza non va mai sul sito.
- In verifica: l'autore ha aperto la pull request e ha chiesto la verifica.
- Verificato: il verificatore ha dato esito positivo. L'autore aggiunge la riga nel registro con la nuova versione, il proprio nome e quello del verificatore.
- Approvato: il Responsabile aggiunge la riga di approvazione. Solo questa riga rilascia il documento e lo porta sul sito.

Le versioni hanno la forma X.Y.Z. Z cresce per una modifica minore verificata. Y cresce per una modifica sostanziale verificata. X cresce solo con l'approvazione del Responsabile. La versione non cambia mai senza una verifica.

La copertina riporta la versione e la data dell'ultimo aggiornamento, cioè la versione e la data della prima riga del registro. Il piè di pagina le ripete su ogni pagina e il sito le mostra accanto al documento.

Il registro delle modifiche precede l'indice ed è in ordine dalla riga più recente. Ogni riga indica versione, data, autore, verificatore e descrizione. Autore e verificatore sono persone diverse. La riga di approvazione ha il verificatore vuoto e una descrizione che inizia con "Approvazione".

=== Tipi di documento
- Documenti con registro: documenti gestionali e tecnici esterni, documenti interni. Hanno copertina, registro, indice e introduzione.
- Lettere di Presentazione: una per consegna, con la data e senza versione né registro. La data è quella dell'ultimo aggiornamento: la lettera inviata sostituisce le bozze. Stanno in cima al sito.
- Verbali interni ed esterni: hanno la stessa struttura, cartelle diverse e nessun registro. Hanno la versione e la data dell'ultimo aggiornamento.
- Diari di bordo: presentazioni per i docenti, una per settimana, senza registro. Hanno la versione e la data dell'ultimo aggiornamento. Il diario nasce alla versione 1.0.0. Ogni modifica verificata ne aggiorna la data e fa crescere Y se cambia il contenuto, Z negli altri casi. Le slide riportano solo la versione.
- Glossario: i termini del progetto con la loro definizione, nel file `dati/glossario.toml`. Sta solo sul sito, senza PDF né registro, con la versione e la data dell'ultimo aggiornamento. Nasce alla versione 1.0.0. Ogni modifica verificata ne aggiorna la data e fa crescere Y se aggiunge, cambia o toglie una voce, Z negli altri casi.

=== Convenzioni
- I documenti si scrivono in Typst con il modello del gruppo. Il modello fornisce copertina, registro, intestazioni, tabelle e stile.
- Ogni documento riporta la versione e la data dell'ultimo aggiornamento, nel PDF e sul sito. La Lettera di Presentazione riporta solo la data e le slide del diario di bordo solo la versione.
- Le date sono sempre nella forma AAAA-MM-GG, nel testo e nei nomi dei file. Gli orari sono nella forma HH:MM.
- Nei titoli solo la prima parola ha l'iniziale maiuscola, salvo acronimi e nomi propri.
- Tabelle e figure sono numerate e hanno una didascalia: sopra per le tabelle, sotto per le figure.
- I riferimenti web riportano titolo, indirizzo e data di ultimo accesso.
- Gli standard ISO stanno tra i riferimenti informativi, in una sola versione.
- Le frasi sono brevi. L'indice di leggibilità di ogni documento resta sopra la soglia di `dati/gruppo.toml`.
- Il lessico segue il regolamento: "Lettera di Presentazione", "Dichiarazione degli impegni", "decisioni prese", "lo sprint".

=== Procedura per scrivere un documento con registro
+ L'autore apre una issue per il lavoro, se non esiste, e un branch dedicato.
+ L'autore scrive il documento nel file Typst e lascia il registro con la sola intestazione, se il documento è nuovo.
+ L'autore esegue i controlli automatici in locale e corregge ogni errore.
+ L'autore apre la pull request, con il cambio di versione nella descrizione, e chiede la verifica a un membro che non ha lavorato al documento, il quale assume il ruolo di Verificatore per la verifica.
+ Il verificatore segue la procedura di verifica e scrive l'esito nella pull request.
+ A esito positivo l'autore aggiunge la riga nel registro, con versione, data, autore e verificatore, secondo la procedura delle pull request. Il verificatore controlla la riga, approva la pull request e la integra.
+ Quando il documento è pronto per il rilascio, il Responsabile aggiunge la riga di approvazione con la stessa procedura. La riga è la sola modifica, quindi c'è già all'apertura della pull request. Il sito pubblica il documento.

=== Verbali
Quando: dopo ogni riunione interna e ogni incontro con un proponente. Ingressi: gli appunti del redattore. Uscite: il verbale pubblicato e le issue delle azioni.

Un verbale è un file TOML con data, versione, data dell'ultimo aggiornamento, orari, luogo, redattore, verificatore, partecipanti, ordine del giorno, sintesi per punto, decisioni e azioni. Il modello del gruppo lo impagina.

Regole:
- il redattore e il verificatore sono persone diverse;
- il verbale nasce alla versione 1.0.0. Ogni modifica verificata ne aggiorna la data e fa crescere Y se cambia decisioni o azioni, Z negli altri casi;
- l'ordine del giorno viene sempre per primo;
- la sintesi di ogni punto è breve: il verbale registra decisioni motivate, non la discussione;
- ogni decisione ha un identificativo, il testo e la motivazione. Gli identificativi hanno la forma VI-AAAA-MM-GG.n per i verbali interni e VE-AAAA-MM-GG.n per gli esterni;
- ogni decisione che richiede lavoro genera almeno un'azione, con un assegnatario, una scadenza e il link alla issue. L'assegnatario è un membro, mai "tutti";
- il verbale esterno riporta i partecipanti esterni con ruolo e azienda, e l'approvazione del proponente;
- il verbale non contiene giudizi su persone o aziende, motivi personali di assenza, dati privati né linguaggio informale.

Procedura:
+ Entro 48 ore dalla riunione il redattore scrive il verbale in un branch dedicato.
+ Il redattore apre una issue per ogni azione e ne scrive il link nel verbale.
+ Il redattore esegue i controlli automatici e apre la pull request.
+ Il verificatore controlla il verbale con la lista di controllo e approva la pull request.
+ Il verificatore integra la pull request. Il sito pubblica il verbale.

Strumenti: repository della documentazione, controlli automatici, issue. Metriche: MPC-01, MPC-04.

==== Approvazione di un verbale esterno
Quando: il proponente risponde alla richiesta di approvazione di un verbale esterno, approvandolo o rimandandolo firmato (VI-2026-12-01.4). Vale per ogni verbale esterno, di qualsiasi incontro. Ingressi: la risposta del proponente e l'eventuale copia firmata. Uscite: l'approvazione registrata nel verbale e, se c'è, la copia firmata su `main`.

Finché il proponente non approva, il campo dell'approvazione del verbale riporta "in attesa".

Procedura:
+ Il giorno stesso della risposta il Responsabile avvisa su Telegram il redattore del verbale e, se c'è, gli inoltra la copia firmata.
+ Il redattore, in un solo branch, salva l'eventuale copia firmata accanto al verbale, con lo stesso nome e l'estensione `.firmato.pdf`. Nello stesso branch registra l'approvazione nel campo dedicato del verbale, con la data della risposta, e aggiorna versione e data dell'ultimo aggiornamento: Z cresce, perché decisioni e azioni non cambiano.
+ Il redattore esegue i controlli automatici e apre la pull request.
+ Un membro diverso dal redattore, assumendo il ruolo di Verificatore, controlla che approvazione e copia firmata corrispondano alla risposta del proponente, approva la pull request e la integra su `main`.
+ Il sito pubblica la copia firmata al posto di quella compilata. Da quel momento il verbale non cambia: una correzione richiede una nuova versione e una nuova firma.

Se il redattore è indisponibile, lo sostituisce l'Amministratore.

Obiettivo: ogni approvazione integrata su `main` entro 72 ore dalla risposta del proponente. La misura sono le ore tra la risposta e l'integrazione della pull request; il gruppo la controlla nella retrospettiva di ogni sprint.

Strumenti: casella email del gruppo, Telegram, repository della documentazione, controlli automatici.

=== Diari di bordo
Quando: ogni settimana, prima della presentazione ai docenti. Ingressi: i verbali e le issue della settimana. Uscite: il diario pubblicato sul sito.

I diari di bordo seguono l'iter dei verbali.

Procedura:
+ L'autore scrive il diario nel branch `diario/AAAA-MM-GG`, con la data della presentazione.
+ L'autore esegue i controlli automatici e apre la pull request.
+ Un membro diverso dall'autore verifica il diario e approva la pull request.
+ Il verificatore integra la pull request. Il sito pubblica il diario con la versione e la data dell'ultimo aggiornamento.

Il Responsabile presenta il diario ai docenti.
Durante le lezioni di presentazione dei diari è presente l'Amministratore, che sostituisce il Responsabile in caso di imprevisti.
Se l'Amministratore non può svolgere questa funzione, avvisa almeno 24 ore prima il Responsabile, che delega un sostituto su Telegram.
Nel caso il Responsabile sappia già prima della lezione di non poter svolgere la funzione, avvisa il gruppo su Telegram. Indica un sostituto per la presentazione oltre all'Amministratore. L'Amministratore presenta in via prioritaria, il sostituto è la riserva.

Strumenti: repository della documentazione, controlli automatici, modello del diario.

=== Voci del glossario
Quando: manca la voce di un termine con un significato specifico per il progetto, oppure una voce va cambiata o tolta. Ingressi: il termine e i documenti che lo usano. Uscite: il glossario aggiornato sul sito.

Una voce ha un termine, una definizione e, se servono, i sinonimi, per esempio una sigla o il plurale. Ogni termine compare una sola volta, come voce o come sinonimo.

Procedura:
+ L'autore modifica `dati/glossario.toml` nel branch del documento che usa il termine oppure, con una issue propria, in un branch `dati/argomento`.
+ Per aggiungere una voce, l'autore scrive il termine, la definizione e i sinonimi. Per cambiarla, controlla che la nuova definizione valga in tutti i documenti che usano il termine. Per toglierla, toglie prima il pedice G dai documenti che la marcano.
+ L'autore esegue i controlli automatici e apre la pull request, con il cambio di versione del glossario nella descrizione.
+ Un Verificatore diverso dall'autore controlla che la definizione sia chiara e coerente con i documenti che usano il termine.
+ A esito positivo l'autore aggiorna versione e data in `dati/glossario.toml`, secondo la procedura delle pull request. Il verificatore approva la pull request e la integra. Il sito pubblica il glossario.

Strumenti: repository della documentazione, controlli automatici, sito. Metriche: MPC-05.

== Gestione della configurazione

=== Scopo e aspettative
La gestione della configurazione conserva la storia di ogni prodotto del gruppo e ne controlla le modifiche. Il gruppo si aspetta che ogni modifica sia tracciata da una issue, passi da una pull request verificata e che il sito mostri solo versioni approvate.

=== Repository
Il gruppo lavora nell'organizzazione GitHub SW2-Corporation, con due repository pubblici e uno privato:
- `docs`, il repository della documentazione: dati del gruppo, modello Typst, documenti, verbali, strumenti di controllo e workflow;
- `speccheck`, il repository del prodotto: il codice di SpecCheck, a partire dal PoC;
- `lavoro`, il repository privato, accessibile a tutti i membri, che contiene esempi, dati di prova, bozze, appunti e l'elenco delle proposte per la retrospettiva.

Il repository privato non contiene segreti né corrispondenza, che resta nella casella del gruppo. Il materiale di lavoro sta in `lavoro`; le issue servono solo a tracciare le attività.

Il codice del repository del prodotto è distribuito con la licenza open source MIT, riportata nel file `LICENSE`.

La struttura del repository della documentazione è fissa:
- `dati/`: gruppo, ruoli, ore, preventivo, glossario;
- `documenti/esterni/gestionali/` e `documenti/esterni/tecnici/`: documenti esterni con registro;
- `documenti/interni/`: documenti interni con registro;
- `documenti/lettere/`: Lettere di Presentazione;
- `documenti/verbali/interni/` e `documenti/verbali/esterni/`: verbali;
- `presentazioni/`: diari di bordo e altre presentazioni;
- `modello/`: il modello Typst;
- `strumenti/`: controlli automatici, test e generazione del sito.

La struttura del repository del prodotto è fissa:
- `src/`: il codice del plugin e la logica di SpecCheck;
- `test/`: i test automatici;
- `.opencode/plugins/speccheck/`: il punto d'ingresso da cui OpenCode carica il plugin;
- `.opencode/skills/` e `.opencode/commands/`: le skill e i comandi di SpecCheck, con un nome che comincia con `speccheck`, prefisso riservato a SpecCheck;
- `installa.sh`: lo script che installa SpecCheck nel progetto da verificare;
- `esempi/`: i progetti di prova, con casi d'uso e modifiche proposte di OpenSpec con discrepanze note (VE-2026-11-17.7). Un progetto di prova può avere in `codice/` il codice TypeScript da verificare;
- `modello-casi-d-uso/`: il modello di scrittura dei casi d'uso letti da SpecCheck (`modello.md`), lo scheletro da copiare (`scheletro.md`), un caso d'uso d'esempio in `esempio/` e, in `prova-formati/`, la prova che motiva la scelta del formato dei diagrammi, con sorgenti, script e risposte degli LLM;
- `.github/`: workflow e modelli di issue e pull request;
- `decisioni/`: le decisioni di progettazione, una per file;
- `package.json`, `package-lock.json` e `.npmrc`: le dipendenze del prodotto, con le versioni esatte, e la versione di Node.js. La cartella `modello-casi-d-uso/` ha un `package.json` e un `package-lock.json` propri, con le sole dipendenze della prova dei formati;
- `README.md`: installazione e avvio dell'ambiente, esecuzione dei test e delle skill;
- `LICENSE`: il testo della licenza MIT.

=== Branch e commit
Il branch `main` contiene solo lavoro verificato. Nessuno scrive direttamente su `main`: ogni modifica nasce in un branch e arriva su `main` con una pull request.

La storia su `main` non si riscrive, salvo per togliere materiale privato (sezione Comunicazione). In quel caso, l'Amministratore sospende la protezione di `main` per il tempo necessario, riscrive la storia e avvisa il gruppo su Telegram, perché ognuno aggiorni il proprio clone locale.

I branch prendono il nome dal tipo di lavoro:
- `verbale/AAAA-MM-GG` per un verbale;
- `diario/AAAA-MM-GG` per un diario di bordo, con la data della presentazione;
- `documento/nome-argomento` per un documento, per esempio `documento/norme-di-progetto-verifica`;
- `dati/argomento` per i dati del gruppo;
- `sito/argomento` per modello, strumenti e sito.

Nel repository del prodotto valgono le stesse regole, con altri tipi di lavoro:
- `funzione/argomento` per una funzione nuova o estesa, per esempio `funzione/confronto-casi-d-uso`;
- `correzione/argomento` per la correzione di un difetto;
- `ambiente/argomento` per dipendenze, configurazione di OpenCode, controlli e workflow;
- `progettazione/argomento` per una decisione di progettazione.

Ogni commit porta l'identità git del membro, con nome e cognome. Il messaggio è in italiano. La prima riga descrive la modifica in al massimo 72 caratteri. Il corpo cita la issue con il suo numero, per esempio "Rif. \#12".

=== Pull request
Procedura:
+ L'autore apre la pull request verso `main`. Il titolo dice cosa cambia. La descrizione cita la issue nella forma `Closes #N`, così l'integrazione la chiude, e riporta il contenuto della modifica, come verificarla e la dichiarazione della sezione Uso dell'IA generativa.
+ Per ogni documento con versione la descrizione dice come cambia la versione se la verifica è positiva, cioè X, Y o Z, con la regola del tipo di documento che lo giustifica, oppure che il documento è nuovo. La nuova versione non si scrive ancora: un verbale o un diario nuovo nasce alla 1.0.0 già all'apertura.
+ I controlli automatici devono risultare verdi. Un errore si corregge nel contenuto, mai nel controllo.
+ L'autore chiede la verifica a un membro diverso da sé. Per un documento, per il codice e per le decisioni di progettazione del prodotto è un Verificatore, per il sito e gli strumenti l'Amministratore o un Verificatore.
+ Il verificatore controlla la modifica con la #g("Definition of Done"), compresi il cambio di versione dichiarato e la dichiarazione d'uso dell'IA, e scrive l'esito come revisione della pull request: positivo oppure con le modifiche richieste. Se la pull request modifica un documento con versione, l'esito positivo è un commento e l'approvazione viene dopo l'ultimo commit.
+ A esito positivo l'autore aggiorna il branch con `main`. Poi scrive nell'ultimo commit la nuova versione, la data dell'ultimo aggiornamento e, per un documento con registro, la riga del registro: così il numero segue l'ordine di integrazione. Se prima dell'integrazione entra su `main` un'altra modifica dello stesso documento, l'autore ripete questo passo.
+ Il verificatore controlla che l'ultimo commit scriva la versione dichiarata, dopo quella su `main`. Approva la pull request e la integra con un commit di merge, senza riscrivere la storia.
+ L'integrazione chiude la issue collegata.

Nel repository del prodotto il workflow `Verifica` installa le dipendenze con `npm ci` su una macchina pulita, controlla che OpenCode risponda con la versione fissata ed esegue `npm run verifica` a ogni pull request e a ogni integrazione: controllo dei tipi e test. La protezione di `main` ha le stesse regole del repository della documentazione.

Strumenti: GitHub, GitHub Actions. Metriche: MPC-02, MPC-05.

=== Rilascio e pubblicazione
Il sito della documentazione si rigenera a ogni integrazione su `main`. Il sito mostra i documenti con una riga di approvazione nel registro, tutte le Lettere di Presentazione, tutti i verbali e tutti i diari di bordo. Le bozze e le altre presentazioni non compaiono. L'ordine è dal più recente al più vecchio, con la Lettera di Presentazione in cima. Il sito pubblica anche il cruscotto: ore e costi preventivati e consuntivi, tempi e avanzamento, letti dai file di `dati/` e confrontati con le soglie di `dati/gruppo.toml`.

=== Versione e rilascio del prodotto
Il gruppo norma entro il 2027-01-22 la versione e il rilascio del prodotto: come si numerano le versioni di SpecCheck, chi approva un rilascio e dove si pubblica (VI-2026-12-01.19).

== Verifica

=== Scopo e aspettative
La verifica accerta che ogni prodotto rispetti le norme e il suo scopo prima di essere integrato. Il gruppo si aspetta che nessun prodotto arrivi su `main` senza una verifica indipendente.

=== Controlli automatici
Lo script `strumenti/verifica.py` controlla il repository. Ogni problema è una riga con percorso, riga, codice e messaggio. I codici che iniziano per E sono errori e fermano la pull request. I codici che iniziano per W sono avvisi e vanno risolti prima del rilascio. I controlli riguardano:
- dati del gruppo, ruoli, ore e preventivo;
- registro delle modifiche: intestazione, ordine, versioni, persone diverse, approvazioni;
- titoli, date, lessico, riferimenti, figure e termini del glossario;
- verbali: schema, date, versione e ultimo aggiornamento, orari, decisioni, azioni, issue, approvazione esterna, nome della copia firmata;
- diari di bordo: data, versione e ultimo aggiornamento;
- leggibilità dei documenti.

I test degli strumenti si eseguono con `python -m unittest discover -s strumenti`. Il workflow `Verifica` esegue controlli e test a ogni pull request e a ogni integrazione.

=== Verifica di un documento
Il verificatore controlla il documento con questa lista:
+ la struttura segue le norme: copertina, registro, indice, introduzione con scopo, glossario e riferimenti;
+ il contenuto risponde allo scopo del documento ed è coerente con le decisioni dei verbali e con il regolamento;
+ ogni affermazione verificabile ha una fonte o un riferimento;
+ le convenzioni sono rispettate: date, titoli, didascalie, lessico, termini del glossario;
+ i controlli automatici sono verdi;
+ la descrizione della pull request dichiara il cambio di versione con la sua regola, coerente con la modifica. Dopo l'esito positivo la riga del registro ha la versione dichiarata, dopo quella su `main`;
+ la descrizione della pull request riporta completa la dichiarazione prevista dalla sezione Uso dell'IA generativa (strumento e modello, uso fatto con le parti interessate e controlli svolti sul risultato, oppure "nessun uso"); senza dichiarazione completa la pull request non si approva.

Il verificatore scrive l'esito nella pull request, punto per punto, con le correzioni richieste. L'autore corregge e chiede una nuova verifica.

=== Verifica di un prodotto di progettazione
Il verificatore controlla una decisione di progettazione con questa lista, che riprende i criteri di ISO/IEC 12207:1995 per la progettazione: tracciabilità, coerenza, adeguatezza dei metodi, fattibilità. Ogni punto si verifica con un sì o con un no.
+ Il file sta in `decisioni/`, con il nome e le sezioni della norma. I riferimenti web hanno la data di ultimo accesso.
+ Il contesto cita i requisiti, con la versione dell'Analisi dei Requisiti, e le decisioni dei verbali da cui la scelta dipende.
+ La scelta non contraddice requisiti, decisioni dei verbali o altre decisioni accettate.
+ Le alternative seguono le regole della norma: per una scelta non imposta, almeno due opzioni in tabella con gli stessi criteri, presi da requisiti o vincoli di progetto; per una imposta, le opzioni che il vincolo esclude.
+ Le conseguenze riportano i vincoli sull'architettura, i limiti e i rischi.
+ Per una scelta di tecnologia, la decisione riporta la versione provata. Le fonti riportano la prova nel PoC, con il link, il comando che la ripete e la versione degli strumenti usati solo nella prova.
+ La decisione sull'architettura del PoC cita il perimetro dell'Analisi dei Requisiti, e ogni componente serve ad almeno uno dei suoi casi d'uso.
+ I diagrammi passano il controllo con mermaid-cli e nelle immagini rispettano la notazione.
+ Durante la verifica lo stato è "proposta". Dopo l'esito positivo e prima dell'integrazione su `main` è "accettata", con la data. Se la decisione ne sostituisce un'altra, lo stato di quella è "sostituita", con il numero della nuova (VI-2026-12-11.3).

Il verificatore scrive l'esito nella pull request, punto per punto, con le correzioni richieste.

=== Verifica di un verbale
+ Ordine del giorno, sintesi, decisioni e azioni sono presenti e coerenti tra loro.
+ Ogni decisione è motivata.
+ Ogni azione ha assegnatario, scadenza futura e issue.
+ Il verbale non contiene contenuti estranei a un documento ufficiale.
+ Il verbale esterno riporta gli esterni e lo stato dell'approvazione.
+ La descrizione della pull request dichiara il cambio di versione secondo le regole dei verbali. Dopo l'esito positivo versione e data dell'ultimo aggiornamento sono aggiornate di conseguenza.

=== Test del prodotto
Il gruppo norma entro il 2027-01-22 i test del prodotto: quali tipi di test si fanno, chi li scrive, quando si eseguono e come si misurano (VI-2026-12-01.19). Fino ad allora i test del PoC seguono la sezione Codifica del PoC.

== Validazione
Il gruppo norma entro il 2027-01-22 la validazione dell'MVP: come si accerta con il proponente che il prodotto soddisfa i requisiti (VI-2026-12-01.19).

== Accertamento della qualità

=== Scopo e aspettative
L'accertamento della qualità misura processi e prodotti con le metriche della sezione Metriche e usa le misure per correggere il lavoro (VI-2026-12-01.7). Il gruppo si aspetta che per ogni metrica sia chiaro chi la misura, quando e dove registra la misura. Si aspetta anche che nessuna misura fuori soglia resti senza risposta.

=== Piano di Qualifica
Quando: prima della RTB (VI-2026-12-11.4), poi a ogni chiusura di sprint prima della retrospettiva e prima della PB. Ingressi: le metriche della sezione Metriche, le soglie di `dati/gruppo.toml`, il cruscotto, gli esiti del workflow `Verifica`, i dati dell'Analisi dei Requisiti, i verbali e la board delle issue. Uscite: il Piano di Qualifica verificato in `documenti/esterni/gestionali/piano-di-qualifica.typ`, con il suo registro `piano-di-qualifica.registro.csv` e le misure dello sprint in `piano-di-qualifica/misure.toml`.

Il Piano di Qualifica è un documento gestionale esterno con registro. Ha queste sezioni, in quest'ordine:
- introduzione: scopo del documento, scopo del prodotto, glossario, riferimenti e stato della stesura, con i punti ancora aperti;
- obiettivi di qualità: per ogni metrica di processo codice, nome, obiettivo e soglia letta da `dati/gruppo.toml`, con l'indicazione delle metriche prive di soglia o in corso di definizione. Gli obiettivi di prodotto sono i requisiti di qualità e prestazionali, letti dai dati dell'Analisi dei Requisiti, e le metriche MPD quando sono definite;
- strategia di verifica: principi, livelli di test, controlli automatici, test di sistema e di accettazione, regole per misurare i giudizi dei modelli LLM e macchina di riferimento per i tempi. Fino alle norme delle sezioni Test del prodotto e Validazione, livelli e codici dei test sono una proposta;
- misure degli sprint: il quadro di tutte le misure a confronto con le soglie, compresi gli obiettivi quantitativi sui test (copertura dei requisiti e numero di test specificati, eseguiti e superati), il modo in cui sono state raccolte, una sottosezione per ogni sprint contabilizzato e le misure del prodotto. Per ogni metrica si commenta la tendenza tra gli sprint; la sottosezione di uno sprint riporta inoltre, per ogni misura fuori soglia, la causa e la correzione o la decisione. Le misure del prodotto sono il resoconto dei test e delle prove con i modelli LLM;
- valutazione e miglioramento: il riepilogo delle retrospettive, i cicli di miglioramento aperti e chiusi, le azioni aperte con obiettivo, issue e scadenza, la valutazione complessiva in vista della revisione successiva. Per evitare ripetizioni, ogni ciclo è riassunto con un rimando al verbale che lo ha deciso e riporta obiettivo, metrica, retrospettiva prevista per la verifica, misura dell'effetto ed esito;
- appendice: i requisiti già realizzati, ognuno con il metodo di verifica e il numero di test che lo provano.

Una misura fuori soglia può non avere ancora una decisione. In quel caso il Piano di Qualifica riporta una proposta, segnata "da decidere in retrospettiva". Dopo la retrospettiva, le decisioni messe a verbale sostituiscono le proposte nella pull request dello sprint ancora aperta, se non è stata ancora integrata, oppure nella pull request di aggiornamento dello sprint successivo.

Regole:
- La redazione e l'aggiornamento del Piano di Qualifica spettano a chi prende la relativa issue con il ruolo indicato (di norma Verificatore).
- Tutte le soglie presenti in `dati/gruppo.toml` si leggono direttamente dal file, senza copiarle a mano (VI-2026-12-01.17). Le metriche prive di soglia (per esempio MPC-10, MPC-11, MPC-12, MPC-13, MPC-18 o eventuali nuove metriche in attesa di soglia) riportano la sola misura o l'obiettivo qualitativo fino all'inserimento della soglia in `dati/gruppo.toml`.
- Versione: `Y` cresce quando si aggiunge uno sprint, si cambiano obiettivi o si aggiornano cicli di miglioramento; `Z` cresce per correzioni formali o allineamenti di riferimenti; `X` cresce solo con l'approvazione del Responsabile.
- Verifica indipendente: nessuno verifica un proprio prodotto. La verifica del Piano di Qualifica spetta a un membro diverso da chi ha lavorato all'aggiornamento, che assume il ruolo di Verificatore per quella verifica.
- Chiusura a cavallo tra due sprint: poiché la retrospettiva cade all'inizio dello sprint successivo, dopo il cambio dei periodi in `dati/ruoli.csv`, l'approvazione nel registro delle modifiche spetta al Responsabile in carica in `dati/ruoli.csv` alla data di approvazione. La verifica finale e la firma della riga del registro come verificatore spettano invece a qualsiasi membro diverso dall'autore che assuma il ruolo di Verificatore. Se la pull request dello sprint concluso viene completata dopo la retrospettiva, l'autore che l'ha avviata inserisce le decisioni prese e la chiude con il ruolo della issue, mentre un altro membro la verifica e la firma.

Procedura:
+ Chi prende la issue di aggiornamento apre la issue e il branch `documento/piano-di-qualifica` (o `documento/piano-di-qualifica-sprint-n` per l'aggiornamento di periodo), assumendo il ruolo indicato.
+ Raccoglie le misure automatiche e calcola quelle manuali secondo la sezione Raccolta delle misure. Le registra tutte in `piano-di-qualifica/misure.toml`, da cui il documento le legge.
+ Aggiorna gli obiettivi, la strategia di verifica, il quadro delle misure con la tendenza tra gli sprint, la sezione dello sprint con le misure fuori soglia, i cicli di miglioramento e le azioni aperte.
+ Segue la procedura per scrivere un documento con registro e apre la pull request prima della retrospettiva.
+ Il verificatore indipendente controlla anche la lettura delle soglie da `dati/gruppo.toml`, la coerenza delle misure con i dati del repository e la presenza di una risposta per ogni misura fuori soglia.

Strumenti: Typst con il modello del gruppo, `dati/gruppo.toml`, `strumenti/verifica.py`, `strumenti/sito.py`, repository della documentazione. Metriche: MPC-03, MPC-05, MPC-07, MPC-08.

=== Raccolta delle misure
Quando: a ogni pull request e a ogni integrazione su `main` per le misure degli strumenti; l'ultimo giorno dello sprint, prima della retrospettiva, per tutte. Ingressi: i file di `dati/`, la board, le pull request, i verbali, l'esito dei controlli automatici, i requisiti dell'Analisi dei Requisiti in vigore alla fine dello sprint e i risultati di test e copertura del repository del prodotto. Uscite: le misure dello sprint in `piano-di-qualifica/misure.toml` e nel Piano di Qualifica.

#figure(
  table(
    columns: (1fr, 1.1fr, 1fr, 1.3fr),
    table.header([Metriche], [Chi misura], [Quando], [Dove si registra]),
    [MPC-01, MPC-02, MPC-06, MPC-07, MPC-08, MPC-09, MPC-10, MPC-19],
    [Chi prende la issue di aggiornamento del Piano di Qualifica],
    [L'ultimo giorno dello sprint],
    [`piano-di-qualifica/misure.toml` e Piano di Qualifica],

    [MPC-03, MPC-04, MPC-05],
    [`strumenti/verifica.py` e workflow `Verifica`],
    [A ogni pull request e a ogni integrazione],
    [Esito del workflow su GitHub, poi `piano-di-qualifica/misure.toml` e Piano di Qualifica],

    [Da MPC-11 a MPC-18],
    [`strumenti/sito.py`],
    [A ogni integrazione su `main`],
    [Cruscotto e pagina Pianificazione, poi `piano-di-qualifica/misure.toml` e Piano di Qualifica],

    [Obiettivi sui test e copertura (`[sprint.test]`)],
    [Chi prende la issue di aggiornamento del Piano di Qualifica, dai dati del workflow `Verifica` di `speccheck` e dai requisiti in vigore],
    [L'ultimo giorno dello sprint, sull'ultima integrazione su `main`],
    [`piano-di-qualifica/misure.toml` (`[sprint.test]` e `[sprint.test.requisiti]`), poi Piano di Qualifica],
  ),
  caption: [Chi misura ogni metrica, quando e dove],
)

Procedura:
+ L'ultimo giorno dello sprint chi ha preso la issue di aggiornamento del Piano di Qualifica calcola sul periodo dello sprint le metriche che nessuno strumento misura, con la formula e lo strumento della sezione Metriche.
+ Legge le misure degli strumenti: l'esito del workflow `Verifica` su `main`, il cruscotto del giorno e, sull'ultima integrazione su `main` del repository del prodotto (su Linux), i dati di test e copertura: commit, data, test eseguiti e superati, copertura di righe, funzioni e rami, requisiti specificati e coperti (del PoC e obbligatori) rispetto ai requisiti in vigore alla chiusura dello sprint, nonché il conteggio dei test che citano ogni singolo requisito.
+ Registra tutte le misure in `piano-di-qualifica/misure.toml` (blocchi `[sprint.mpc]`, `[sprint.test]` e `[sprint.test.requisiti]`), da cui il Piano di Qualifica le legge e le confronta con le soglie. Segna le misure fuori soglia e le commenta nella sezione dello sprint.
+ Apre la pull request del Piano di Qualifica prima della retrospettiva, dove il Responsabile presenta le misure fuori soglia.

=== Aggiornamento del cruscotto
Il cruscotto è la pagina del sito con gli indicatori, le loro soglie e le misure da MPC-11 a MPC-18. Nessuno lo scrive a mano: `strumenti/sito.py` lo rigenera a ogni integrazione su `main`, come dice la sezione Rilascio e pubblicazione. Il cruscotto è aggiornato solo se lo sono i file da cui legge:
- `dati/ore.csv`, dove ogni membro registra le sue ore, come dice la sezione Tracciamento delle attività;
- `dati/pianificazione.toml`, dove il Responsabile scrive le date effettive di fasi, attività e milestone quando iniziano e quando finiscono;
- `dati/preventivo.toml` e `dati/ruoli.csv`, con tariffe, ripartizione delle ore, periodi di sprint e Responsabile in carica;
- `dati/gruppo.toml`, con il costo aggiudicato e le soglie.

Un valore sbagliato del cruscotto si corregge nel file da cui viene, con una pull request.

=== Misure fuori soglia
Quando: una misura è fuori soglia, nel cruscotto, in un avviso dei controlli automatici o nel Piano di Qualifica. Ingressi: la misura e la sua soglia. Uscite: una correzione del prodotto oppure una decisione nella retrospettiva.

Procedura:
+ Chi vede una misura fuori soglia lo scrive su Telegram, con la metrica e il valore.
+ Il Responsabile dello sprint cerca la causa.
+ Se la causa sta in un prodotto, per esempio un documento sotto la soglia di leggibilità, il prodotto si corregge. La correzione entra nella pull request ancora aperta, oppure in una issue di correzione che apre il Responsabile, con assegnatario, ruolo, stima e scadenza.
+ Se la causa sta in un processo, la misura è una fonte di miglioramento. Il Responsabile la porta nella retrospettiva, dove il gruppo apre un ciclo di miglioramento, lo rinvia o lo scarta con una motivazione, come dice la sezione Miglioramento.
+ Chi aggiorna il Piano di Qualifica riporta nel documento, per ogni misura fuori soglia, la correzione o la decisione che ne è seguita.

Strumenti: `strumenti/verifica.py`, workflow `Verifica`, `strumenti/sito.py` con il cruscotto, Piano di Qualifica, Telegram. Metriche: tutte quelle della sezione Metriche.

== Risoluzione dei problemi

=== Scopo e aspettative
La risoluzione dei problemi prevede i rischi del progetto, li controlla e gestisce i problemi quando un rischio si verifica o quando succede un imprevisto (VI-2026-12-01.8). Il gruppo si aspetta che ogni rischio abbia un codice, almeno un indicatore e una mitigazione, che ogni evento sia registrato e che nessun problema resti senza una risposta decisa.

I rischi del progetto, con probabilità, impatto, indicatori e mitigazioni, stanno nel Piano di Progetto. Un problema che nasce da un processo del gruppo, come una norma ambigua, segue invece la sezione Miglioramento.

=== Analisi dei rischi
Ogni rischio ha un codice nella forma RT-nn, RO-nn o RP-nn, secondo la categoria:
- RT: rischi tecnologici, legati a strumenti, tecnologie e limiti del prodotto;
- RO: rischi organizzativi, legati a pianificazione, comunicazione e stima delle risorse;
- RP: rischi personali, legati a impegni accademici o indisponibilità dei membri.

Il numero nn ha due cifre ed è progressivo nella categoria. I codici sono unici e non si riusano: un rischio che non vale più resta nel Piano di Progetto, segnato come chiuso con la data.

Per ogni rischio il Piano di Progetto riporta:
- nome e descrizione;
- probabilità e impatto, ognuno Bassa, Media o Alta;
- gli indicatori: misure con una soglia che segnalano che il rischio si sta verificando;
- la mitigazione: cosa fa il gruppo per prevenirlo e cosa fa quando si verifica.

Un indicatore si legge da uno strumento del gruppo, senza giudizio personale. Per esempio:
- ore consuntive di un ruolo oltre il preventivo di periodo, da `dati/ore.csv`;
- issue con la scadenza passata e non fatte, dalla board;
- una milestone con la data effettiva oltre quella prevista, dal cruscotto;
- un avviso di indisponibilità, secondo la sezione Indisponibilità;
- una prova del PoC che fallisce, dai test o dalle misure di accuratezza.

=== Controllo dei rischi
Quando: ogni settimana, nella riunione del martedì, e a ogni chiusura di sprint. Ingressi: gli indicatori, `dati/ore.csv`, la board, il cruscotto. Uscite: gli eventi registrati e i rischi aggiornati nel Piano di Progetto.

Procedura:
+ Ogni martedì il Responsabile controlla gli indicatori di ogni rischio e riporta in riunione quelli oltre soglia.
+ Chiunque veda un indicatore oltre soglia tra una riunione e l'altra lo scrive su Telegram, con il codice del rischio.
+ A ogni chiusura di sprint il Responsabile uscente rivede tutti i rischi: aggiorna probabilità e impatto, aggiunge i rischi nuovi con un codice nuovo e segna quelli che non valgono più. Scrive le modifiche nel Piano di Progetto con una pull request e le presenta nella retrospettiva.

=== Gestione dei problemi
Quando: un indicatore supera la soglia, oppure succede un imprevisto che nessun rischio prevede. Ingressi: l'evento e la sua evidenza. Uscite: l'evento registrato nel Piano di Progetto, le issue delle azioni e, se serve, un rischio nuovo.

Procedura:
+ Chi se ne accorge avvisa il gruppo su Telegram: cosa è successo, l'evidenza e il codice del rischio, se c'è.
+ Entro 24 ore il Responsabile, sentito il gruppo, applica la mitigazione prevista oppure decide una misura temporanea. Se serve lavoro, apre le issue con assegnatario, ruolo, stima e scadenza.
+ Il Responsabile registra l'evento nel Piano di Progetto, nella sezione dello sprint: data, codice del rischio, cosa è successo, effetto su ore e date, misura presa.
+ Se l'evento non era previsto, il Responsabile aggiunge un rischio nuovo, con codice, indicatori e mitigazione.
+ Il verbale della riunione successiva conferma la misura con una decisione. Se l'evento cambia la pianificazione, la decisione lo dice e il Responsabile aggiorna `dati/pianificazione.toml`.

Se l'indisponibile è il Responsabile, a controllare i rischi e gestire i problemi provvede l'Amministratore.

Strumenti: Piano di Progetto, `dati/ore.csv`, `dati/pianificazione.toml`, cruscotto, board, Telegram, verbali.

= Processi organizzativi

== Gestione dei processi

=== Scopo e aspettative
La gestione dei processi organizza il lavoro del gruppo: chi fa cosa, quando ci si riunisce, come si comunica e come si tracciano le attività. Il gruppo si aspetta ruoli chiari, riunioni regolari con verbale e nessuna attività fuori dal tracciamento.

=== Ruoli
Il gruppo usa i sei ruoli del regolamento.
- Responsabile: pianifica e coordina il lavoro, manda l'ordine del giorno delle riunioni, gestisce la casella email del gruppo, approva i rilasci, presenta il diario di bordo.
- Amministratore: cura repository, strumenti, controlli automatici, sito, board delle issue ed etichette; è responsabile di queste norme, ne cura la coerenza e di regola ne scrive le modifiche, compresi i miglioramenti approvati; presenta il diario di bordo in assenza del Responsabile.
- Analista: studia capitolati e requisiti, scrive la Valutazione dei capitolati e l'Analisi dei Requisiti, prepara le domande per i proponenti.
- Progettista: definisce l'architettura e la progettazione di dettaglio.
- Programmatore: scrive codice e test.
- Verificatore: verifica i prodotti degli altri membri e le pull request; redige e aggiorna il Piano di Qualifica secondo la sezione Accertamento della qualità.

Le modifiche a queste norme le scrive di regola l'Amministratore, con tre eccezioni:
- la norma di un'attività svolta da un altro ruolo la scrive quel ruolo: il Responsabile per pianificazione, rischi e rapporti con il proponente, l'Analista per l'analisi dei requisiti, il Progettista per la progettazione, il Programmatore per la codifica, il Verificatore per verifica e accertamento della qualità;
- la norma di uno strumento nuovo la scrive chi lo introduce, come dice la sezione Infrastruttura;
- se il budget del ruolo indicato non ha ore sufficienti, il Responsabile assegna la modifica con un altro ruolo o a un membro con ore disponibili e ne scrive il motivo nella issue.

Ogni modifica segue la procedura per scrivere un documento con registro e passa dalla verifica di un Verificatore.

=== Rotazione dei ruoli
Le regole di rotazione seguono la Dichiarazione degli impegni v2.0.0 e la decisione VI-2026-12-29.4, che adotta turni operativi più brevi della durata di uno sprint:
- Il gruppo lavora per sprint di due settimane, dal martedì al lunedì di due settimane dopo. Il primo va dal 2026-11-03 al 2026-11-16.
- Il ruolo operativo si assume con la issue e il turno dura quanto la issue. Ogni membro lavora a una sola issue alla volta: ricopre il ruolo indicato nella issue finché ci lavora, registra le ore con quel ruolo in `dati/ore.csv` e la chiude.
- Solo il Responsabile resta in carica per l'intero sprint. Nessuno è Responsabile per due sprint di fila, compreso il passaggio dalla candidatura al primo sprint. Il Responsabile può prendere anche issue di altri ruoli, registrando le relative ore con il ruolo della issue.
- Nessuno verifica un proprio prodotto. La verifica spetta a chi non ha lavorato al prodotto: con il ruolo di Verificatore per documenti e verbali, con il ruolo di Verificatore o Amministratore per sito e strumenti.
- La matrice di rotazione in `documenti/interni/ruoli.md`, ripresa dalla Dichiarazione degli impegni, indica le preferenze di sprint per gli altri membri e il Responsabile in carica.
- Restano invariati il preventivo orario per ruolo in `dati/preventivo.toml`, il monte ore individuale tra 80 e 95 ore e l'obbligo per ogni membro di coprire tutti e sei i ruoli con ore contate per C9, cioè dallo sprint 2 in poi.
- Tracciamento su `dati/ruoli.csv` e `dati/ore.csv`: `dati/ruoli.csv` continua a registrare i periodi di sprint (`inizio`, `fine`, `membro`, `ruolo`) con il Responsabile in carica per l'intero sprint e le preferenze della matrice per gli altri membri. Questa scelta mantiene funzionanti `pagina_ruoli` e `consuntivo_periodi` in `strumenti/sito.py`, che usano tali periodi per mostrare la linea del tempo e raggruppare ore e costi per sprint, e permette a `controlla_registro` in `strumenti/verifica.py` di verificare che le approvazioni spettino al Responsabile in carica. Il turno operativo per singola issue — anche quando un membro assume più ruoli nello stesso sprint o nella stessa giornata — è invece tracciato in `dati/ore.csv`, indicando data, membro, ruolo della issue, ore e riferimento alla issue o alla pull request.
- Ciclo di miglioramento VI-2026-12-29.4: l'obiettivo è nessuna issue scaduta e non iniziata; la metrica sono le issue scadute e non iniziate alla chiusura dello sprint; la verifica è prevista nella retrospettiva dello sprint 6, il 2027-01-26.

=== Apertura e chiusura dello sprint
Lo sprint dura due settimane, dal martedì al lunedì (VI-2026-12-01.9). La prima riunione dello sprint è anche la retrospettiva di quello concluso, con la procedura della sezione Miglioramento.

==== Apertura
Quando: il primo giorno dello sprint. Ingressi: la matrice delle preferenze in `documenti/interni/ruoli.md` con il Responsabile designato, le issue da fare con ruolo e stima, il preventivo a finire dello sprint precedente. Uscite: `dati/ruoli.csv` aggiornato, le issue dello sprint e il preventivo di periodo nel Piano di Progetto.

Procedura:
+ Entro l'ultimo giorno dello sprint precedente il Responsabile uscente aggiunge a `dati/ruoli.csv` i periodi del nuovo sprint (il Responsabile in carica e le preferenze della matrice per gli altri membri), con una pull request. Così il sito associa le ore di `dati/ore.csv` al nuovo sprint dal primo giorno.
+ Nella prima riunione il Responsabile uscente passa le consegne al Responsabile entrante, insieme allo stato delle attività trasversali di sprint. Le issue in corso restano a chi le ha iniziate, con il relativo ruolo.
+ Nella stessa riunione il Responsabile entrante propone le issue dello sprint, ognuna con assegnatario, ruolo e stima, rispettando il preventivo per ruolo, le preferenze di sprint e il limite orario per membro. Il gruppo le conferma a verbale.
+ Entro due giorni il Responsabile entrante scrive nel Piano di Progetto il preventivo di periodo: ore e costo per ruolo, dalle stime delle issue confermate.

==== Chiusura
Quando: l'ultimo giorno dello sprint. Ingressi: `dati/ore.csv`, le issue dello sprint, il preventivo di periodo, i dati delle misure del periodo. Uscite: le issue non fatte tornate da fare, il consuntivo e il preventivo a finire nel Piano di Progetto, le misure in `piano-di-qualifica/misure.toml` e il Piano di Qualifica aggiornato.

Procedura:
+ Entro l'ultimo giorno ogni membro ha registrato in `dati/ore.csv` tutte le ore dello sprint, con data, ruolo della issue, ore e riferimento alla issue o alla pull request.
+ Le issue non fatte tornano da fare con la stima residua. Per le issue in corso vale la sezione Issue in corso alla chiusura dello sprint.
+ Il Responsabile uscente calcola da `dati/ore.csv` il consuntivo del periodo, in ore e costo per ruolo, e lo confronta con il preventivo di periodo.
+ Il Responsabile uscente calcola il preventivo a finire: le ore e il costo che restano fino alla consegna, rispetto al preventivo della Dichiarazione degli impegni.
+ Il Responsabile uscente scrive consuntivo e preventivo a finire nel Piano di Progetto, con una pull request aperta prima della retrospettiva, e li presenta nella retrospettiva.
+ Chi prende la issue di aggiornamento del Piano di Qualifica raccoglie le misure dello sprint in `piano-di-qualifica/misure.toml` e aggiorna il Piano di Qualifica secondo le sezioni Piano di Qualifica e Raccolta delle misure, aprendo la pull request prima della retrospettiva.

Strumenti: `dati/ruoli.csv`, `dati/ore.csv`, cruscotto, Piano di Progetto, `piano-di-qualifica/misure.toml`, Piano di Qualifica, issue.

=== Issue in corso alla chiusura dello sprint
Una issue non passa a un altro membro a metà lavoro: chi la inizia la chiude, con il ruolo con cui l'ha iniziata (VI-2026-12-29.4). Fa eccezione solo l'indisponibilità, che segue la sua procedura. Poiché il turno operativo dura quanto la issue e `dati/ore.csv` traccia il ruolo per singola issue in modo indipendente dai periodi di `dati/ruoli.csv`, chi lavora a una issue può chiuderla anche a cavallo tra due sprint, senza dover prolungare lo sprint solo per conservare il ruolo operativo.

Quando: alla chiusura di ogni sprint, dallo sprint 3 (VI-2026-12-01.2). Ingressi: le issue in corso e la loro stima residua. Uscite: lo stato delle issue e, se deciso a verbale, `dati/ruoli.csv` aggiornato.

Procedura:
+ Alla chiusura dello sprint chi ha iniziato una issue in corso la porta a termine con il ruolo indicato nella issue, lavorando solo a quella prima di prenderne altre.
+ Se il gruppo decide a verbale di prolungare lo sprint per chiudere attività in corso prima dell'apertura successiva (al più di quattro giorni), il verbale indica le issue in corso e la nuova data di fine.
+ In caso di prolungamento, il Responsabile aggiorna in `dati/ruoli.csv` la fine del periodo dello sprint concluso e l'inizio del successivo, con una pull request; lo sprint successivo comincia il giorno dopo la nuova data di fine e mantiene la fine prevista.
+ Una issue non portata avanti a cavallo tra due sprint, o ancora in corso alla fine dell'eventuale prolungamento, torna da fare con la stima residua.

Strumenti: riunioni, `dati/ruoli.csv`, `dati/ore.csv`, issue.

=== Riunioni
Il gruppo tiene due riunioni interne a settimana su Discord, il martedì alle 17:30 e il venerdì alle 18:00.

Una riunione straordinaria si convoca su Telegram con almeno un giorno di anticipo.

All'apertura di ogni riunione i presenti scelgono il redattore, per disponibilità o di comune accordo. Sono candidati tutti i presenti, tranne il Responsabile, che conduce la riunione.
La scelta rispetta l'equa rotazione fra i membri, prediligendo membri che hanno scritto meno verbali.
Se nessuno si offre e non c'è accordo, il verbale lo scrive il candidato che ne ha scritti meno; a parità, il primo in ordine alfabetico di cognome.

Procedura:
+ Il giorno prima il Responsabile pubblica su Telegram l'ordine del giorno, con i punti e il tempo previsto.
+ Il Responsabile conduce la riunione. Il redattore, scelto in apertura, prende appunti.
+ Per ogni punto il gruppo registra una decisione con la sua motivazione. Per ogni decisione che richiede lavoro il gruppo fissa un'azione, un assegnatario e una scadenza.
+ Il redattore scrive il verbale entro 48 ore, secondo la procedura dei verbali.

=== Comunicazione
- Il gruppo si coordina su Telegram. Il canale serve per avvisi, domande brevi, convocazioni, proporre miglioramenti.
- Le riunioni si tengono su Discord.
- Con proponenti e docenti il gruppo scrive solo dalla casella sw2corporation\@gmail.com, gestita dal Responsabile in carica. La casella inoltra ogni messaggio a tutti i membri.
- Le email ai docenti contengono solo link, mai allegati.
- Le decisioni si prendono in riunione e stanno nei verbali. Una decisione presa in chat va confermata nel verbale successivo.
- Repository, issue, pull request e sito sono pubblici e non contengono corrispondenza privata, cioè email e loro copie, allegati, schermate di chat, indirizzi e numeri personali. La corrispondenza resta nella casella del gruppo. Chi trova materiale privato in uno spazio pubblico lo rimuove, anche dalla cronologia delle modifiche, e avvisa il Responsabile.

=== Tracciamento delle attività
Ogni attività del gruppo è una issue GitHub nella board del progetto. Una issue ha:
- un titolo all'imperativo, che dice cosa fare;
- un assegnatario, un solo membro;
- la scadenza e il ruolo con cui si svolge;
- la stima in ore, dal 2026-11-03;
- l'origine: la decisione del verbale o il documento che la richiede;
- i criteri di accettazione: le condizioni specifiche del prodotto della issue, ognuna verificabile con un sì o con un no.

La issue passa per gli stati della board: da fare, in corso, fatto. Una issue passa a fatto solo quando soddisfa la Definition of Done. Di norma la chiude l'integrazione della pull request. Le etichette distinguono il ruolo, il documento e il tipo di attività; le crea l'Amministratore.

Dal 2026-11-03 ogni membro registra in `dati/ore.csv` le ore produttive per ruolo della issue (data, membro, ruolo, ore e riferimento alla issue o alla pull request) e tiene traccia delle ore di orologio, al più tardi entro l'ultimo giorno dello sprint. Se si verifica un rischio legato alle stime delle ore, il gruppo può decidere a verbale di registrarle ogni settimana. Preventivo di periodo, consuntivo e preventivo a finire seguono la sezione Apertura e chiusura dello sprint.

=== Definition of Done
La Definition of Done dice quando il lavoro è fatto. Il lavoro che non la soddisfa non è fatto: non esiste uno stato "quasi fatto" e il lavoro non fatto non entra nel valore conseguito del periodo. Fatto non vuol dire approvato: l'approvazione del Responsabile autorizza il rilascio di un documento e viene dopo.

Una issue è fatta quando la sua pull request è integrata su `main`. La protezione di `main` permette l'integrazione solo con il controllo `verifica` verde, l'approvazione di un membro diverso dall'autore e tutte le conversazioni risolte. Una issue che non modifica il repository, per esempio un'email o un incontro, è fatta quando riporta l'evidenza del risultato e un altro membro la conferma con un commento. L'evidenza di un'email è una riga con data, oggetto, mittente e destinatari, indicati per nome e senza indirizzi. Chi conferma la issue controlla nella casella del gruppo che l'email esista e corrisponda alla riga.

Una issue che modifica un documento è fatta solo se la versione e la data dell'ultimo aggiornamento del documento sono aggiornate con la modifica, secondo le regole del suo tipo. Il PDF le riporta e il sito le mostra quando il documento è pubblicato. La Lettera di Presentazione ha solo la data; le slide del diario di bordo solo la versione.

Uno sprint è fatto quando ogni sua issue è fatta oppure torna da fare con la stima residua. Una consegna è fatta quando ogni documento consegnato ha la riga di approvazione del Responsabile.

Procedura:
+ Chi apre una issue scrive i criteri di accettazione.
+ Il verificatore approva la pull request solo se il prodotto soddisfa i criteri di accettazione e supera la lista di controllo del suo tipo, nella sezione Verifica. Altrimenti chiede le modifiche.

Chi trova una issue fatta che non soddisfa la Definition of Done la riapre e scrive la condizione mancata. Il gruppo modifica la Definition of Done solo con una decisione a verbale, che vale dall'apertura dello sprint successivo.

Strumenti: protezione di `main` su GitHub, configurata dall'Amministratore; modello di pull request `.github/pull_request_template.md`; workflow `Verifica`. Metriche: MPC-06, MPC-10.

=== Indisponibilità
Quando: un membro sa di non poter finire una o più issue entro la scadenza. Ingressi: le issue del membro. Uscite: le issue riassegnate o tornate da fare.

Procedura:
+ Il membro avvisa il gruppo su Telegram appena lo sa, prima della scadenza. Per ogni issue indica lo stato e la stima residua.
+ Se può, il membro salva nel branch della issue il lavoro già fatto.
+ Entro 24 ore dall'avviso il Responsabile, sentito il gruppo, riassegna ogni issue. Rispetta il monte ore complessivo e il limite orario a persona, indicati nella Dichiarazione degli impegni.
+ Il Responsabile aggiorna nella issue assegnatario, stima residua e, se serve, ruolo. Il nuovo assegnatario registra le ore in `dati/ore.csv` con il ruolo della issue riassegnata.
+ Se nessuno può prendere una issue, la issue torna da fare con la stima residua e il Responsabile ne aggiorna la scadenza.
+ Il verbale della riunione successiva conferma ogni riassegnazione con una decisione e un'azione.

Se l'indisponibile è il Responsabile, a riassegnare provvede l'Amministratore.

Strumenti: Telegram, issue.

== Infrastruttura
#figure(
  table(
    columns: (auto, 1fr, auto),
    table.header([Strumento], [Uso], [Versione]),
    [GitHub], [Organizzazione SW2-Corporation: repository, issue, board, pull request], [--],
    [GitHub Actions], [Workflow `Verifica` e `Pubblicazione`: controlli, test, compilazione e sito], [--],
    [GitHub Pages], [Sito della documentazione, con il cruscotto], [--],
    [Typst], [Compilazione dei documenti con il modello del gruppo], [0.15.1],
    [draw.io], [Disegno dei diagrammi dei casi d'uso via `app.diagrams.net` (sorgenti `.drawio` ed esportazione `.svg` inclusa nei documenti Typst)], [--],
    [Python], [Controlli automatici, test e generazione del sito, senza librerie esterne], [3.11 o successiva],
    [Git], [Controllo di versione, con l'identità del membro], [--],
    [OpenCode], [Agente di harness che carica il plugin di SpecCheck; pacchetto npm `@opencode/cli`], [2.3.2],
    [Interfaccia dei plugin di OpenCode],
    [Scrittura del plugin con `Plugin.define`; pacchetto npm `@opencode/plugin`],
    [2.3.2],

    [CLI di OpenSpec],
    [Sistema di specifiche con cui SpecCheck si integra: generazione e lettura delle modifiche proposte nelle prove e nei progetti di prova (VE-2026-11-17.2, VE-2026-11-17.7); pacchetto npm `@fission-ai/openspec`],
    [2.1.1],

    [TypeScript],
    [Linguaggio del plugin e della logica di SpecCheck, con il controllo dei tipi di `tsc`. Il plugin lo esegue OpenCode, test e controlli li esegue Node.js],
    [7.0.2],

    [Node.js], [Ambiente di esecuzione di test, controlli e CLI; esegue TypeScript senza compilarlo], [26 LTS],
    [npm], [Installazione delle dipendenze con le versioni esatte di `package-lock.json`], [quella di Node.js 26],
    [`@types/node`], [Tipi di Node.js per il controllo dei tipi di `tsc`], [26.6.6],
    [Mermaid],
    [Diagrammi delle decisioni di progettazione, nei blocchi `mermaid` dei file Markdown, e diagrammi dei casi d'uso del modello in `modello-casi-d-uso/`; pacchetto npm `mermaid`, eseguito da mermaid-cli e fissato in `modello-casi-d-uso/package.json`. È anche una dipendenza del prodotto, fissata nel `package.json` della radice: SpecCheck ne usa il parser per leggere i diagrammi dei casi d'uso. GitHub mostra i diagrammi con una sua versione],
    [12.3.0],

    [mermaid-cli],
    [Controllo dei diagrammi Mermaid delle decisioni di progettazione con il comando `mmdc`, eseguito con `npx`. Nel repository del prodotto è una dipendenza della sola cartella `modello-casi-d-uso/`, fissata nel suo `package.json`, non della radice. Al primo avvio scarica un browser senza interfaccia; pacchetto npm `@mermaid-js/mermaid-cli`],
    [12.2.0],

    [bash], [Esecuzione dello script `installa.sh` su Linux e macOS; su Windows si usa il bash di Git], [--],

    [Claude], [Strumento di IA generativa di Anthropic, di supporto al lavoro secondo la sezione Uso dell'IA generativa. Il modello usato si scrive nella pull request], [--],
    [Gemini], [Strumento di IA generativa di Google, con le stesse regole di Claude], [--],

    [Discord], [Riunioni], [--],
    [Telegram], [Coordinamento interno], [--],
    [Casella email del gruppo], [Comunicazioni con proponenti e docenti], [--],
  ),
  caption: [Strumenti del gruppo],
)

Ogni membro installa Git, Typst e Python, clona il repository della documentazione e imposta nome e cognome nella configurazione git del clone. Il file `README.md` del repository spiega i comandi: `make` compila i documenti, `make verifica` esegue i controlli, `make test` esegue i test, `make sito` genera il sito in locale.

Per il repository del prodotto ogni membro installa anche Node.js 26. Il file `.npmrc` del repository contiene `engine-strict=true`, così npm non installa le dipendenze con una versione di Node.js diversa. Nel clone il membro esegue `npm ci`, che installa OpenCode, la CLI di OpenSpec, TypeScript e `@types/node` nelle versioni della tabella. Avvia OpenCode dal clone con `npm run opencode`, che usa la versione fissata e non un'eventuale installazione globale. Il file `README.md` del repository del prodotto spiega i comandi.

Chi introduce uno strumento nuovo scrive prima la norma che ne regola l'uso in questo documento. Uno strumento usato solo in una prova, che il repository non installa, non entra nella tabella: lo riportano, con la versione, il resoconto della prova e le fonti della decisione di progettazione che la cita.

=== Uso dell'IA generativa
Quando: ogni volta che un membro usa uno strumento di intelligenza artificiale (IA) generativa per produrre, modificare o verificare un prodotto del gruppo. Ingressi: la issue con i criteri di accettazione. Uscite: il prodotto verificato e la dichiarazione d'uso nella pull request.

L'IA è uno strumento di supporto: non sostituisce l'autore né il verificatore (VI-2026-12-11.1). Questa sezione riguarda l'IA come strumento di lavoro. I modelli LLM usati da SpecCheck e nelle sue prove seguono la sezione Codifica del PoC.

Regole:
- Si usano solo gli strumenti di IA della tabella degli strumenti.
- L'autore risponde del risultato come se lo avesse scritto da solo: lo rilegge per intero, lo corregge e sa spiegarne ogni parte.
- Requisiti, decisioni e scelte di progettazione restano al gruppo. L'IA può proporre alternative, ma non è una fonte: ogni affermazione si controlla sulla fonte originale.
- La verifica resta affidata a un membro diverso dall'autore. Il verificatore può usare l'IA come aiuto, ma controlla il prodotto di persona e risponde dell'esito.
- Il codice prodotto con l'IA segue le stesse regole di codifica e supera gli stessi test.
- Allo strumento non si danno segreti, corrispondenza privata né dati personali. La regola vale anche per i file che lo strumento legge da solo.

Procedura:
+ L'autore usa lo strumento, poi rilegge il risultato e lo prova o lo confronta con le fonti.
+ Nella pull request l'autore compila la dichiarazione d'uso: strumento e modello, uso fatto con le parti interessate, controlli svolti sul risultato. Se non ha usato l'IA scrive "nessun uso".
+ Il verificatore controlla che la dichiarazione sia completa e può chiedere all'autore di spiegare qualunque parte. Senza dichiarazione completa non approva la pull request.

La dichiarazione è obbligatoria per ogni pull request integrata dopo l'entrata di questa norma su `main`, anche se aperta prima.

Strumenti: strumenti di IA della tabella, modello di pull request. Metriche: MPC-19.

== Miglioramento

=== Scopo e aspettative
Il miglioramento valuta e corregge il modo di lavorare del gruppo per tutta la durata del progetto. Ha le tre attività di ISO/IEC 12207:1995: la definizione dei processi, cioè queste norme; la valutazione dei processi, nella retrospettiva di ogni sprint; il miglioramento, con il ciclo PDCA (Plan, Do, Check, Act). Il gruppo si aspetta che ogni modifica a un processo nasca da un problema documentato, abbia un obiettivo misurabile, sia approvata a verbale, entri in queste norme e sia verificata dopo l'uso.

Il ciclo PDCA agisce solo sui processi definiti in queste norme, mai sui prodotti. Ha quattro fasi:
- Plan: il gruppo trova la causa del problema e sceglie una modifica al processo, con un obiettivo e la metrica che lo misura;
- Do: la modifica entra in queste norme e il gruppo la applica;
- Check: nella retrospettiva dello sprint previsto il gruppo misura l'effetto e lo confronta con l'obiettivo;
- Act: il gruppo conferma la modifica, la corregge con un nuovo ciclo oppure la toglie.

Un ciclo prende l'identificativo della decisione a verbale che lo apre.

=== Fonti dei miglioramenti
Un ciclo parte da una di queste fonti:
- la retrospettiva di uno sprint;
- una metrica di processo o un indicatore del cruscotto fuori soglia;
- un rilievo del committente o del proponente sul modo di lavorare del gruppo, per esempio dopo una revisione di avanzamento;
- un problema segnalato da un membro durante il lavoro, come una norma ambigua o una procedura che blocca il lavoro;
- un problema che si ripete nei prodotti, per esempio lo stesso errore trovato in più verifiche, quando la causa sta in un processo.

Chi propone un miglioramento lo scrive su Telegram e lo aggiunge all'elenco delle proposte nel repository `lavoro`.

Un rilievo sul modo di lavorare riceve una risposta nel verbale della riunione successiva. Il gruppo lo recepisce con un ciclo oppure lo respinge con una motivazione.

=== Valutazione dei processi
Quando: nella retrospettiva, cioè nella prima riunione di ogni sprint, sullo sprint appena concluso. Ingressi: il cruscotto, le metriche di processo, le proposte ricevute e i cicli previsti per quella retrospettiva. Uscite: il punto di retrospettiva del verbale, con decisioni e azioni.

Procedura:
+ Il Responsabile mette la retrospettiva al primo punto dell'ordine del giorno. Vi elenca le proposte presenti nell'elenco nel repository `lavoro` e i cicli da verificare.
+ Il Responsabile dello sprint concluso presenta il cruscotto e le metriche di processo fuori soglia.
+ Ogni membro dice cosa ha funzionato e cosa no nel modo di lavorare, e perché.
+ Il gruppo verifica i cicli previsti per la retrospettiva, con la procedura del ciclo di miglioramento.
+ Per ogni problema di processo il gruppo cerca la causa. Poi apre un ciclo, rimanda il problema alla retrospettiva successiva oppure lo scarta. Un rinvio o uno scarto ha sempre una motivazione.
+ Il redattore riporta nella sintesi del punto cosa ha funzionato, cosa no e le cause trovate.

Strumenti: Discord, cruscotto, verbali.

=== Ciclo di miglioramento
Quando: per ogni problema di processo che il gruppo decide di affrontare. Ingressi: il problema e la sua evidenza. Uscite: la decisione a verbale, queste norme aggiornate e l'esito della verifica.

Procedura:
+ Ogni membro può proporre un miglioramento in qualsiasi momento. Scrive su Telegram il processo, il problema con la sua evidenza e la modifica proposta.
+ Il Responsabile mette la proposta all'ordine del giorno della prima riunione utile.
+ Il gruppo discute la proposta e cerca la causa del problema. Se la approva, il verbale registra una decisione. Il testo indica il processo, la modifica, l'obiettivo con la sua metrica, chi misura il ciclo e lo sprint nella cui retrospettiva si verifica (VI-2026-12-29.2). La motivazione riporta il problema e la sua evidenza.
+ La decisione genera l'azione che aggiorna queste norme. La issue ha l'etichetta "miglioramento" e di norma va all'Amministratore.
+ L'assegnatario segue la procedura per scrivere un documento con registro. La descrizione della riga del registro cita la decisione.
+ La modifica vale dall'integrazione su `main`, salvo una data diversa fissata dalla decisione o da queste norme.
+ A metà sprint il membro incaricato esegue una prima misura intermedia della metrica e la condivide con il gruppo, così da correggere eventuali scostamenti prima della chiusura dello sprint (VI-2026-12-29.2).
+ Nella retrospettiva dello sprint previsto per la verifica il Responsabile mette il ciclo all'ordine del giorno. Il gruppo misura la metrica e la confronta con l'obiettivo.
+ Una nuova decisione registra l'esito e cita quella del ciclo. Se l'obiettivo è raggiunto, la modifica resta. Altrimenti il gruppo apre un nuovo ciclo oppure toglie la modifica da queste norme, con un'azione e la sua issue.

Se un problema di processo blocca il lavoro e non può aspettare la riunione, il Responsabile decide una misura temporanea e la comunica su Telegram. Il verbale della riunione successiva la conferma con una decisione, che apre il ciclo.

Una correzione di queste norme che non cambia il modo di lavorare, come un errore di scrittura, non richiede un ciclo. Segue la sola procedura per scrivere un documento con registro.

Il Piano di Qualifica elenca i cicli aperti e chiusi, con decisione, obiettivo, metrica, retrospettiva prevista per la verifica ed esito.

Strumenti: Telegram, verbali, issue con l'etichetta "miglioramento", repository della documentazione. Metriche: MPC-07, MPC-08.

== Formazione
Ogni membro impara uno strumento prima di usarlo nel progetto. La fonte principale è la documentazione ufficiale dello strumento e il `README.md` del repository. Chi conosce già uno strumento prepara una breve sessione per gli altri, nella riunione in cui lo strumento viene adottato. Le lezioni del corso sono la fonte per i processi e i documenti.

= Metriche
Le metriche di processo hanno codice MPC-nn, quelle di prodotto MPD-nn. I codici sono unici e non si riusano.

Le soglie di processo e degli indici economici stanno solo in `dati/gruppo.toml` (VI-2026-12-01.17). Il cruscotto e i controlli automatici le leggono da lì e il Piano di Qualifica le riporta. I vincoli fissi, come il limite di 95 ore per membro e il costo aggiudicato, non sono soglie: li controllano direttamente gli strumenti. Le soglie di prodotto stanno nei requisiti di qualità e prestazionali dell'Analisi dei Requisiti (per esempio RV-19 per l'80% di copertura delle righe), mentre i limiti più severi dei controlli automatici sul repository del prodotto sono riportati nella tabella sulle metriche di test.

#figure(
  table(
    columns: (auto, 1fr, 1.4fr, 1fr, 1.5fr),
    table.header([Codice], [Nome], [Formula], [Scopo], [Strumento]),
    [MPC-01],
    [Puntualità dei verbali],
    [Ore tra la fine della riunione e l'apertura della pull request del verbale. Nello sprint il valore aggregato è il caso peggiore (massimo), eventualmente affiancato dalla mediana],
    [Verbali scritti entro 48 ore],
    [Orari del verbale e della pull request],

    [MPC-02],
    [Tempo di ciclo delle pull request],
    [Ore tra il momento in cui una pull request è pronta per la verifica e la sua integrazione: per le pull request aperte come bozza (`draft`) il conteggio parte dall'uscita dallo stato di bozza. Nello sprint il valore aggregato è il caso peggiore (massimo), affiancato dalla mediana],
    [Verifiche rapide, lavoro non bloccato],
    [GitHub],

    [MPC-03],
    [Indice di leggibilità],
    [89 + (300 × frasi − 10 × lettere) / parole, per documento. Nello sprint il valore aggregato è il caso peggiore (minimo), eventualmente affiancato dalla mediana],
    [Documenti leggibili],
    [`strumenti/verifica.py`],

    [MPC-04],
    [Azioni tracciate],
    [Azioni dei verbali con issue / azioni totali],
    [Nessuna azione fuori dal tracciamento],
    [`strumenti/verifica.py`],

    [MPC-05],
    [Errori dei controlli automatici],
    [Numero di esecuzioni del workflow fallite per errori reali dei controlli su `main`, escludendo timeout e annullamenti dovuti all'infrastruttura dei runner non imputabili alle modifiche del repository],
    [Repository sempre conforme alle norme],
    [Workflow `Verifica`],

    [MPC-06],
    [Issue riaperte],
    [Issue riaperte nel periodo / issue fatte nel periodo],
    [Nessun lavoro dichiarato fatto senza esserlo],
    [Eventi delle issue su GitHub],

    [MPC-07],
    [Cicli di miglioramento verificati],
    [Cicli con l'esito a verbale entro la retrospettiva prevista / cicli la cui retrospettiva di verifica si è svolta],
    [Nessuna modifica ai processi senza misura dell'effetto],
    [Verbali],

    [MPC-08],
    [Cicli di miglioramento efficaci],
    [Cicli chiusi con l'obiettivo raggiunto / cicli chiusi],
    [Modifiche ai processi utili],
    [Verbali],

    [MPC-09],
    [Copertura della baseline tecnologica],
    [Tecnologie, librerie e modelli LLM del PoC con una decisione di progettazione accettata / tecnologie, librerie e modelli LLM del PoC],
    [Nessuna scelta tecnologica senza motivazione],
    [`package.json` del prodotto, tabella degli strumenti, cartella `decisioni/`],

    [MPC-10],
    [Valore conseguito (EV)],
    [Cumulato dall'avvio: (somma delle `ore_previste` delle attività concluse di `dati/pianificazione.toml` / ore previste totali del preventivo) × BAC, dove BAC è il costo aggiudicato. Un'attività conta solo quando ha `fine_effettiva` (regola 0/100); le attività non contabilizzate hanno `ore_previste = 0` e la somma delle attività di una fase coincide con le `ore_previste` della fase],
    [Lavoro pianificato effettivamente completato, misurato in euro sul preventivo, indipendente dalle stime delle singole issue],
    [`dati/pianificazione.toml`, `dati/gruppo.toml`, `dati/preventivo.toml`],

    [MPC-11],
    [Giorni usati e previsti],
    [Previsti: dall'inizio alla fine previsti. Usati: dall'inizio effettivo alla fine effettiva, oppure a oggi se la voce non è conclusa. Estremi inclusi, per fase e per attività],
    [Durata reale a confronto con il piano],
    [`strumenti/sito.py`, date di `dati/pianificazione.toml`],

    [MPC-12],
    [Ore consumate],
    [Somma delle ore di `dati/ore.csv` fino a oggi: in totale, per ruolo, per membro, per fase nel suo periodo effettivo e per periodo di `dati/ruoli.csv`],
    [Lavoro speso],
    [`strumenti/sito.py`],

    [MPC-13],
    [Ore previste a oggi],
    [Somma, sulle fasi con l'inizio previsto entro oggi, delle ore previste della fase × giorni dall'inizio previsto a oggi, al massimo i giorni previsti, / giorni previsti],
    [Ore che il piano prevede spese fino a oggi],
    [`strumenti/sito.py`, ore previste di `dati/pianificazione.toml`],

    [MPC-14],
    [Scostamento delle ore],
    [(ore consumate − ore previste a oggi) / ore previste a oggi × 100],
    [Ritmo di lavoro vicino al piano],
    [`strumenti/sito.py`],

    [MPC-15],
    [Costo consuntivo],
    [Somma delle ore consumate × la tariffa del ruolo: in totale, per ruolo e per periodo. Residui: costo preventivato − costo consuntivo e costo aggiudicato − costo consuntivo],
    [Spesa entro il costo aggiudicato],
    [`strumenti/sito.py`, tariffe di `dati/preventivo.toml`],

    [MPC-16],
    [Voci in ritardo],
    [Attività non concluse oltre la fine prevista o non iniziate oltre l'inizio previsto, più milestone non raggiunte oltre la data prevista],
    [Ritardi visti subito],
    [`strumenti/sito.py`, date di `dati/pianificazione.toml`],

    [MPC-17],
    [Ore per membro],
    [Ore consumate dal membro / ore della sua ripartizione × 100. Residue: ripartizione − ore consumate. La soglia al 100% della ripartizione funge da margine preventivo per compensare gli scostamenti prima di raggiungere il tetto fisso di 95 ore (VI-2026-11-03.2). Nello sprint il valore aggregato è il caso peggiore tra i membri (massimo), eventualmente affiancato dalla mediana],
    [Tenere ogni membro entro la ripartizione prevista e sempre sotto il limite fisso di 95 ore],
    [`strumenti/sito.py`, ripartizione di `dati/preventivo.toml`],

    [MPC-18],
    [Avanzamento],
    [Attività con la fine effettiva / attività, e milestone con la data effettiva / milestone: in totale e per fase],
    [Lavoro pianificato già concluso],
    [`strumenti/sito.py`, date di `dati/pianificazione.toml`],

    [MPC-19],
    [Uso dell'IA dichiarato],
    [Pull request integrate nel periodo con la dichiarazione d'uso dell'IA completa / pull request integrate nel periodo × 100, nei repository della documentazione e del prodotto],
    [Uso dell'IA tracciato e verificato],
    [Descrizioni delle pull request su GitHub],
  ),
  caption: [Metriche di processo definite],
)

Le metriche da MPC-11 a MPC-18 sono le misure del cruscotto e della pagina Pianificazione del sito, con le formule di `strumenti/sito.py`.

== Indici di costo e di avanzamento (EVM)
Gli indici economici e di avanzamento (Earned Value Management, EVM) sono calcolati in modo cumulativo dall'avvio a partire da MPC-10, MPC-13 e MPC-15. Le soglie minime di CPI e SPI stanno in `dati/gruppo.toml`. Il calcolo effettivo richiede che ogni attività in `dati/pianificazione.toml` riporti `ore_previste` e che le attività lunghe siano suddivise in parti verificabili.

#figure(
  table(
    columns: (auto, 1fr, 1.8fr, 1fr),
    table.header([Sigla], [Nome], [Formula], [Soglia / Scopo]),
    [PV], [Valore pianificato], [(MPC-13 / ore previste totali) × BAC], [Budget previsto a oggi],
    [AC], [Costo effettivo], [MPC-15 (costo consuntivo cumulato)], [Spesa reale a oggi],
    [EV], [Valore conseguito], [MPC-10 (`ore_previste` attività concluse / totali × BAC)], [Valore del lavoro concluso],
    [CV], [Scostamento di costo], [EV − AC], [≥ 0 (spesa entro il valore)],
    [SV], [Scostamento di tempi], [EV − PV], [≥ 0 (avanzamento in linea)],
    [CPI], [Indice di prestazione dei costi], [EV / AC], [`gruppo.soglie.cpi` (≥ 0,95)],
    [SPI], [Indice di prestazione temporale], [EV / PV], [`gruppo.soglie.spi` (≥ 0,95)],
  ),
  caption: [Indici EVM e collegamento con le metriche MPC],
)

== Metriche sui test e sulla copertura
Il Piano di Qualifica registra in `piano-di-qualifica/misure.toml` (`[sprint.test]`) le misure raccolte sull'ultima integrazione di sprint su `main` del repository del prodotto. Il requisito RV-19 fissa la soglia minima contrattuale di copertura delle righe (≥ 80%), mentre i controlli automatici di `speccheck` applicano soglie interne più severe su righe, funzioni e rami.

#figure(
  table(
    columns: (1.2fr, 1.6fr, 1.2fr),
    table.header([Misura], [Definizione], [Obiettivo / Soglia]),
    [Copertura requisiti (T)], [Requisiti con metodo T citati da almeno un test (totale, PoC e obbligatori)], [100% PoC in RTB; 100% obbligatori in PB],
    [Test eseguiti e superati], [Conteggio dei test automatici eseguiti e superati sul totale eseguito], [100% dei test eseguiti superati],
    [Copertura delle righe], [Percentuale di righe di codice coperte dai test automatici], [≥ 90% (CI `speccheck`); ≥ 80% (RV-19)],
    [Copertura delle funzioni], [Percentuale di funzioni coperte dai test automatici], [≥ 90% (CI `speccheck`)],
    [Copertura dei rami], [Percentuale di rami logici coperti dai test automatici], [≥ 80% (CI `speccheck`)],
  ),
  caption: [Metriche sui test e sulla copertura del prodotto],
)
