# Nowości

- **Konflikty widać jeszcze przed scaleniem.** Mergelio sprawdza teraz, czy scalenie dałoby konflikty, nie dotykając drzewa roboczego ani indeksu.
  - Na pasku bocznym gałąź lokalna, której scalenie z bieżącą dałoby konflikty, ma ikonę scalania. Najedź na nią, aby zobaczyć pliki z konfliktami (do pięciu, potem ile jeszcze).
  - Gdy Twoja gałąź i jej upstream mają nowe commity, przycisk **Ściągnij** pokazuje ostrzeżenie, jeśli ściągnięcie dałoby konflikty. Najedź na przycisk, aby zobaczyć, które pliki. Ostrzeżenia nie ma, gdy ściąganie robi rebase: jeśli wybrano **Rebase** w Mergelio albo każe tak gitowi `pull.rebase` lub `branch.<nazwa>.rebase`. Zmiana tego ustawienia działa od następnego odświeżenia.
  - Pull request otwarty do przeglądu pokazuje, czy scala się bez konfliktów z gałęzią docelową, albo które pliki byłyby w konflikcie. Sprawdzane lokalnie, na commitach, które przegląd już pobrał.
  - Naraz sprawdzanych jest do 50 gałęzi, a ponownie tylko wtedy, gdy któraś się przesunie. Wymaga gita 2.40 lub nowszego. Ze starszym gitem nic nie jest pokazywane.
- **Sprawdzenia CI w szczegółach commita.** Dla GitHuba i GitLaba szczegóły wybranego commita mają teraz sekcję **Sprawdzenia** z jego przebiegami CI i ich zadaniami, stanem każdego zadania i czasem trwania. Kliknij zadanie, aby przeczytać jego log w Mergelio: w kolorach, na żywo podczas działania albo koniec bardzo długiego logu z odnośnikiem do pełnego. Zadanie innej usługi otwiera swoją stronę w przeglądarce. GitHub pokazuje logi zadań tylko połączonemu kontu, więc bez tokena Mergelio prosi o połączenie go w **Preferencje → Poświadczenia**. Zadania są posortowane według nazwy, więc `Tests (2/4)` jest przed `Tests (10/12)`.
- **Ponowne uruchamianie CI z Mergelio.** Gdy włączone jest **Zezwalaj na akcje w serwisie forge** i token na to pozwala, nagłówek **Sprawdzenia** ma przycisk **Uruchom ponownie nieudane**, jeśli zawiodło własne CI serwisu, a otwarty log zadania ma **Uruchom zadanie ponownie**, gdy zadanie się zakończyło. Żaden nie prosi o potwierdzenie, bo nic się nie traci. Po ponownym uruchomieniu Mergelio przez minutę co kilka sekund sprawdza CI commita, a otwarty log przechodzi do nowej próby zadania. Gdy akcje są wyłączone, przyciski są nieaktywne, a podpowiedź wyjaśnia dlaczego.
- **Plakietki CI w grafie.** Mała ikona obok komunikatu commita pokazuje, czy CI przeszło, zawiodło, wciąż trwa, czy zakończyło się mieszanym wynikiem. Najedź na nią, aby przeczytać wynik słowami. Plakietki pochodzą z CI, które Mergelio już odczytało: z commitów, których sprawdzenia otwierałeś, i z otwartych pull requestów. Z tokenem Mergelio odczytuje też do 20 wierzchołków gałęzi na `origin`. Bez tokena nie pyta o nic więcej.
- **Przegląd pull requesta pokazuje CI tak jak sekcja Sprawdzenia**, pogrupowane według przebiegów, a zadania również otwierają logi w Mergelio.
- **Kliknij tag, aby znaleźć jego commit.** Kliknięcie tagu na pasku bocznym zaznacza w grafie commit, który oznacza, a tag pozostaje podświetlony, dopóki ten commit jest zaznaczony. Dwukrotne kliknięcie przełącza na tag jako odłączony HEAD.

# Zmiany

- **Szybciej przy dużej historii.** Zmierzone na repozytorium Flutter SDK, około 100 000 commitów:
  - Przewinięcie do następnej strony historii nie odczytuje już ponownie wszystkich poprzednich, więc każda strona trwa mniej więcej tyle samo, niezależnie od tego, jak głęboko jesteś.
  - Graf nie odczytuje już pełnego opisu każdego commita. Opisy wczytują się po zaznaczeniu commita, a **Edytuj komunikat…** odczytuje opis przed otwarciem. Jeśli komunikatu nie da się odczytać, okno to mówi, zamiast otwierać się z pustym opisem. Pierwsza strona wczytuje się teraz w około dwie trzecie czasu.
  - Historia, diffy i blame nie są już przetwarzane w wątku, który rysuje okno, więc duże nie powodują jego przycinania.
  - Na macOS i Windows zapisanie pliku w edytorze odświeża tylko listę zmian: jedno polecenie gita zamiast ponad tuzina. Fokus okna, skrót odświeżania, Twoje własne akcje i polecenia w terminalu nadal odświeżają wszystko.

# Poprawki

- Na GitHubie commit z wieloma sprawdzeniami pokazuje teraz wszystkie, a nie tylko pierwszą stronę.
