---
name: artcraft
description: "Za lokalno ustvarjanje, urejanje, pregled in izvoz: FilmCraft (video, montaža, Reels, MP4, podnapisi), VectorCraft (vektorji, SVG), SoundCraft (zvok), PhotoCraft (večplastna grafika), PDFCraft (PDF), LightCraft (RAW, katalog fotografij), EffectCraft (animirana grafika), WordCraft (DOCX) in GridCraft (XLSX). Za sodelovalne izvirnike uporabi Google Docs ali Sheets, ne lokalne kopije kot nadomestilo."
---

# ArtCraft

## Izberi orodje in način dela

1. Potrdi izvirnik, želene spremembe, ciljni format in mesto oddaje. Izvirnike pusti nedotaknjene (`input/`); delaj v `work/` in izvozi v `output/`. Uporabi nova imena ali imena z oznako različice; ne prepiši obstoječih datotek brez dovoljenja.
2. Na ciljnem računalniku preveri `command -v <ime>-cli`, nato `--version`, `--help` in po potrebi pomoč podukaza. Če namestitev še teče, jo pusti dokončati. Prisotnost CLI-ja ne pomeni, da podpira vsak namizni postopek. Če ukaz, funkcija ali dovoljenje ni na voljo, uporabi pooblaščeno namizno aplikacijo ali podaj ročne korake in povej, kaj ni bilo izvedeno. Ne ugibaj zastavic. Za preprost vpogled uporabi bralni ukaz, ne odpiraj projekta za urejanje.

| Orodje | Kdaj in kako |
| --- | --- |
| `filmcraft-cli` | Montaža videa in Reels: uredi časovnico, shrani `.fcproj`, izvozi in preveri MP4. |
| `vectorcraft-cli` | Logotipi, ikone in ilustracije: uredi oblike in poti, shrani SVG in po potrebi izvozi PNG; preveri izris, merilo in nadomestne pisave. Za retušo izberi PhotoCraft. |
| `soundcraft-cli` | Za čiščenje govora, zahtevnejše mešanje ali obrezovanje zvoka: začni z `info`, delaj v kopiji `.scraft`, izvozi WAV za montažo in poslušaj rezultat. Osnovno glasnost v videu raje popravi v FilmCraftu. |
| `photocraft-cli` | Naslovnice, retuša in kompoziti: shrani plasti v `.pcraft`, izvoz PNG/JPEG preveri posebej; pred uporabo `batch` preveri rezultat na enem vzorcu. Za RAW serijo izberi LightCraft. |
| `pdfcraft-cli` | Lokalni PDF: začni z `info` ali `text`; za strani uporabi `combine`, `extract` ali `edit` z novim izhodom. Preveri vrstni red in prikaz. Za trajno redakcijo ne zadošča prekrivanje besedila; preveri izločeno besedilo in uporabi `audit`. Podpisanega izvirnika ne spreminjaj samodejno. |
| `lightcraft-cli` | Razvijanje RAW in poenoteno urejanje foto serij: uporabi ločen delovni katalog in preizkusni `render`. Ohrani RAW izvirnike, preglej barve in preveri izvoze pred serijsko obdelavo. |
| `effectcraft-cli` | Animirani napisi, prehodi ali grafika za film: najprej `render-frame`, nato `render`; ohrani projekt. Pri prekrivanju preveri prosojnost in uvoz v FilmCraft, pri navadnem napisu ostani v FilmCraftu. |
| `wordcraft-cli` | Lokalni DOCX: preglej z `info` ali `inspect`, uredi kopijo; po potrebi pretvori v PDF z `convert`. Preveri sloge, pisave, prelome in sledenje spremembam. |
| `gridcraft-cli` | Lokalni XLSX: `info` za liste in obsege, `cat` za vpogled, `run` za preverjene spremembe v novi datoteki. Preveri formule, vsote in prikaz; CSV predaj le kot ločen izvoz, brez obljube, da ohrani formule ali več listov. |

Če je izvirnik namenjen sodelovanju v Google Docs ali Sheets, delaj v njem le z dovoljenjem za urejanje; lokalni DOCX/XLSX je ločen izvoz, ne novi izvirnik. Brez izrecnega dovoljenja ne nalagaj gradiva v oblak, ne deli datotek in ne spreminjaj dostopa. Za to delo ne dodajaj ali spreminjaj globalne konfiguracije MCP. FilmCraft MCP brez namiznega vmesnika lahko dostopa do datotek, ki jih vidi njegov proces; uporabi ga le, če je dostop omejen na odobrene poti, sicer izberi CLI ali namizni postopek.

## Reel: od gradiva do oddaje

1. Določi ciljno trajanje, razmerje, jezik podnapisov in dovoljeno gradivo. Popiši posnetke, zvok in grafiko; poskrbi, da bodo povezave do medijev veljavne tudi ob ponovnem odpiranju projekta.
2. Ustvari montažo in jo shrani kot urejevalni `.fcproj`. Za običajen pokončni Reel uporabi 1080 × 1920 pri 30 sličicah/s, če naročilo ne določa drugače. Obreži kadre, preveri kadriranje in pusti rob za podnapise ter elemente vmesnika.
3. Podnapise pripravi iz odobrenega prepisa ali z dovoljenim lokalnim prepisovanjem. Popravi imena, besedilo in časovne kode ter shrani lokalni `.srt` v UTF-8. Uporabi izbrani jezik podnapisov; če ni določen, ohrani jezik odobrenega prepisa, ob nejasnosti pa vprašaj uporabnika. Pri uvozu v FilmCraft s `captions.import` podaj `path` do datoteke in za `language` uporabi jezikovno kodo dejanskega besedila SRT (npr. `en` za angleščino, `sl` za slovenščino). Vdelaj jih v sliko z `burnCaptions: true`, kadar je to del dogovora, in preveri berljivost. Če prepis ni dovoljen ali ga ne moreš izdelati lokalno, ne pošiljaj zvoka drugam; označi manjkajoči SRT.
4. Izvozi MP4 (H.264/AAC). Preverjeni preizkus brez GUI na sintetičnem gradivu: `filmcraft-cli --demo --save-as /pot/work/demo.fcproj run -`; na standardni vhod podaj podprte ukaze `sequence.settings` (1080 × 1920, 30 fps) in `file.exportMedia` (MP4, `wait: true`). Ukaze podaj kot JSONL z `id` in `params`; parametre preveri z `filmcraft-cli describe <id>`. Pri delu s pravim projektom odpri delovno kopijo z `--project`; za projekt s pravimi mediji ne uporabljaj `--demo`. Ne preskoči napak ali opozoril o pogrešanih medijih. 
5. Z `filmcraft-cli probe` preveri trajanje, geometrijo, hitrost sličic in kodeka; nato predvajaj MP4, preveri zvok ter časovno usklajenost in berljivost podnapisov. Znova odpri `.fcproj` in preveri povezave do medijev. Predaj poti do `.fcproj`, MP4 in SRT ter do pripadajočih medijev, če so potrebni za odpiranje projekta. Navedi odstopanja. Ničesar ne objavi.
