# SMART on-device AI: plugin voor de iPhone-schil (8 december 2026)

Status: geschreven, **nog niet gecompileerd en niet getest**. Dat kan alleen op de Mac van GitHub (Xcode 26). De eerste build is de test.
De web-app is er al klaar voor: het zoekveld bij "Stap voor stap" gebruikt de plugin zodra die in de app zit. Zonder plugin verandert er niets.

## Zo zet jij hem in de app (GitHub-repo met de map smart/)

1. Kopieer deze map `smart-ai-plugin` naar `smart/smart-ai-plugin` in de repo.
2. Zet in `smart/package.json` bij "dependencies" deze regel erbij:
   `"smart-ai-plugin": "file:./smart-ai-plugin",`
3. Commit, push en start Actions > "iOS SMART" > Run workflow.
4. Mislukt de build op deze plugin? Haal de regel uit stap 2 weer weg; dan bouwt de app zoals nu.
5. Test in TestFlight op een iPhone 15 Pro of nieuwer met Apple Intelligence aan: Stap voor stap > typ een vraag > Zoek.
   Controleer de antwoorden tegen de bronnen voordat de versie naar App Review gaat.

## Wat hij doet

- `SmartAI.available()` -> `{available: true|false}`
- `SmartAI.ask({question, context, lang})` -> `{answer}`. Het model krijgt alleen de teksten van de vaste stappen mee en de opdracht om niets te verzinnen.
- Alleen iPhones met Apple Intelligence (iOS 26). Andere iPhones en Android houden de vaste stappen.
- Privacy-label blijft "Data Not Collected": het model draait op de telefoon.
