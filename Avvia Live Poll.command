#!/bin/zsh
# Doppio clic: avvia (o riavvia) il server in questa finestra e apre il pannello di regia.
# Chiudere la finestra (o Ctrl-C) ferma il server.
cd "$(dirname "$0")"
PORT=4330
URL="http://127.0.0.1:$PORT/"

# Se un server è già attivo lo ferma, così parte sempre la versione aggiornata.
OLD="$(lsof -nP -tiTCP:$PORT -sTCP:LISTEN 2>/dev/null)"
if [ -n "$OLD" ]; then
  echo "Server già attivo (PID $OLD): lo riavvio."
  kill $OLD 2>/dev/null
  for i in {1..30}; do lsof -nP -tiTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1 || break; sleep 0.2; done
fi

NODE="/opt/homebrew/bin/node"; [ -x "$NODE" ] || NODE="$(command -v node)"
( until curl -s -o /dev/null "$URL"; do sleep 0.3; done; open "$URL" ) &
exec "$NODE" server.js
