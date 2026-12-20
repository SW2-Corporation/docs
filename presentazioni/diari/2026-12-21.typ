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
  *Fatto*
  - Norme: IA e decisioni (\#441, \#444); Analisi dei Requisiti (\#404, \#454, \#461)
  - PoC 0.1.1 (\#445) e decisione 05 sulla lettura degli ingressi dell'MVP (\#376)

  *Da fare: piano fino al 2027-01-31*
  - Fino al 2026-12-28 (sprint 4, 72~h previste): Piano di Qualifica (\#446), decisioni accettate (\#443) e ore dello sprint 3 (\#451), per la candidatura alla RTB
  - 2026-12-29 -- 2027-01-11 (sprint 5, 36~h): retrospettiva il 2026-12-29; colloquio RTB previsto il 2027-01-08, solo dopo il semaforo verde; avvio della PB il 2027-01-11
  - 2027-01-12 -- 2027-02-08 (sprint 6--7, 36~h a sprint): avvio dell'MVP il 2027-01-18, Norme per codifica e test entro il 2027-01-22, Specifica Tecnica
  - Sprint 5--7 in sessione d'esami: circa 3~h settimanali a persona
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - Non abbiamo ancora presentato la candidatura alla RTB, prevista il 2026-12-11: slitta anche il semaforo del prof. Cardin, che avevamo previsto il 2026-12-21. Per presentarla completiamo Piano di Qualifica (\#446, entro il 2026-12-28), decisioni accettate (\#443) e ore dello sprint 3 (\#451); manca anche l'incontro con Zucchetti
  - Quattro azioni del 2026-12-11 scadute il 2026-12-18 e aperte: \#442, \#443, \#451, \#452
  - In speccheck dal 2026-12-15 al 2026-12-19 non si è integrato nulla: delle 20 pull request aperte da Davide Baraldo il 2026-12-18, le prime sono entrate il 2026-12-20

  *Dubbi*
  - Metriche di prodotto decise il 2026-12-01: con un modello LLM che non risponde sempre uguale, basta la media di più esecuzioni o serve una soglia sulla variabilità?
]

#slide(titolo: "Situazione di gruppo e costi")[
  *Situazione di gruppo*
  - Sprint 3 prolungato fino al 2026-12-18; nello sprint 4 Davide Baraldo è Responsabile, Matteo Bellato e Oussama Mahdi sono i Verificatori (\#463)

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali, ma le ore registrate si fermano al 2026-11-29: mancano quelle dal 2026-11-30 in poi (\#451)
  - PoC completo (0.1.1) e codice dell'MVP in verifica; per la RTB mancano Piano di Qualifica, decisioni accettate, ore dello sprint 3 e incontro con Zucchetti
]
