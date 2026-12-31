# Novità

- **Vedi i conflitti prima del merge.** Mergelio ora stabilisce se un merge darebbe conflitti, senza toccare l'albero di lavoro né l'indice.
  - Nella barra laterale, un branch locale che darebbe conflitti se unito a quello corrente ha un'icona di merge. Passaci sopra per vedere i file in conflitto (fino a cinque, poi quanti altri).
  - Quando il tuo branch e il suo upstream sono entrambi andati avanti, il pulsante **Pull** mostra un avviso se il pull darebbe conflitti. Passa sopra il pulsante per vedere quali file. Nessun avviso quando il pull farebbe un rebase, sia che tu abbia scelto **Rebase** in Mergelio sia che lo dicano `pull.rebase` o `branch.<nome>.rebase` di git. Una modifica di questa impostazione vale dal prossimo aggiornamento.
  - Una pull request aperta in revisione indica se si unisce senza conflitti nel suo target o quali file andrebbero in conflitto. Il controllo è locale, con i commit che la revisione ha già scaricato.
  - Vengono controllati fino a 50 branch alla volta, e di nuovo solo quando un branch si sposta. Serve git 2.40 o successivo. Con un git più vecchio non viene mostrato nulla.
- **Controlli CI nei dettagli del commit.** Su GitHub e GitLab, i dettagli di un commit selezionato hanno ora una sezione **Controlli** con le sue esecuzioni CI e i relativi job, lo stato di ogni job e la sua durata. Fai clic su un job per leggerne il log in Mergelio: a colori, in diretta mentre il job è in corso, oppure la fine di un log molto lungo con un link a quello completo. Un job di un altro servizio apre la sua pagina nel browser. GitHub mostra i log dei job solo a un account collegato, quindi senza token Mergelio chiede di collegarne uno in **Preferenze → Credenziali**. I job sono ordinati per nome, quindi `Tests (2/4)` viene prima di `Tests (10/12)`.
- **Riesegui la CI da Mergelio.** Con **Consenti azioni sulla forge** attivo e un token che lo permette, l'intestazione di **Controlli** ha **Riesegui non riusciti** quando la CI della forge è fallita, e un log aperto ha **Riesegui job** quando il job è terminato. Nessuno dei due chiede conferma, perché non si perde nulla. Dopo una riesecuzione, Mergelio controlla la CI del commit ogni pochi secondi per un minuto, e un log aperto segue il nuovo tentativo del job. Finché le azioni sono disattivate, i pulsanti sono disabilitati e il loro suggerimento spiega perché.
- **Badge CI nel grafo.** Una piccola icona accanto al messaggio di un commit indica se la sua CI è passata, fallita, è in corso o si è conclusa con risultati misti. Passaci sopra per leggere il risultato a parole. I badge provengono dalla CI che Mergelio ha già letto: i commit di cui hai aperto i controlli e le pull request aperte. Con un token, Mergelio legge anche fino a 20 punte di branch su `origin`. Senza token non chiede nulla in più.
- **La revisione di una pull request elenca la sua CI come la sezione Controlli**, raggruppata per esecuzione, e anche qui i job aprono il loro log in Mergelio.
- **Fai clic su un tag per trovare il suo commit.** Un clic su un tag nella barra laterale seleziona nel grafo il commit che contrassegna, e il tag resta evidenziato finché quel commit è selezionato. Un doppio clic fa il checkout del tag come HEAD scollegato.

# Modifiche

- **Più veloce con cronologie grandi.** Misurato sul repository dell'SDK di Flutter, circa 100.000 commit:
  - Scorrere alla pagina successiva della cronologia non rilegge più tutte le pagine precedenti, quindi ogni pagina richiede più o meno lo stesso tempo, per quanto in basso tu sia.
  - Il grafo non legge più la descrizione completa di ogni commit. Le descrizioni si caricano quando selezioni un commit, e **Modifica messaggio…** legge la descrizione prima di aprirsi. Se il messaggio non si può leggere, lo dice invece di aprirsi con la descrizione vuota. La prima pagina ora si carica in circa due terzi del tempo.
  - Cronologia, diff e blame non vengono più elaborati nel thread che disegna la finestra, così quelli grandi non la fanno più scattare.
  - Su macOS e Windows, salvare un file nell'editor aggiorna solo l'elenco delle modifiche: un comando git invece di più di una dozzina. Il focus della finestra, la scorciatoia di aggiornamento, le tue azioni e i comandi del terminale continuano ad aggiornare tutto.

# Correzioni

- Su GitHub, un commit con molti controlli ora li elenca tutti, non solo la prima pagina.
