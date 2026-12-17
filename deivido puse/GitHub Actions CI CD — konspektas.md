# GitHub Actions CI/CD — konspektas

Dec 7, 2026 · @Kotryna

## Kas yra CI/CD ir kam to reikia

CI/CD automatizuoja tai, ką kitaip darytum rankomis po kiekvieno kodo pakeitimo: tikrinimą, build ir įkėlimą į serverį. Kiekvienas `git push` paleidžia tą pačią patikrintą seką, todėl niekas nepamirštama ir nepriklauso nuo žmogaus nuotaikos.

- **CI (Continuous Integration)** – kiekvienas commit automatiškai patikrinamas: testai, build, kodo stilius.
- **CD (Continuous Delivery / Deployment)** – patikrintas kodas automatiškai keliauja į serverį ar parduotuvę.
- **GitHub Actions** – GitHub įmontuotas įrankis, kuris tai vykdo.

**Metafora – kepykla su konvejeriu.** Tešlos partija = tavo commit. Kokybės kontrolė = CI (ar neperdegę, ar skanu). Lentyna parduotuvėje = CD (deploy). Konvejeris = GitHub Actions.

*Diagram: Kiekvienas push paleidžia tą pačią seką (CI eiga · nuo push iki ✓ arba X)*

Jei matai X, pirmas veiksmas: `gh run view <ID> --log-failed`.

**Pagrindinės sąvokos**

| Sąvoka | Kas tai | Pavyzdys |
| --- | --- | --- |
| Workflow | Visas receptas, vienas `.yml` failas | `.github/workflows/info.yml` |
| Event (`on`) | Kas paleidžia workflow | `push`, `pull_request` |
| Runner (`runs-on`) | Laikinas GitHub kompiuteris, kuriame vykdoma | `ubuntu-latest` |
| Job | Darbų grupė viename runner'yje | `info` |
| Step | Vienas žingsnis job'e | `- run: whoami` |
| `uses` | Paruoštas kitų parašytas veiksmas | `actions/checkout@v4` |
| `run` | Tavo komanda, kaip terminale | `run: ls -la` |
| Run | Vienas workflow paleidimas su ID | `47888601234` |

**Svarbiausia išvada iš užduoties Info:** runner'is yra švarus, svetimas Ubuntu kompiuteris. Vartotojas `runner`, aplankas `/home/runner/work/<repo>/<repo>`. Be `actions/checkout` tavo kodo ten nėra: `ls -la` rodo tik `.` ir `..`.

## Workflow failo struktūra ir YAML taisyklės

GitHub skaito tik failus, esančius **tiksliai** `.github/workflows/` aplanke (su **s**). Kitur padėtas failas ignoruojamas be jokios klaidos.

```yaml
name: Info              # pavadinimas Actions skiltyje ir gh komandose
on: push                # KADA paleisti

jobs:
  info:                 # job'o vardas (sugalvoji pati)
    runs-on: ubuntu-latest   # KUR vykdyti
    steps:
      - uses: actions/checkout@v4   # (nebūtina) parsiunčia repo kodą
      - run: whoami; pwd; ls -la    # tavo komandos; ; atskiria komandas
```

Įtraukų schema – kiekvienas lygis yra +2 tarpai:

```
jobs:              0 tarpų
  info:            2
    runs-on:       4
    steps:         4
      - run:       6
```

**YAML taisyklės**

- Tik **tarpai**, jokių tab'ų. Tab'as = „workflow file issue“.
- Raktai rašomi tiksliai: `runs-on`, ne `runs-out`. Klaidingas raktas = neveikiantis workflow.
- `name:` yra workflow vardas. Jei failas sugedęs, GitHub jį rodo pagal failo kelią, todėl `gh run list -w Info` neranda.
- Ilgesnėms komandoms naudok `|`:

```yaml
      - run: |
          whoami
          pwd
          ls -la
```

## Panaudotos komandos

**Failai ir aplankai (Mac terminalas)**

| Komanda | Ką daro | Kam reikia |
| --- | --- | --- |
| `pwd` | Parodo, kuriame aplanke esi | įsitikinti, kad esi repo šaknyje |
| `ls -a` / `ls -la` | Rodo ir paslėptus failus (`.github`, `.git`); `-l` – detalės | `.github` prasideda tašku, paprastas `ls` jo nerodo |
| `mkdir -p .github/workflows` | Sukuria aplanką ir visus tėvinius | vienu kartu sukurti abu aplankus |
| `mv senas naujas` | Pervadina ar perkelia | aplanko pavadinimo taisymas |
| `vim failas.yml` | Atidaro redaktorių | `i` – rašyti, `Esc` – baigti, `:wq` – išsaugoti ir išeiti |
| `cat failas` | Parodo failo turinį | patikrinti, ar tikrai išsaugota |
| `cat -et failas` | Rodo `$` eilučių galuose, tab'us kaip `^I` | rasti tab'us YAML faile (Mac'e `-A` neveikia) |
| `grep total failas` | Atrenka eilutes su žodžiu | rasti reikiamą eilutę ilgame loge |
| `komanda > failas` | Nukreipia išvestį į failą | išsaugoti logą |

**Git**

| Komanda | Ką daro |
| --- | --- |
| `git status` | Ką pakeitei, kas dar necommitinta |
| `git add .` / `git add <failas>` | įtraukia pakeitimus į kitą commit |
| `git commit -m "žinutė"` | Užfiksuoja pakeitimus |
| `git push` | Siunčia į GitHub; bėtent tai paleidžia workflow |
| `git log --oneline -3` | 3 paskutiniai commit'ai po vieną eilutę |
| `git ls-files .github` | Kokie failai iš tikrųjų yra repo |
| `git mv senas naujas` | Pervadina ir iškart užfiksuoja Git'e |

**GitHub CLI (`gh`)**

| Komanda | Ką daro |
| --- | --- |
| `gh run list` | Visi workflow paleidimai: ✓ / X / vyksta |
| `gh run list -w info.yml` | Tik vieno workflow paleidimai (pagal failo vardą veikia visada) |
| `gh run list -w info.yml -L 1 --json databaseId` | Pilnas paskutinio runo ID |
| `gh run view` | Interaktyviai pasirink runą, parodo santrauką ir ID |
| `gh run view <ID> --log` | Pilnas runo logas |
| `gh run view <ID> --log > info-log.txt` | Logas į failą |
| `gh run view <ID> --log-failed` | Tik nepavykusių žingsnių logas |
| `gh run watch` | Stebi vykstantį runą gyvai |
| `gh workflow list` | Aktyvūs workflow |
| `gh workflow list --all` | Visi, įskaitant išjungtus |
| `gh workflow disable uzduotys.yml` | Išjungia workflow, kad nebebūtų paleidžiamas |
| `gh workflow enable uzduotys.yml` | Įjungia atgal |
| `gh repo view` | Kurią repo mato `gh` |

## Klaidos, kurias padarėme, ir kaip jas taisyti

| Simptomas | Priežastis | Sprendimas |
| --- | --- | --- |
| `could not prompt: please provide options to select from` | Runų nėra, sąrašas tuščias | Patikrink `gh run list`, failo vietą ir push |
| `gh run list` → `no runs found` | Aplankas `.github/workflow` be **s** | `git mv .github/workflow .github/workflows` |
| `nothing to commit` po vim | Failas neišsaugotas arba jau commitintas | `cat` failui patikrinti; Git tuščių aplankų nesekia |
| `This run likely failed because of a workflow file issue` | Tab'as prieš `- run` | Tik tarpai; tikrinti su `cat -et` |
| `could not find any workflows named Info` | `runs-out` vietoje `runs-on`, failas sugedęs | Pataisyti raktą; ieškoti per `-w info.yml` |
| `could not find any workflows named uzduotys.ytml` | Rašybos klaida | `uzduotys.yml` |
| `gh workflow list` → `no workflows found` | Išjungti workflow paslėpti | `gh workflow list --all` |
| `run or job ID required when not running interactively` | `>` nukreipia išvestį, todėl `gh` negali rodyti meniu | Pirma `gh run view` ID gauti, tada `gh run view <ID> --log > failas` |
| `cat: illegal option -- A` | Mac'o BSD `cat` neturi `-A` | `cat -et` |
| `unknown command "lists"` | Rašybos klaida | `gh run list` |

**Bendra pamoka:** kai kas „nematoma“, tikrink iš eilės – ar failas egzistuoja (`ls`, `cat`), ar jis Git'e (`git ls-files`), ar GitHub'e (`git log`, `git status`), ar GitHub jį supranta (`gh run list`).

## Užduotis Info: eiga

Tikslas: sužinoti, kokiame kompiuteryje GitHub vykdo komandas. Atsakymas: Ubuntu runner'is, vartotojas `runner`, tuščias darbo aplankas.

1. Išjungti seną workflow, kad nesipainiotų:

   ```bash
   gh workflow disable uzduotys.yml
   gh workflow list --all
   ```
2. Sukurti failą ir patikrinti, ar nėra tab'ų:

   ```bash
   vim .github/workflows/info.yml
   cat -et .github/workflows/info.yml
   ```
3. Išsiųsti:

   ```bash
   git add .github/workflows/info.yml
   git commit -m "Add Info workflow"
   git push
   ```
4. Palaukti ✓:

   ```bash
   gh run list -w info.yml
   ```
5. Gauti ID ir išsaugoti logą:

   ```bash
   gh run view                              # pasirink ✓, nusikopijuok ID
   gh run view <ID> --log > info-log.txt
   ```
6. Peržiūrėti ir filtruoti:

   ```bash
   cat info-log.txt
   grep total info-log.txt
   ```
7. Ekrano nuotrauka: `Cmd + Shift + 4`, matytis turi `whoami`, `pwd`, `ls -la` rezultatai ir `grep` išvestis.

**Ko tikėtis loge**

| Komanda | Rezultatas |
| --- | --- |
| `whoami` | `runner` |
| `pwd` | `/home/runner/work/actions-praktika/actions-praktika` |
| `ls -la` | `total 8`, tik `.` ir `..` (be checkout aplankas tuščias) |

## Tips & tricks

**Vim be tab'ų.** Įrašyk į `~/.vimrc`, kad Tab klavišas visada rašytų tarpus:

```
set expandtab tabstop=2 shiftwidth=2
syntax on
```

**Redaguok YAML VS Code'e.** Jis rodo įtraukas, pabraukia klaidas, o su plėtiniu „GitHub Actions“ siūlo raktus (`runs-on`) ir perspėja apie klaidingus.

**Tikrink prieš push.** `cat -et failas.yml` – ar nėra `^I`. Arba `actionlint` (`brew install actionlint`, tada `actionlint`) – randa workflow klaidas lokaliai.

**Paskutinio runo logas viena komanda:**

```bash
gh run view $(gh run list -w info.yml -L 1 --json databaseId -q '.[0].databaseId') --log > info-log.txt
```

`$( … )` įstato vidinės komandos rezultatą į išorinę. Galima pasidaryti alias:

```bash
alias lastlog='gh run view $(gh run list -L 1 --json databaseId -q ".[0].databaseId") --log'
```

**Kai runas nepavyko** – iškart `gh run view <ID> --log-failed`: rodo tik klaidą, ne visą logą.

**Naršyklėje** – `gh run view <ID> --web` atidaro runą GitHub'e su spalvotais žingsniais.

**Rankinis paleidimas be push** – pridėk `workflow_dispatch`, tada `gh workflow run info.yml`:

```yaml
on:
  push:
  workflow_dispatch:
```

**Commit žinutės** – angliškai ir veiksmažodžiu: `Add Info workflow`, `Fix runs-on typo`, ne `naujas` ar `fix`. Vėliau `git log` tampa suprantamas.

**Kai kodas reikalingas runner'yje** – pirmas žingsnis visada `- uses: actions/checkout@v4`.

**Debug seka:** failas yra? → Git'e? → GitHub'e? → GitHub supranta? → runas praėjo? → logas.
