# Confronto Appartamenti Vienna

Pagina per confrontare gli appartamenti in affitto: pro e contro con un peso da 1 a 5, classifica automatica, link, Bezirk, affitto, spese e m².

- **Pagina**: `index.html`, pubblicata con GitHub Pages.
- **Dati**: tabella `apartments` su Supabase, condivisa e aggiornata in tempo reale.

## Configurazione del database (una volta sola)

1. Crea un progetto gratuito su https://supabase.com.
2. In **SQL Editor** incolla ed esegui `setup.sql`.
3. In **Project Settings → API** copia il *Project URL* e la chiave *anon / publishable*.
4. Inseriscili in `index.html` nelle variabili `SUPABASE_URL` e `SUPABASE_KEY`.

Senza configurazione la pagina funziona lo stesso, ma salva i dati solo nel browser.

Chiunque abbia il link può modificare i dati: condividilo solo con le persone con cui cerchi casa.
