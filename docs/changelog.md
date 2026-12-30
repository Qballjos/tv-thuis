# Wat er in TV Thuis is gedaan

Overzicht van wat deze fork ([Qballjos/tv-thuis](https://github.com/Qballjos/tv-thuis)) bovenop Free My TV toevoegt of veranderde. De Android-tv’s installeren een nieuwe versie via **Startscherm → Updates**. De LG krijgt die APK niet; daar blijft een aparte webOS-installatie nodig.

## Nog niet uitgebracht

- De officiële YouTube-app blijft beschikbaar. De updatecontrole zet YouTube weer aan als TV Thuis hem eerder had uitgezet.
- Philips: ook de webapps van Philips, winkelstickers, de Dropbox-koppeling, de Play-Fi-hotspot en de
  Google-agendasync gaan uit. De agendasync gaat ook op andere tv's uit. Original zet alles weer aan.

## 1.3.15

- Profielmenu hersteld: de Android-manifestoverlay voegt het profielscherm nu toe aan het bestaande
  application-blok, ook als dat blok de App-klasse benoemt. Een tweede blok kon het scherm onzichtbaar
  maken voor Android en veroorzaakte een crash bij het profielicoon.
- Regressietests controleren het echte manifest, precies één application-blok en de registratie van het
  profielscherm. De ontwikkel- en onderhoudsdocumentatie is bijgewerkt.

## 1.3.14

- GitHub-workflows worden nu ook gecontroleerd met actionlint, zowel bij gewone checks als voor een
  upstream-kandidaat. De tijdelijke syncstatus wordt op de juiste stap aangemaakt.

## 1.3.13

- AIO, instellingen en screensaverkeuzes zijn ondergebracht in eigen modules, zodat upstream-wijzigingen
  minder vaak dezelfde code raken. De bestaande functies blijven behouden.
- Eigen vertalingen en pakketgegevens staan apart; builds combineren die met de upstream-bestanden.
- Upstream-updates worden volledig gebouwd en getest op een kandidaatbranch voordat main wordt bijgewerkt.
  Een conflict, mislukte controle of gelijktijdige wijziging laat main en de bestaande release ongemoeid.
- De actuele Free My TV-wijzigingen zijn samengevoegd, inclusief invoervolgorde en de nieuwe webfuncties.

- Het Immich-serveradres uit een privébuild blijft bewaard bij een overstap naar de standaard release. Foto's
  via een lokaal HTTP-adres blijven werken zonder het thuisadres in een publieke APK op te nemen.

## 1.3.10

- De AIO-kop is vervangen door een glazen klok met datum. De klok volgt de regio en klokinstelling van de tv;
  een expliciete keuze voor 12 of 24 uur heeft voorrang.
- Upstream-conflicten opgelost met behoud van AIO, profielen en screensavers. De nieuwe volgorde op laatst
  geopende app bewaart de geschiedenis per profiel.
- Elke geslaagde update op main krijgt automatisch een hogere releaseversie en Android-versiecode.
  Upstream-updates starten de controles nu ook expliciet, zodat de automatische update niet wordt overgeslagen.

- Upstream opnieuw samengevoegd na conflicten in vertalingen en fotocode. De AIO-integratie, profielen,
  Immich-albumfiltering, collage en instelbare screensaverbediening blijven behouden.
- Eigen portretten, vierkante foto's en panorama's blijven in de schermvullende screensaver helemaal zichtbaar;
  Immich ververst ook terwijl de screensaver draait. Nieuwe upstreamfuncties en de Slowaakse vertaling zijn overgenomen.

## 1.3.7

- **Pas toegevoegd** staat op toevoegdatum, nieuwste eerst, zonder wisselende uurvolgorde of verborgen vervolgdelen.
- **Trending** krijgt normale hoofdletters, verbeterde brede afbeeldingen en terugval naar posters bij ontbrekende
  of onleesbare afbeeldingen. Oude afbeeldingscaches worden vernieuwd.
- **Verder kijken** ververst elke minuut via AIO, ook zonder Jellyfin-sleutel op de tv. Wholphin kan via de bestaande
  AIO-koppeling worden aangevuld wanneer Android nog geen Verder kijken-items aanbiedt.
- Het ronde profiellogo blijft zichtbaar, onafhankelijk van de achtergrondtransparantie. Zes ingetogen
  profielafbeeldingen toegevoegd: twee portretten, maan, bergen, blad en ringen.
- **Schermbeveiliging → Bron schermbeveiliging**: Automatisch, AIO of Immich, per profiel. Een expliciet gekozen
  lege bron toont de klok; Immich-collages gebruiken alleen de gekozen verzameling.
- Upstream-verbeteringen samengevoegd, waaronder bovenste knoppen herschikken, een appwinkelknop, Watchmode-sleutel
  via QR, een animatiefilter, gedrag na volledig opstarten en de juiste resolutie voor LG HD-/Full HD-tv's.

## 1.3.6

- AIO-tabs: **Films** en **Series** tonen de eigen bibliotheek met doorladen tijdens het bladeren; **Trending**
  bundelt Seerr-aanbevelingen die je kunt aanvragen. **Verder kijken** bevat alleen begonnen titels.
- Pas toegevoegde titels kunnen ook in de AIO-schermbeveiliging meedraaien.
- **Koppelen met AIO** via QR en een eenmalige koppellink uit het AIO-dashboard. De tv bewaart een eigen
  intrekbaar token; AIO-wachtwoord en Jellyfin-sleutel hoeven niet meer op de tv. Handmatig instellen blijft
  beschikbaar voor oudere AIO-versies.
- **Fotocollage** als schermbeveiliging: tot drie eigen foto’s (Immich of handmatig), witte lijsten, opnamedatum,
  klok en weer. Indeling per profiel; Immich-albums krijgen voorrang op AIO-beelden en houden aparte caches.

## 1.3.5

- **Profielen** op Android / Google TV: aanmaken, hernoemen, wisselen en verwijderen, met 25 ingebouwde afbeeldingen (inclusief een regenboog).
- Per profiel een eigen app-plank, app-zichtbaarheid en startscherminstellingen (inclusief Tips / Verder kijken / Klok / AIO).
- Verborgen apps blijven ook uit Verder kijken. Bestaande instellingen en de actieve profielkeuze blijven bij updates behouden.
- AIO-/Jellyfin-aanmeldgegevens en apparaatinstellingen blijven gedeeld; ze blijven ook staan als je een profiel verwijdert.
- Dit zijn startschermprofielen, geen ouderlijk toezicht: streaming-accounts en kijkgeschiedenis blijven gedeeld.

## 1.3.4

- **Verder kijken** en **Pas toegevoegd** onder AIO tonen weer plaatjes.
- Die plaatjes gaan via de AIO-manager over https. Rechtstreeks http naar Jellyfin werkt op de release-APK vaak niet, waardoor de kaarten leeg bleven.
- Staande en liggende kaarten vragen elk hun eigen formaat (via de manager of TMDB).

## 1.3.3

- Onder **Startscherm → Bovenaan het scherm** staan vier keuzes: **Tips**, **Verder kijken**, **Klok** en **AIO**.
- **Tips** blijft de filmtips van TMDB (Voor jou / Explore, Films, Series).
- **AIO** zet de mediaserver bovenaan, met de tabbladen Verder kijken, Pas toegevoegd, Films en Series.
- Tips en AIO blijven los van elkaar; de lijsten worden allebei opgehaald als beide zijn ingesteld.

## 1.3.2

- Schermbeveiliging: **links** en **rechts** bladeren door de foto’s zonder de beveiliging te sluiten.
- Nieuwe rij **Aanvraagknop**: kies zelf welke knop een titel aanvraagt of opent. Standaard is dat OK.
- Bij het kiezen van een aanvraagknop gaat “kijken vanaf de schermbeveiliging” mee aan.
- Posterformaat voor smalle (staande) en brede (liggende) kaarten zit in de app, zodat elke tv het met de update meekrijgt.

## 1.3.1

- Schermbeveiliging in Startscherm: **aan/uit**, **Start na** (5 min tot 2 uur) en **Bekijken**.
- Die timer schrijft de tv-instellingen via de eigen ADB van de tv (ModeJob), omdat de app dat zelf niet mag.
- **Rakuten TV** (`tv.wuaki.apptv`) en **TCL Channel** (`com.tcl.waterfall.overseas`) gaan uit bij Free My TV-modus en blijven uit na een update. Original zet ze weer aan.
- `com.tcl.channelplus` (de bron voor Live TV) blijft aan: uit betekent een zwart antennebeeld.

## Eerder in deze fork (tot 1.3.0)

- Posterrij en AIO-tabbladen via [AIO Media Server Manager](https://github.com/Qballjos/aio-media-server-manager): inloggen, verder kijken (Jellyfin), pas toegevoegd, trending, zoeken en aanvragen via Seerr.
- Jellyfin **Verder kijken** / next-up op het startscherm (met Jellyfin-server en API-sleutel in Startscherm).
- Updates van deze fork: wekelijkse check en **Startscherm → Updates**, alleen APK’s van `Qballjos/tv-thuis`, ondertekend met dezelfde sleutel als op de tv’s.
- Ingebouwde AIO-/Jellyfin-/stad-waarden uit `config.properties` blijven in de voorkeuren staan na een update (`keepBuiltIn`), zolang de app niet wordt verwijderd.
- Zwarte schermbeveiliging met posters, klok en weer (OLED-vriendelijk).
- Plank: Wholphin, SmartTube, Prime Video, UniFi Protect, Homey; YouTube-knop naar SmartTube.

## Toestellen in huis

Geen IP-adressen of servernamen in deze repo. De handleidingen per model staan onder [README](../README.md#handleiding-per-toestel).

| Toestel | Opmerkingen |
| --- | --- |
| TCL 58P635 (2023) | Android 11, G07. `APP_AUTO_START` na elke nieuwe installatie. TGuard kan de omschakeling even onderbreken. |
| TCL 65C75B (2024) | Android 12, G08. Gallery e.d. uit in Free My TV-modus. |
| Google TV Streamer | Android 14. Poort 5555 valt na herstart weg tot draadloze foutopsporing + `adb tcpip 5555`. |
| LG 43UP77006LB | webOS 6. Alleen de app; LG-home blijft. Nummertoets vasthouden om te pinnen. Geen APK-update. |

## Niet gedaan / bewust niet

- LG webOS vervangen of rooten: niet ondersteund; gebruik desnoods een Google TV-streamer op HDMI.
- Systeemapps verwijderen: alleen uitzetten via Free My TV → Original.
- Secrets (TMDB, AIO-wachtwoord, Jellyfin-sleutel, keystore) horen niet in git.
