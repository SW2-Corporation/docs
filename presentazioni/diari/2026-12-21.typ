#import "/modello/slide.typ": presentazione, slide
#import "/modello/comuni.typ": costo-consuntivo, euro

#let costo-aggiudicato = toml("/dati/gruppo.toml").progetto.costo_aggiudicato

#show: presentazione.with(
  evento: "Diario di bordo",
  data: "2026-12-21",
  versione: "1.0.0",
  aggiornato: "2026-12-19",
  titolo: "Da 2026-12-14 a 2026-12-20",
)

#slide(titolo: "Fatto e da fare")[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Fatto*
      - Norme: IA generativa e decisioni di progettazione (\#441, \#444)
      - Analisi dei Requisiti: UC7.2/UC8.2, roadmap OpenSpec, riferimenti e assunzioni (\#404, \#454, \#461)
      - PoC 0.1.1 e progettazione della lettura degli ingressi (\#445, \#376)
      - Verbale esterno 2026-11-26 di Zucchetti (PR \#371); sprint 3 esteso al 2026-12-18
    ],
    [
      *Da fare*
      - 2026-12-28: Piano di Qualifica per la RTB (\#446)
      - 2026-12-29 -- 2027-02-08 (sprint 5--7): intensità ridotta per la sessione d'esami, circa 3 h settimanali a persona
      - 2027-01-08: colloquio RTB con Vardanega, se il semaforo del prof. Cardin è verde
    ],
  )
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - La candidatura alla RTB, prevista per il 2026-12-11, non risulta ancora presentata: manca il Piano di Qualifica (\#446). Oggi era previsto il semaforo del prof. Cardin
  - Sei azioni del verbale del 2026-12-11 sono scadute (2026-12-18) e restano aperte: ruoli/ore (\#463, \#451, PR \#465), turni (\#442), decisioni (\#443), soglie (\#447, PR \#459), incongruenze (\#452)
  - In speccheck restano 23 pull request aperte in attesa di verifica, con un solo Verificatore nello sprint 3: la coda si allunga

  *Dubbi*
  - Con la candidatura ancora da presentare, il colloquio RTB con Vardanega del 2027-01-08 resta confermato, o si sposta insieme al semaforo?
]

#slide(titolo: "Situazione di gruppo e costi")[
  *Situazione di gruppo*
  - Davide Baraldo è Responsabile dal 2026-12-19 per lo sprint 4; i nuovi periodi non sono ancora su main (pull request \#465)
  - Nello sprint 4 ci sono due Verificatori, Matteo Bellato e Oussama Mahdi, per smaltire la coda delle verifiche

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali (ore registrate fino al 2026-11-29)
  - Analisi dei Requisiti e PoC avanzano; per la RTB mancano il Piano di Qualifica, le decisioni accettate di speccheck e l'aggiornamento di ruoli e ore
]
