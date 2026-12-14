#import "/modello/slide.typ": presentazione, slide
#import "/modello/comuni.typ": costo-consuntivo, euro

#let costo-aggiudicato = toml("/dati/gruppo.toml").progetto.costo_aggiudicato

#show: presentazione.with(
  evento: "Diario di bordo",
  data: "2026-12-14",
  versione: "1.0.0",
  aggiornato: "2026-12-14",
  titolo: "Da 2026-12-07 a 2026-12-13",
)

#slide(titolo: "Fatto e da fare")[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Fatto*
      - Piano di Progetto per C9 (\#131)
      - Norme: fornitura, sprint, rischi, qualità e verbali esterni (\#186, \#182, \#181, \#180, \#177)
      - PoC, versione 0.1.0: verifica di un change e prove su TypeScript (\#142, \#157, \#389)
      - Progetto di prova con discrepanze note (\#144)
    ],
    [
      *Da fare*
      - 2026-12-14: chiusura dello sprint 3, decisioni di progettazione accettate (\#443) e soglie delle metriche (\#447)
      - 2026-12-15: avvio dello sprint 4, ruoli più flessibili (\#442) e nuova data della candidatura alla RTB
      - 2026-12-18: Piano di Qualifica (\#446) e norma sull'uso dell'IA generativa (\#441)
      - 2026-12-21: piano di attività fino al 2027-01-31, con impegno e milestone
    ],
  )
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - Piano di Qualifica in ritardo: la candidatura alla RTB, prevista per il 2026-12-11, slitta
  - Un membro del gruppo ha combattuto una feroce battaglia contro l'influenza

  *Dubbi*
  - Possiamo rendere i ruoli dinamici già adesso, prima di aver completato il giro? Ogni attività avrebbe un ruolo: su GitHub è assegnata di default a chi lo ricopre, ma può svolgerla anche un altro membro
]

#slide(titolo: "Situazione di gruppo e costi")[
  *Situazione di gruppo*
  - Tutti presenti alla riunione del 2026-12-11

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali (ore registrate fino al 2026-11-29)
  - Prime versioni di Analisi dei Requisiti e Piano di Progetto pronte, PoC a buon punto; per la RTB manca il Piano di Qualifica
]
