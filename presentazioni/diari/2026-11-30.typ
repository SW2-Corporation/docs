#import "/modello/slide.typ": presentazione, slide
#import "/modello/comuni.typ": costo-consuntivo, euro

#let costo-aggiudicato = toml("/dati/gruppo.toml").progetto.costo_aggiudicato

#show: presentazione.with(
  evento: "Diario di bordo",
  data: "2026-11-30",
  versione: "1.0.0",
  aggiornato: "2026-11-29",
  titolo: "Da 2026-11-23 a 2026-11-29",
)

#slide(titolo: "Fatto e da fare")[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Fatto*
      - Aggiornate Norme di Progetto e dati del gruppo per C9 (\#145, \#150, \#151, \#152)
      - Dichiarazione degli impegni per C9 pronta e verificata: 523~h e 10.330~€ (\#132, PR \#155)
      - Secondo incontro con Zucchetti del 2026-11-26 (PR \#160)
      - Avviati Piano di Progetto, Piano di Qualifica, progetto di prova (\#144) e scelta dei diagrammi (\#141)
    ],
    [
      *Da fare*
      - 2026-11-30: chiudere lo sprint 2 con Piano di Progetto (\#131) e consuntivo ore C9
      - 2026-12-01: avvio dello sprint 3 (84~h previste), prototipo PoC (\#142, \#157) e Analisi dei Requisiti (\#161)
      - 2026-12-11: finestra prevista per la candidatura RTB (a maturità raggiunta dei prodotti)
      - 2027-03-19: consegna finale
    ],
  )
]

#slide(titolo: "Difficoltà e dubbi")[
  *Difficoltà*
  - Esprimere requisiti misurabili su C9 mentre i vincoli emergono dal PoC
  - Tenere allineati documenti e verifiche dopo il cambio di capitolato
  - Separare issue e repository pubblici da bozze, esempi e mail private

  *Dubbi*
  - Come esprimere nell'Analisi dei Requisiti i requisiti obbligatori rispetto a ciò che il PoC sta ancora verificando?
  - Per il PoC in RTB, va bene validare su un progetto di prova inventato a discrepanze note concordate col proponente?
]

#slide(titolo: "Situazione di gruppo e costi")[
  *Situazione di gruppo*
  - Collaborazione attiva tra documentazione e prime prove di codice (5 su 6 presenti all'incontro con Zucchetti)
  - Con lo sprint 3 ruotano tutti i ruoli (Alessandro Paduret Responsabile), distribuendo meglio il carico delle verifiche

  *Costi e avanzamento*
  - Costo registrato: #euro(costo-consuntivo()) su #euro(costo-aggiudicato) totali (stima parziale su 42~h pianificate dal 2026-11-24, da confermare a chiusura sprint il 2026-11-30)
  - Avanzamento: completate le basi su norme, impegni e perimetro con il proponente; ora priorità alla qualità di Analisi dei Requisiti e PoC prima della candidatura RTB
]
