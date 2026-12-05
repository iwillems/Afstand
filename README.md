# Afstand

Voetgangersroute meten op de kaart. Klik punten, de route volgt voetpaden (Google Maps Routes API). Dubbelklik trekt een rechte lijn.

- `index.html`: de webversie (GitHub Pages).
- `Afstand/`: app voor Mac, iPhone en iPad (SwiftUI met een WKWebView). `Afstand/index.html` is een kopie van de webpagina. Pas je de pagina aan, kopieer hem dan ook naar `Afstand/index.html`.

## App bouwen

1. `brew install xcodegen`
2. In deze map: `xcodegen` (maakt `Afstand.xcodeproj`)
3. `open Afstand.xcodeproj`
4. In Xcode: target Afstand → Signing & Capabilities → kies je Team (Apple ID).
5. Kies bovenin Mac, iPhone of iPad en druk op Run.

## Google-sleutel

De sleutel in `index.html` is beperkt tot `https://iwillems.github.io/*`. De app laadt de pagina met die basis-URL, zodat de sleutel ook in de app werkt. Houd deze beperking aan.
