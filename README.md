# Movie App

Ez egy Swift és SwiftUI technológiával készült iOS alkalmazás, amely a The Movie Database (TMDB) API segítségével jeleníti meg a legjobb értékelésű sorozatokat.

Az alkalmazás lehetőséget biztosít a legnépszerűbb sorozatok böngészésére és a kiválasztott sorozatok részletes adatainak megtekintésére.

Az alkalmazás főbb funkciói:

- A legjobb értékelésű sorozatok listázása.
- Sorozatok poszterének és címének megjelenítése.
- A sorozatok első megjelenési dátumának megjelenítése.
- Részletes nézet megnyitása a kiválasztott sorozathoz.
- A sorozat eredeti címének és értékelésének megjelenítése.
- A sorozat leírásának megtekintése.

Az alkalmazás a The Movie Database (TMDB) API-jából kéri le az adatokat. A hálózati kommunikáció URLSession segítségével történik, az adatok feldolgozásához pedig JSONDecoder-t használ.

A navigációt a SwiftUI NavigationStack biztosítja.
