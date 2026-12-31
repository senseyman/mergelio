# Neu

- **Merge-Konflikte sehen, bevor Sie mergen.** Mergelio ermittelt jetzt, ob ein Merge Konflikte hätte, ohne Arbeitsverzeichnis oder Index anzufassen.
  - In der Seitenleiste trägt ein lokaler Branch, der beim Merge in den aktuellen Konflikte hätte, ein Merge-Symbol. Fahren Sie darüber, um die betroffenen Dateien zu sehen (bis zu fünf, danach wie viele weitere).
  - Wenn Ihr Branch und sein Upstream beide neue Commits haben, zeigt die Schaltfläche **Pull** eine Warnung, falls ein Pull Konflikte hätte. Fahren Sie über die Schaltfläche, um die Dateien zu sehen. Keine Warnung gibt es, wenn der Pull stattdessen rebased, ob Sie in Mergelio **Rebase** gewählt haben oder git per `pull.rebase` oder `branch.<name>.rebase` dazu angewiesen ist. Eine Änderung dieser Einstellung wirkt ab der nächsten Aktualisierung.
  - Ein zur Prüfung geöffneter Pull-Request zeigt, ob er sich sauber in sein Ziel mergen lässt oder welche Dateien Konflikte hätten. Geprüft wird lokal, mit den Commits, die die Prüfung bereits geladen hat.
  - Bis zu 50 Branches werden auf einmal geprüft, und erneut nur, wenn sich ein Branch bewegt. Dafür ist git 2.40 oder neuer nötig. Mit älterem git wird nichts angezeigt.
- **CI-Checks in den Commit-Details.** Für GitHub und GitLab haben die Details eines ausgewählten Commits jetzt einen Abschnitt **Checks** mit seinen CI-Läufen und deren Jobs, dem Status jedes Jobs und seiner Dauer. Klicken Sie auf einen Job, um sein Log in Mergelio zu lesen: farbig, live während der Job läuft, bei sehr langen Logs das Ende mit einem Link zum vollständigen Log. Ein Job eines anderen Dienstes öffnet seine Seite im Browser. GitHub zeigt Job-Logs nur einem verbundenen Konto, daher bittet Mergelio ohne Token, eines unter **Einstellungen → Zugangsdaten** zu verbinden. Jobs sind nach Namen sortiert, sodass `Tests (2/4)` vor `Tests (10/12)` steht.
- **CI aus Mergelio neu starten.** Ist **Aktionen auf der Forge erlauben** eingeschaltet und darf Ihr Token das, hat die Kopfzeile von **Checks** die Schaltfläche **Fehlgeschlagene erneut ausführen**, wenn das eigene CI der Forge fehlgeschlagen ist, und ein geöffnetes Job-Log hat **Job erneut ausführen**, sobald der Job fertig ist. Keine von beiden fragt nach, da nichts verloren geht. Nach einem Neustart prüft Mergelio das CI des Commits eine Minute lang alle paar Sekunden, und ein geöffnetes Log folgt dem neuen Versuch des Jobs. Solange Aktionen ausgeschaltet sind, sind die Schaltflächen deaktiviert und ihr Tooltip sagt, warum.
- **CI-Symbole im Graphen.** Ein kleines Symbol neben der Commit-Nachricht zeigt, ob das CI bestanden hat, fehlgeschlagen ist, noch läuft oder mit gemischtem Ergebnis endete. Fahren Sie darüber, um das Ergebnis in Worten zu lesen. Die Symbole stammen aus CI, das Mergelio bereits gelesen hat: Commits, deren Checks Sie geöffnet haben, und offene Pull-Requests. Mit Token liest Mergelio zusätzlich bis zu 20 Branch-Spitzen auf `origin`. Ohne Token wird nichts zusätzlich abgefragt.
- **Die Prüfung eines Pull-Requests listet ihr CI wie der Abschnitt Checks**, nach Läufen gruppiert, und auch hier öffnen Jobs ihre Logs in Mergelio.
- **Klicken Sie auf einen Tag, um seinen Commit zu finden.** Ein Klick auf einen Tag in der Seitenleiste wählt im Graphen den markierten Commit aus, und der Tag bleibt hervorgehoben, solange dieser Commit ausgewählt ist. Ein Doppelklick checkt den Tag als losgelösten HEAD aus.

# Geändert

- **Schneller bei großen Historien.** Gemessen am Repository des Flutter SDK mit etwa 100.000 Commits:
  - Beim Scrollen zur nächsten Seite der Historie werden die früheren Seiten nicht mehr neu gelesen, jede Seite dauert also etwa gleich lang, egal wie weit unten Sie sind.
  - Der Graph liest nicht mehr die vollständige Beschreibung jedes Commits. Beschreibungen werden geladen, wenn Sie einen Commit auswählen, und **Nachricht bearbeiten…** liest die Beschreibung vor dem Öffnen. Lässt sich die Nachricht nicht lesen, sagt der Dialog das, statt sich mit leerer Beschreibung zu öffnen. Die erste Seite lädt jetzt in etwa zwei Dritteln der Zeit.
  - Historie, Diffs und Blame werden nicht mehr in dem Thread verarbeitet, der das Fenster zeichnet, sodass große davon es nicht mehr ruckeln lassen.
  - Unter macOS und Windows aktualisiert das Speichern einer Datei im Editor nur die Liste der Änderungen, also ein git-Befehl statt mehr als einem Dutzend. Fensterfokus, das Tastenkürzel zum Aktualisieren, Ihre eigenen Aktionen und Terminal-Befehle aktualisieren weiterhin alles.

# Behoben

- Auf GitHub listet ein Commit mit vielen Check-Läufen jetzt alle auf, nicht nur die erste Seite.
