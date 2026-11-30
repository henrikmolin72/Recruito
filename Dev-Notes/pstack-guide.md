# pstack — så använder vi det

Regler och prioritet: [CLAUDE.md §9](../CLAUDE.md). Beslut: [[2026-11-29-pstack-standard-workflow]].

## Installation (en gång per dator)

Bara i ett projekt (project scope), kör i projektmappen:

```bash
claude plugin marketplace add cursor/plugins --scope project
claude plugin install pstack@cursor-plugins --scope project
```

I alla projekt (user scope):

```bash
claude plugin install pstack@cursor-plugins --scope user
```

Kontrollera med `claude plugin list | grep -A3 pstack`. Där ska det stå `enabled`. Kör sedan `/pstack:setup-pstack` i `claude` och välj **large — xhigh reasoning**. Starta därefter en ny session.

Recruito har project scope via `.claude/settings.json`. Claude Code frågar om installation första gången du öppnar repot.

Pluginet fungerar i Claude Code, både i terminalen och i Code-fliken i Claude Desktop. Där måste du ha valt projektmappen som arbetsmapp.

## Varje gång

1. Öppna projektmappen och starta `claude`.
2. Skriv `/pstack:poteto-mode` följt av uppgiften (mall nedan).
3. Agenten återger först målet och den minsta ändring som räcker. **Läs det**, och rätta direkt om något är fel.
4. Agenten väljer en arbetsgång (bugfix, feature, refactor, perf …) och gör en att-göra-lista av stegen.
5. Svara när den frågar. I Recruito frågar den alltid om auth, säkerhet, datamodell och otydlig scope (§5).
6. Agenten levererar en PR med bevis: tester, `npm run build`, `npm run lint` och skärmdump vid behov.
7. Du granskar och mergar. Agenten mergar aldrig själv.

## Vad agenten behöver från dig

| Vad | Exempel |
|---|---|
| Mål: vad som ändras för användaren | "Rekryterare ska kunna exportera kandidater som CSV" |
| Klart när | "Filen öppnas i Excel med alla fält, test finns" |
| Bevis | test, skärmdump, video, mätvärde |
| Ramar | "rör inte placements.ts", "ingen ny tabell" |
| Autonomi | "stanna och fråga" eller "kör tills klart" |
| Var | repo/branch om det inte är självklart |

Mall:

```text
/pstack:poteto-mode <mål>. klart när <villkor>. bevisa med <test/skärmdump/video>.
rör inte <X>. <stanna och fråga | kör tills klart>.
```

Godkänns alltid av dig: deploy, force-push, radering av data och meddelanden till kunder.

## Andra kommandon

- `/pstack:how <fråga>` förklarar hur koden fungerar och ändrar inget.
- `/pstack:why <fråga>` tar reda på varför något byggdes så, eller varför det gick sönder.
- `/pstack:sharpen <prompt>` gör din instruktion vassare innan du skickar den.
- `/pstack:interrogate` granskar en PR eller design kritiskt.
- `/pstack:arena` ger en andra åsikt med flera modeller.
- `/pstack:poteto-help <fråga>` svarar på frågor om pstack.

Små ändringar (stavfel, en rad konfig) klarar sig utan poteto-mode. Det sparar tokens.

## Underhåll

- Uppdatera: `claude plugin update pstack@cursor-plugins` (auto-update är av).
- Byt modeller eller budget: kör `/pstack:setup-pstack` igen.
