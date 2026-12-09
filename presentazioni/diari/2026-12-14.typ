#import "/modello/slide.typ": presentazione, slide
#import "/modello/comuni.typ": costo-consuntivo, euro

#let costo-aggiudicato = toml("/dati/gruppo.toml").progetto.costo_aggiudicato

#show: presentazione.with(
  evento: "Diario di bordo",
  data: "2026-12-14",
  versione: "1.0.0",
  aggiornato: "2026-12-09",
  titolo: "Da 2026-12-07 a 2026-12-13",
)

#slide(titolo: "Fatto e da fare")[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Fatto*
      - Piano di Progetto per C9 (\#131)
      - Progetto di prova con discrepanze note (\#144)
      - Norme: incontri con il proponente e candidatura alle revisioni (\#186)
      - PoC: lettura dei diagrammi e verifica di un change (23 PR in speccheck)
    ],
    [
      *Da fare*
      - 2026-12-11: candidatura alla RTB, se i prodotti sono pronti
      - 2026-12-14: chiusura dello sprint 3, con consuntivo e rischi
      - 2026-12-15: retrospettiva e avvio dello sprint 4
      - 2027-01-08: colloquio RTB
    ],
  )
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - Molte norme promesse da scrivere nello stesso sprint: alcune issue sono in ritardo e le riassegniamo
  - Ore non registrate con regolarità: il consuntivo si aggiorna solo a fine sprint

  *Dubbi*
  - Per la RTB il Piano di Qualifica deve già riportare metriche misurate, o bastano le soglie?
  - Registrare le ore a fine sprint, invece che ogni settimana, basta per il controllo dei costi?
]

#slide(titolo: "Periodo senza lezioni e costi")[
  *Come lavoreremo*
  - Sprint 4 (2026-12-15 -- 2026-12-28): correzioni dopo il semaforo della RTB, senza Amministratore per le festività
  - Sprint 5 -- 7 (2026-12-29 -- 2027-02-08): circa 3 ore settimanali a persona per la sessione d'esami; colloquio RTB e avvio della progettazione
  - Riunioni e issue continuano a distanza, come durante le lezioni

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali (ore registrate fino al 2026-11-29)
  - PoC e Analisi dei Requisiti avanzano verso la RTB; restano da chiudere alcune norme
]
