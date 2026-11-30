# Minnisbankinn

Minnislistar, tékklistar, Hólfið (PIN), Lyklar (lykilorð) og Inneign, sem vefapp (PWA) sem opnast án nets.

- **Appið:** https://arnigunnar67.github.io/minnisbankinn/
- **Gögn:** Supabase (verkefnið `minnisbankinn`). Hver notandi sér aðeins sín gögn (Row Level Security). Töflur og reglur eru í `supabase-schema.sql`.
- **Hólfið og Lyklar** eru dulkóðuð í tækinu (PBKDF2-SHA256 600.000 umferðir → AES-GCM 256) áður en þau fara í gagnagrunninn. Lykillinn fer aldrei af tækinu.
- **Án nets:** `sw.js` geymir appið. Breytingar fara í biðröð og samstillast þegar netið kemur aftur.

Í geymslunni er enginn leyndur lykill. `sb_publishable_…` lykillinn er hannaður til að vera opinber og aðgangsreglurnar í gagnagrunninum verja gögnin.
