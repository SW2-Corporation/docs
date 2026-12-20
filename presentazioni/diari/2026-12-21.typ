#import "/modello/slide.typ": presentazione, slide
#import "/modello/comuni.typ": costo-consuntivo, euro

#let costo-aggiudicato = toml("/dati/gruppo.toml").progetto.costo_aggiudicato

#show: presentazione.with(
  evento: "Diario di bordo",
  data: "2026-12-21",
  versione: "1.0.0",
  aggiornato: "2026-12-20",
  titolo: "Da 2026-12-14 a 2026-12-20",
)

#slide(titolo: "Fatto e da fare")[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Fatto*
      - Norme: uso dell'IA e stato delle decisioni (\#441, \#444)
      - Analisi dei Requisiti: UC10, change e assunzioni (\#404, \#454, \#461)
      - PoC 0.1.1 (\#445) e decisione 05 sulla lettura degli ingressi dell'MVP (\#376)
      - In verifica: 20 pull request di speccheck, quasi tutte sulla decisione 05 (\#456, \#457, \#468--\#484)
    ],
    [
      *Da fare*
      - 2026-12-28: Piano di Qualifica (\#446), da cui dipende la nuova data della candidatura alla RTB
      - 2026-12-29: retrospettiva, con la verifica della norma sull'IA (VI-2026-12-11.1)
      - 2026-12-29 -- 2027-02-08 (sprint 5--7): sessione d'esami, circa 3~h settimanali a persona
    ],
  )
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - La candidatura alla RTB, prevista il 2026-12-11, aspetta il Piano di Qualifica (\#446) e non ha una nuova data: slitta anche il semaforo del prof. Cardin, previsto il 2026-12-21
  - Cinque azioni del verbale del 2026-12-11 sono scadute e ancora aperte: turni (\#442), decisioni (\#443), soglie (\#447), ore (\#451), incongruenze delle Norme (\#452)
  - In speccheck 22 pull request attendono la verifica, 20 di Davide Baraldo aperte il 2026-12-18; dopo il 2026-12-14 non si è integrato nulla

  *Dubbi*
  - Le metriche di prodotto misurano la quota di discrepanze note che SpecCheck trova nel progetto di prova, ma il modello LLM non risponde sempre allo stesso modo: basta la media di più esecuzioni, o serve una soglia anche sulla variabilità?
]

#slide(titolo: "Situazione di gruppo e costi")[
  *Situazione di gruppo*
  - Sprint 3 prolungato fino al 2026-12-18; nello sprint 4 Davide Baraldo è Responsabile, Matteo Bellato e Oussama Mahdi sono i due Verificatori per la coda delle verifiche (turni nella PR \#465, non ancora su main)

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali, ma le ore registrate si fermano al 2026-11-29: mancano quelle dal 2026-11-30 in poi (\#451)
  - PoC completo (0.1.1) e codice dell'MVP in verifica; per la RTB mancano Piano di Qualifica, decisioni di progettazione accettate e incontro con Zucchetti
]
