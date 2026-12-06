# Live Poll

Sondaggi live da proiettare come overlay in OBS Studio. Il pubblico vota scrivendo
la lettera della risposta in chat (Teams, YouTube, ecc.); i messaggi arrivano
tramite Social Stream Ninja.

## Avvio

Doppio clic su `Avvia Live Poll.command`, oppure:

    node server.js

- Pannello di regia: http://127.0.0.1:4330/
- Overlay per OBS:   http://127.0.0.1:4330/overlay

Non ci sono dipendenze da installare. Sondaggi e impostazioni sono salvati in
`data/polls.json`; i voti restano in memoria fino al riavvio del server.

## Configurazione

1. In OBS aggiungi una sorgente **Browser** con URL `http://127.0.0.1:4330/overlay`,
   1920 x 1080. Lo sfondo è trasparente.
2. Nel pannello, sezione Impostazioni, inserisci l'**ID sessione** di Social Stream
   Ninja (la parte dopo `session=` nei suoi link).
3. Scegli la **Lingua dell'overlay** (Italiano o English): traduce i testi predefiniti
   mostrati al pubblico, come l'invito a rispondere in chat e il conteggio dei voti.
4. Crea i sondaggi: a mano oppure incollando il testo "Domanda: ... * A. ... * B. ...".

È l'overlay aperto in OBS a ricevere la chat e a inoltrare i voti al server.
Ascolta entrambi i canali di Social Stream Ninja: quello diretto (P2P) e il relay
WebSocket usato quando nell'estensione è attivo `server2`. Nel campo ID sessione
puoi incollare anche il link intero: viene tenuto solo l'ID.

## Come vengono contati i voti

- Un messaggio vale come voto solo se contiene unicamente una lettera valida:
  `a`, `B`, `c)`, `D.`
- Un voto per persona: chi riscrive cambia il proprio voto.
- I voti contano solo a votazione aperta. "Mostra domanda" la apre da sola.

## Sondaggio rapido (solo lettere)

Per le domande già mostrate nelle slide: l'overlay mostra solo le lettere, grandi,
con le percentuali in diretta. Nessuna domanda e nessun testo da preparare.

Nel pannello premi **A–D** o **A–E** (tasti `4` e `5`; da 2 a 6 opzioni). Parte
subito: azzera i voti, apre il voto e mostra i risultati. Ripremi per la domanda
successiva.

Da Stream Deck, con un solo tasto per tipo (azione Sistema > Sito web, con
"Richiesta GET in background" attiva):

    http://127.0.0.1:4330/control/quicktoggle4
    http://127.0.0.1:4330/control/quicktoggle5

Prima pressione: avvia il sondaggio (voti azzerati, voto aperto, percentuali in
diretta). Seconda pressione: nasconde l'overlay, chiude il voto e azzera.
`/control/quick4` e `/control/quick5` avviano soltanto.

## Comandi (pannello, tastiera, Stream Deck)

Ogni comando è anche una richiesta GET, utilizzabile da Stream Deck:

    http://127.0.0.1:4330/control/<comando>

| Comando    | Tasto  | Effetto                                   |
|------------|--------|-------------------------------------------|
| `question` | Q      | Mostra la domanda e apre il voto          |
| `results`  | R      | Mostra i risultati aggregati              |
| `toggle`   | Spazio | Alterna domanda e risultati               |
| `hide`     | H      | Nasconde l'overlay                        |
| `open` / `close` | V | Apre o chiude il voto                   |
| `next` / `prev`  | → ← | Sondaggio successivo o precedente     |
| `reveal`   |        | Evidenzia la risposta corretta, se c'è    |
| `reset`    |        | Azzera i voti del sondaggio attivo        |
| `quick4`, `quick5` | 2–6 | Avvia un sondaggio rapido con N lettere |
