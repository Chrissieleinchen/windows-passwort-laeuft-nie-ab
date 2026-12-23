# Windows: Passwort läuft nie ab

Für alle, die wie ich zu faul sind, sich durch die Windows-Verwaltung zu klicken. 🙂

*English: batch file that disables password expiry for local Windows accounts. Script output is in German.*

## Benutzung

1. `Passwort_laeuft_nie_ab.bat` herunterladen
2. Doppelklicken und die Admin-Abfrage bestätigen
3. In der Ausgabe muss bei "Kennwort läuft ab" jetzt "Nie" stehen

Falls Windows SmartScreen warnt: Die Datei ist nicht signiert. Mit "Weitere Informationen" → "Trotzdem ausführen" startet sie. Wer unsicher ist, schaut vorher mit dem Editor rein, sie ist kurz.

## Was die Datei macht

- `net accounts /maxpwage:unlimited`: kein maximales Kennwortalter, gilt für alle lokalen Konten auf dem PC
- `Set-LocalUser -PasswordNeverExpires $true`: Kennwort des eigenen Kontos läuft nie ab

## Wann sie nicht hilft

- Firmen- oder Domänenkonten: Das gibt der Admin vor. Die Datei ändert dann nichts.
- Microsoft-Konten: Die 72-Tage-Option wird online im Microsoft-Konto abgeschaltet.

## Rückgängig machen

In einer PowerShell als Administrator:

    net accounts /maxpwage:42
    Set-LocalUser -Name "DeinName" -PasswordNeverExpires $false

## Hinweis

Auf einem PC erfolgreich ausprobiert, Benutzung auf eigene Gefahr.

## Wer war's?

Idee, Faulheit und Praxistest: Chrissies Bastelbude.
Geschrieben von Claude (Anthropic). Die erste Version ging nicht, die war auch von Claude.
