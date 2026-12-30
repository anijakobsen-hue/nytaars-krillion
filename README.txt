# Nytårs-Krillion 2026

En lille browserbaseret multiplayer-quiz til ca. 12 gæster.

## Først: Supabase

1. Opret et nyt Supabase-projekt.
2. Åbn **SQL Editor** -> **New query**.
3. Kopiér hele `supabase-schema.sql` ind og tryk **Run**.
4. Gå til **Project Settings -> API** (eller **Data API**).
5. Kopiér **Project URL** og **anon / publishable key**.

## Konfigurér spillet

1. Åbn `index.html` i en teksteditor.
2. Find disse to linjer øverst i scriptet:
   - `const SUPABASE_URL = "INDSÆT_SUPABASE_PROJECT_URL";`
   - `const SUPABASE_ANON_KEY = "INDSÆT_SUPABASE_ANON_KEY";`
3. Indsæt dine værdier mellem citationstegnene. Brug aldrig `service_role`-nøglen i browseren.

## Publicér på Vercel

Nemeste metode:
1. Opret et GitHub-repository og upload `index.html`.
2. Log ind på Vercel og vælg **Add New -> Project**.
3. Importér repository'et og deploy.
4. Åbn den Vercel-adresse, du får.

Alternativt kan du bruge Vercels CLI fra en computer med Node.js installeret.

## Sådan spiller I

1. Værten åbner webadressen på sin computer og vælger **Opret nyt spil**.
2. QR-koden vises på skærmen. Gæster scanner den med telefonen.
3. Gæster indtaster navn og deltager.
4. Værten starter spillet.

## Vigtigt om denne første version

- Den er en fungerende teknisk prototype, ikke en færdig, sikker kommerciel tjeneste.
- Supabase-politikkerne er bevidst åbne for at gøre et privat selskabsspil let at sætte op. Alle med projektets offentlige URL og anon key kan teknisk set læse/skrive data. Brug kun fornavne/kælenavne, og slet projektets data efter festen.
- Værten tildeler point manuelt efter hvert spørgsmål. Det passer til Krillion-formatet, hvor sjældne svar skal vurderes. Første version har ikke automatisk sjældenhedsscoring.
- Timeren er synlig, men svarlukning håndhæves ikke server-side i denne prototype.
- Spørgsmålene er foreløbige, festlige og åbne. De er ikke faktatjekkede årskavalkadespørgsmål endnu.
- Den nuværende prototype er bedst testet med 2-3 telefoner før selve festen.

## Næste forbedringer

- Sikrere værtsadgang via server-side funktioner.
- Automatisk pointberegning efter antal ens svar.
- 12-spillergrænse håndhævet i databasen.
- Bedre håndtering af genindlæsning og genforbindelse.
- Færdig, faktatjekket 2026-spørgsmålsbank.
