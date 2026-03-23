# JobBridge iOS Native Design & Implementation Playbook
**Version:** 1.0  
**Stand:** 23. März 2026  
**Zweck:** Master-Datei für einen KI-Agenten, der die JobBridge-Webplattform in eine hochwertige native iPhone/iPad-App überführt.

## Verwendung dieser Datei
Diese Datei ist **kein lose formuliertes Briefing**, sondern die verbindliche Grundlage für alle Design- und UI-Entscheidungen in der iOS-App. Der KI-Agent soll diese Regeln **vor jeder UI-Entscheidung** prüfen. Wenn eine neue Idee diesen Regeln widerspricht, gilt **diese Datei vor der Idee**.

## 1. Zielbild
JobBridge darf auf iOS **nicht wie eine verpackte Website** wirken. Apple prüft Apps auf Qualität, Eigenständigkeit und Mindestfunktionalität; Apps, die nur wie Web-Clippings, Kataloge, Link-Sammlungen oder Template-Ausgaben wirken, sind riskant. Gleichzeitig erwartet Apple eine App, die einfach, verfeinert, innovativ und leicht zu benutzen ist. [S15, S16]

**Konsequenz für JobBridge:**  
- Die App muss **nativ, app-like und systemkonform** wirken.  
- Sie muss **eigene mobile Stärken** ausspielen: klare Navigation, Suche in Reichweite, flüssige Übergänge, hochwertige Detailansichten, gute Formulare, starke Zustände für Laden/Leer/Fehler, sinnvolle Haptik und Animation.  
- Sie darf sich an Apple-Konventionen orientieren, aber sie darf **nicht wie eine Kopie einer Apple-App oder einer fremden App** aussehen. Die Formensprache soll systemisch sein; die Identität bleibt JobBridge. [S15]

## 2. Was Apple in den Quellen klar macht
Apple zieht drei große Linien durch die Quellen:

1. **Inhalt vor Chrome.** Liquid Glass bildet eine funktionale Ebene für Navigation und Controls, die über dem Inhalt schwebt, ohne ihm den Fokus zu stehlen. [S2, S3]
2. **Hierarchie durch Struktur, Gruppierung und Abstand – nicht durch Dekoration.** Apple sagt ausdrücklich, dass man alte Sonderlösungen wie zusätzliche Hintergründe, harte Borders oder künstliche Gewichtung in Bars entfernen soll. Hierarchie soll aus Layout und Gruppierung kommen. [S3, S6]
3. **Standardkomponenten zuerst.** Apples eigene Empfehlung für Liquid Glass lautet: Standardsysteme wie Bars, Sheets, Popovers und Controls übernehmen das neue Material automatisch. Eigene Glass-Effekte sind nur für echte Sonderfälle sinnvoll. [S1, S4]

## 3. Die harten Regeln für den KI-Agenten
### 3.1 Native first
Verwende **immer zuerst** native SwiftUI-Komponenten und Systemverhalten. Baue keine Web-Patterns nach, wenn iOS bereits ein passendes Pattern hat. [S1, S5]

**Verboten als Standardlösung:**
- selbst gebaute HTML-/Web-Dropdowns
- künstliche Top-Bars oder Bottom-Bars mit eigener Hintergrundlogik
- starre modale Overlays, die nicht wie `sheet`, `popover`, `alert` oder `confirmationDialog` funktionieren
- generische Karten- und Formular-Styles aus KI-Templates
- permanente Glaseffekte im Content-Layer

### 3.2 Liquid Glass nur dort, wo Apple es will
Liquid Glass ist **primär für Navigation und Controls**, nicht für den eigentlichen Content-Layer. Apple warnt ausdrücklich davor, Glass im Content-Layer oder „glass on glass“ zu stapeln. [S2]

**Regel:**  
- Glass in Bars, Toolbars, Suchfeldern, Menüs, Popovers, Sheets, Buttons und ausgewählten Controls: **ja**.  
- Glass für Kartenlisten, Tabellen, Feed-Zellen, Inhaltsblöcke, große Formularflächen oder Chatblasen: **nein**, außer ein klar begründeter Spezialfall existiert.  
- Keine Glass-Fläche auf einer anderen Glass-Fläche, wenn es auch mit Fills, Vibrancy oder transparenter Overlay-Ebene lösbar ist. [S2]

### 3.3 Keine Dekoration um der Dekoration willen
Tinting nur für **primäre Aktionen**. Nicht alles einfärben. Nicht alle Controls aufblasen. Nicht jede Karte schattieren. Apple sagt explizit: Wenn alles getintet ist, sticht nichts mehr hervor. Farbe soll hauptsächlich im Content-Layer und in ausgewählten primären Aktionen entstehen. [S2, S10]

### 3.4 Formensprache: kapselig, konzentrisch, systemisch
Apple betont Kapseln, konzentrische Formen und korrekt verschachtelte Radien. Innere Formen sollen zur äußeren Form passen; Ecken dürfen weder gequetscht noch aufgeblasen wirken. [S3]

**Regel:**  
- Touch-nahe primäre Controls bevorzugt kapselig denken.  
- Verschachtelte Container sollen **konzentrische Radien** nutzen.  
- Keine zufälligen 12/14/18/24-Radius-Mischungen ohne Systemlogik.

### 3.5 Bewegung muss aus der Interaktion entstehen
Apple beschreibt Liquid Glass als reaktionsfreudig, organisch, morphend und an der Quelle verankert. Menüs, Popovers und Sheets sollen idealerweise visuell aus dem auslösenden Control hervorgehen. [S2, S6, S7]

**Regel:**  
- Animationen dienen Beziehung, Ursache-Wirkung und Kontinuität.  
- Keine „driftenden“ Overlays ohne Bezug zum Auslöser.  
- Keine langen dekorativen Animationen.  
- Übergänge müssen schnell, weich und unterbrechbar wirken. [S12]

## 4. Web-Muster in native iOS-Muster übersetzen
### 4.1 Top-right-Dropdown in der Web-Version
Ein klassisches Web-Dropdown oben rechts ist auf iOS fast nie die beste Lösung.

**Stattdessen:**
- **`Menu`**, wenn es um eine kompakte Liste unmittelbarer Befehle geht. [S7]
- **`popover`**, wenn der Inhalt reichhaltiger oder zustandsbehaftet ist und klar am Auslöser hängen soll. [S7]
- **`confirmationDialog`**, wenn es um eine Auswahl von Aktionen geht, besonders bei destruktiven oder kontextuellen Optionen. [S7]
- **`sheet`**, wenn daraus ein eigener Task wird: Filtern, Bearbeiten, Einstellungen, Details, mehrstufige Auswahl. [S7, S14]

**Faustregel:**  
Wenn der Nutzer nur schnell eine Aktion wählt: `Menu`.  
Wenn der Nutzer eine kleine schwebende Fläche mit Kontext braucht: `popover`.  
Wenn der Nutzer eine Aufgabe erledigt: `sheet`.  
Wenn Gefahr/Bestätigung im Spiel ist: `confirmationDialog` oder `alert`.

### 4.2 Suchfeld
Apple zeigt zwei zentrale Muster:  
1. Suche in der Toolbar; auf dem iPhone sitzt sie unten in Reichweite bzw. kann als Button minimiert sein und bei Tap zu einem breiten Suchfeld wachsen.  
2. Eine dedizierte Search-Page in einer Multi-Tab-App; dabei ersetzt das Suchfeld die Tab Bar bzw. rückt in den Search-Tab. [S6, S7, S8]

**Für JobBridge heißt das:**  
- Wenn Suche eine Kernfunktion der App ist: **eigener Search-Tab**.  
- Wenn Suche nur ergänzend ist: **Toolbar-Search** mit `searchable` und ggf. `searchToolbarBehavior`. [S8]
- Keine dauerhaft eingebackene Web-Search-Bar als fremder Block mitten im Header.

### 4.3 Modale Fenster
Auf iOS gibt es keine „Web-Modal-Fensterlogik“ als Primärmuster. Apple führt stattdessen klar über Sheets, Popovers, Alerts und Confirmation Dialogs. [S7, S14]

**Zuordnung:**  
- Scoped task → `sheet`  
- Kurzer Kontextinhalt am Auslöser → `popover`  
- Kritische Meldung → `alert`  
- Entscheidung mit mehreren Optionen → `confirmationDialog`

### 4.4 Persistente Navigation
Tab Bars sind für Apples neue Designsprache zentral. Auf dem iPhone schwebt die Tab Bar über dem Inhalt und kann beim Scrollen minimieren. Darüber kann optional ein persistenter Bottom Accessory liegen. [S6, S8]

**Regel für JobBridge:**  
- Verwende `TabView` für Top-Level-Navigation.  
- Aktiviere minimierbares Verhalten bei scrolllastigen Screens, wenn es dem Content hilft. [S8]
- Lege nur **persistente, app-weite** Dinge in Tab-Bar-Kontext oder Bottom Accessory.  
- Keine bildschirm-spezifischen CTAs in die Tab Bar verschieben. Apple nennt genau diese Vermischung problematisch, weil sie die Hierarchie verwischt. [S3]

## 5. Empfohlene Informationsarchitektur für JobBridge
Ohne euer endgültiges Produktmodell festzunageln, passt für JobBridge sehr wahrscheinlich eine 4–5-Tab-Struktur:

1. **Start** – persönlicher Überblick, Empfehlungen, Status, letzte Aktivität  
2. **Suche** oder **Entdecken** – Jobs/Firmen/Filter; falls Suche Kernfunktion ist, als dedizierter Search-Tab [S6]  
3. **Bewerbungen** – Pipeline, Status, To-dos  
4. **Nachrichten** – Chat, Recruiter-Kommunikation, Terminbezug  
5. **Profil** – Lebenslauf, Dokumente, Präferenzen, Einstellungen

**Wichtig:**  
- Die Tab Bar trägt nur **persistente Bereiche**.  
- Kontextaktionen gehören in Toolbar, Menu, Sheet oder in den Content-Bereich selbst. [S3]

## 6. Designregeln pro Baustein
### 6.1 Tab Bar
- `TabView` als Standard. [S9]
- Floating/Glass-Systemverhalten nicht durch eigene Hintergründe zerstören. [S1, S3]
- Nur wenige, klar benannte Tabs.
- Search als eigener Tab nur dann, wenn Suche global und zentral ist. [S6, S8]
- Bei dauerhaft relevanten app-weiten Mini-Elementen `tabViewBottomAccessory` prüfen. [S8]

### 6.2 Navigation und Toolbars
Apple sagt: Custom-Bar-Hintergründe und Borders entfernen; Gruppierung über echte Toolbar-APIs herstellen. Toolbar-Items gruppieren sich dann automatisch und teilen Hintergründe sauber. [S3, S6, S8]

**Regeln:**  
- `NavigationStack` für iPhone-Hierarchien. [S9]
- `NavigationSplitView` für iPad, wenn Master-Detail-/Sidebar-Struktur Sinn ergibt. [S6]
- Toolbar-Items logisch gruppieren; `ToolbarSpacer` verwenden, nicht Pixel-Gefrickel. [S8]
- Monochrome Icons bevorzugen; Tint nur für primäre Aktion. [S6]
- Keine zusätzliche Fake-Card hinter Toolbar-Buttons.

### 6.3 Suche
- `searchable` auf der richtigen Hierarchieebene setzen; bei globaler Suche nicht auf einem kleinen Unterview, sondern auf `TabView`, `NavigationStack` oder `NavigationSplitView`, je nach Geltungsbereich. [S6, S9]
- `searchToolbarBehavior` nur bewusst einsetzen, wenn Suche eher sekundär ist. [S8]
- Suchvorschläge, letzte Suchen und leere Zustände hochwertig gestalten.

### 6.4 Menüs, Popovers, Sheets
- Keine generischen „more panels“ selbst bauen.
- Menüs sollen klar aus dem auslösenden Button hervorgehen; Apple beschreibt genau diese Quellbeziehung als wichtig. [S2, S7]
- Sheets sind für fokussierte Teilaufgaben. [S14]
- Popovers sind für kurzlebigen Kontext am Auslöser. [S13]
- Kritische Entscheidungen als `confirmationDialog`/`alert`. [S7, S14]

### 6.5 Buttons und Controls
Apple beschreibt Buttons als einfache, vertraute Wege, Aufgaben auszuführen; die neue Designsprache gibt Controls eine starke Familienähnlichkeit über Plattformen hinweg. [S11, S14]

**Regeln:**  
- Primäre Aktion pro Screen klar sichtbar, aber nicht alles prominent.  
- Nutze System-Buttonstyles und Glass-Styles, statt eigene neumorphe oder gradientlastige Buttonsysteme zu erfinden. [S8]
- Segmented Controls, Toggles, Pickers, Sliders und Menus nativ einsetzen. [S14]
- Größere Buttons nur für echte Schwerpunktaktionen.

### 6.6 Scroll Edge Effects
Scroll Edge Effects sind laut Apple **nicht dekorativ**. Sie markieren die Grenze zwischen schwebender UI und Content. [S2, S3, S8]

**Regeln:**  
- Standardverhalten respektieren.  
- Keine zusätzlichen dunklen Overlays oder künstlichen Blur-Balken hinter Bars, wenn das System bereits Scroll Edge Effects liefert. [S6]
- `scrollEdgeEffectStyle` nur gezielt anpassen. [S8]

### 6.7 Listen, Karten, Formulare
- Content bleibt im Content-Layer; nicht alles verglasen. [S2]
- Listen und Karten sollen durch Abstand, Typografie und klare Unterordnung überzeugen, nicht durch schweren Glas-Look.
- Formulare in logische Gruppen schneiden.
- Längere Bearbeitungsflows als Sheet oder eigene Detailseite, nicht in einer überladenen Einzelseite.

## 7. Typografie, Farben, Icons
### 7.1 Typografie
Apple empfiehlt systemkonforme Typografie und verweist auf Dynamic Type auf der Typography-Seite. SF Symbols skalieren mit Dynamic Type. [S17, S18, S19]

**Regeln:**  
- Systemschrift und Text Styles nutzen.  
- Keine hart codierten Mini-Schriften.  
- Titel, Untertitel, Meta-Infos und Hilfstexte über Hierarchie und Abstand trennen, nicht über willkürliche Fonts.

### 7.2 Farben
Apple weist darauf hin, dass Systemfarben sich an Hintergründe, Appearance-Modes und Accessibility anpassen. [S20]

**Regeln:**  
- Systemfarben bevorzugen.  
- Brand-Farbe selektiv einsetzen.  
- Nicht mehrere konkurrierende Akzentfarben gleichzeitig für UI-Chrome einsetzen.  
- Content darf Marke tragen; Controls bleiben systemnah.

### 7.3 Icons
Apple empfiehlt SF Symbols als konsistentes, konfigurierbares Symbolsystem, das mit der Systemtypografie harmoniert. [S18]

**Regeln:**  
- SF Symbols als Primärsystem.  
- Eigene Icons nur, wenn fachlich nötig und stilistisch kompatibel.  
- Gleiche Aktion auf allen Geräten mit gleichem oder sehr ähnlichem Symbol abbilden. [S3]

## 8. Animation und Interaktion
Apple betont, dass Liquid Glass nicht nur optisch, sondern auch in seiner Bewegung funktioniert: reaktionsfreudig, organisch, adaptiv und an die Quelle gebunden. [S2]

**Die JobBridge-Regeln dafür:**
- Animation startet aus dem auslösenden Control oder der aktuellen räumlichen Situation.  
- Menüs/Popovers/Sheets sollen sichtbar eine Beziehung zu ihrem Ursprung haben. [S6, S7]
- Navigation fühlt sich flüssig und unterbrechbar an; Nutzer sollen bei Bedarf schon während Übergängen weiter interagieren können. [S12]
- Keine „show after delay“-Mikroanimationen als Selbstzweck.
- Keine überladenen Parallax-, Glow- oder Bounce-Effekte.

## 9. Accessibility und Internationalisierung
Apple macht klar, dass Accessibility integraler Bestandteil der Plattform ist. Reduced Transparency, Increased Contrast und Reduced Motion greifen automatisch auf Liquid Glass, wenn man Systemmaterial korrekt benutzt. [S2, S21]

**Pflichtregeln:**
- Dynamic Type von Anfang an mitdenken. [S21, S22]
- Semantische Labels für Buttons, Menüs, Suchfelder und Statusanzeigen.  
- Farbe nie als einzige Bedeutungsebene.  
- Touch-Ziele großzügig halten.  
- RTL-Unterstützung bei Bedarf korrekt spiegeln. [S23]
- Strings lokalisierbar halten; SwiftUI arbeitet dafür mit `LocalizedStringKey`. [S24]

## 10. SwiftUI-Implementierung: bevorzugte Bausteine
Für die neue Designsprache ist **SwiftUI-first** die sinnvollste Standardentscheidung. Apple positioniert SwiftUI explizit als Weg, mit wenig Code plattformweit gut aussehende Apps zu bauen, und zeigt die neuen Design-APIs direkt dort. [S25, S26]

**Primäre APIs / Muster für JobBridge:**
- `NavigationStack` [S9]
- `NavigationSplitView` für iPad, wenn sinnvoll [S6]
- `TabView` [S9]
- `toolbar` / `ToolbarItem` / `ToolbarSpacer` [S8]
- `searchable` [S9]
- `searchToolbarBehavior` [S8]
- `tabBarMinimizeBehavior` [S8]
- `tabViewBottomAccessory` [S8]
- `Menu` [S13]
- `sheet` [S7]
- `popover` [S13]
- `confirmationDialog` [S7]
- `alert` [S14]
- `scrollEdgeEffectStyle` [S8]
- `glassEffect` / `GlassEffectContainer` **nur für echte Custom-Sonderfälle** [S4, S8]

**Wichtige Umsetzungsregel:**  
Wenn ein Standard-Container oder Standard-Control bereits automatisch Liquid Glass annimmt, **nicht noch eine zweite Custom-Glass-Schicht darüberlegen**. [S1, S2]

## 11. Konkrete Screen-Regeln für JobBridge
### 11.1 Start / Dashboard
- Fokus auf Content, Status und nächste sinnvolle Aktion.
- Toolbar minimal halten.
- Wichtige globale Aktionen gruppiert oben rechts, nicht als Web-Dropdown.

### 11.2 Suche / Entdecken
- Wenn Suche zentral: Search-Tab. [S6]
- Filter als Sheet oder klarer Unterflow, nicht als Web-Sidebar-Kopie.
- Suchergebnisse als gut lesbare Liste/Kartenmischung im Content-Layer.

### 11.3 Job-Detail
- Große, ruhige Inhaltsfläche.
- Primäre CTA klar hervorgehoben, aber nicht überdesignt.
- Sekundäre Aktionen in Toolbar/Menu.

### 11.4 Bewerbungs-Pipeline
- Status visuell klar, aber nicht bunt-chaotisch.
- Segmente/Pills nur dort, wo sie echte Zustände ordnen.
- Historie und Dokumente in saubere Untersektionen.

### 11.5 Nachrichten
- Fokus auf Lesbarkeit.
- Compose-Bereich unten systemnah und gerundet; Apple zeigt genau solche runderen, keyboard-nahen Eingabeflächen in Beispielen wie Slack. [S10]
- Anhänge und Zusatzaktionen in ein Menu oder klar strukturierte Composer-Aktionen.

### 11.6 Profil / Einstellungen
- Profilbearbeitung als eigener Taskflow, meist Sheet oder navigierter Detailflow.
- Einstellungen streng systemisch; keine Marketing-Optik.

## 12. Arbeitsablauf für den KI-Agenten
Der Agent soll jeden Screen in genau dieser Reihenfolge bauen:

1. **Rolle des Screens bestimmen**  
   Ist das Top-Level-Navigation, Content, Entscheidung, Bearbeitung, Suche, Detail, Bestätigung?

2. **Native Container wählen**  
   `NavigationStack`, `TabView`, `sheet`, `popover`, `Menu`, `alert` usw.

3. **Systemhierarchie respektieren**  
   Erst Layout, Gruppierung, Spacing; erst danach selektive Tinting- oder Prominence-Entscheidungen. [S3]

4. **Liquid Glass automatisch nutzen**  
   Wo Standardkomponenten existieren, diese verwenden. [S1]

5. **Content-Layer sauber halten**  
   Keine unnötigen Glaseffekte auf Karten, Zellen, Formularen, Chats. [S2]

6. **Search, Toolbar, Tab Bar korrekt platzieren**  
   Suche entweder global integriert oder als dedizierter Search-Tab. [S6, S8]

7. **Motion prüfen**  
   Kommt die Präsentation aus ihrer Quelle? Fühlt sie sich leicht, direkt und sinnvoll an? [S2, S7]

8. **Accessibility prüfen**  
   Dynamic Type, Kontrast, Motion, Labels, Touch-Ziele. [S2, S21]

9. **App-Review-Risiko prüfen**  
   Fühlt sich der Screen wie native App-Funktionalität an und nicht wie ein Web-Wrapper? [S15, S16]

## 13. Was der KI-Agent ausdrücklich nicht tun darf
- keine Tailwind-/Web-App-Optik nachbauen
- keine generischen KI-Gradienten, Glas-Container und Schattenbibliotheken stapeln
- keine komplett custom Bottom Navigation bauen, wenn `TabView` reicht
- keine Web-Dropdowns imitieren, wenn `Menu`, `popover`, `sheet` oder `confirmationDialog` passt
- keine künstlichen Toolbar-Hintergründe/Borders hinzufügen [S3]
- keine volle App in einem einzigen Scroll-Screen komprimieren
- keine Copycat-Optik einer fremden App erzeugen [S15]
- keine Template-Anmutung aus „AI app generator“-Bausteinen shippen [S16]

## 14. Copy/Paste-Basisbriefing für den KI-Agenten
> Entwickle JobBridge als hochwertige native iOS-App in SwiftUI-first Architektur. Nutze Apples Standardsysteme und die neue Designsprache mit Liquid Glass, ohne Web-Patterns nachzubauen. Verwende native Navigation (`NavigationStack`/`NavigationSplitView`), native Top-Level-Navigation (`TabView`), native Suche (`searchable` und ggf. Search-Tab), native Präsentationen (`sheet`, `popover`, `Menu`, `confirmationDialog`, `alert`) und native Toolbars (`toolbar`, `ToolbarItem`, `ToolbarSpacer`).  
>  
> Liquid Glass gehört primär in die Navigations- und Kontrollebene, nicht in den Content-Layer. Vermeide glass-on-glass, zusätzliche Fake-Hintergründe hinter Bars und generische KI-UI-Dekoration. Hierarchie entsteht über Layout, Gruppierung, Spacing und selektives Tinting. Tinte nur primäre Aktionen.  
>  
> Wenn auf dem iPhone eine Suchfunktion global wichtig ist, löse sie bevorzugt als Search-Tab oder systemische Toolbar-Suche. Wenn sich ein Fenster oder Menü öffnet, muss es sich wie ein natives Apple-Element verhalten und möglichst sichtbar aus dem auslösenden Element hervorgehen. Verwende für kleine Aktionslisten `Menu`, für kontextuelle schwebende Inhalte `popover`, für fokussierte Aufgaben `sheet`, für bestätigungspflichtige Aktionen `confirmationDialog` oder `alert`.  
>  
> Nutze Systemfarben, SF Symbols, Dynamic Type, Accessibility und lokalisierbare Strings. Baue keine UI, die wie eine verpackte Website, ein Template oder eine Copycat-App wirkt. Die App muss nativ, ruhig, präzise, schnell, räumlich konsistent und eindeutig iOS-konform wirken.

## 15. Release- und Review-Checkliste
Vor jeder nennenswerten iOS-Iteration prüfen:

- Wirkt die App wie eine echte iOS-App statt wie eine Web-Hülle? [S15, S16]
- Sind Top-Level-Bereiche klar über Tabs oder passende Split-/Stack-Navigation organisiert? [S3, S6]
- Sind Suche, Filter, Menüs und modale Flows nativ gelöst? [S6, S7]
- Gibt es unnötige Custom-Glass- oder Custom-Bar-Lösungen? [S1, S2]
- Ist die wichtigste Aktion pro Screen klar, aber nicht überbetont? [S2, S3]
- Sind Zustände für leer/lädt/Fehler genauso sauber wie der Happy Path?
- Funktioniert Dynamic Type?
- Respektiert die App Reduced Motion / Reduced Transparency / Increased Contrast? [S2]
- Ist das Produkt eigenständig genug und nicht bloß ein Template, Katalog oder Web-Clipping? [S15, S16]
- Gibt es für App Review Demo-Zugang, klare Notes und testbare Flows? [S15]

## 16. Quellenindex
**[S1]** Apple Developer – *Adopting Liquid Glass*: Standardkomponenten wie Bars, Sheets, Popovers und Controls übernehmen Liquid Glass automatisch.  
**[S2]** WWDC25 – *Meet Liquid Glass*: Regeln zu Adaptivität, Navigation-Layer, kein Glass im Content-Layer, kein glass-on-glass, selektives Tinting, Reduced Motion/Transparency/Contrast.  
**[S3]** WWDC25 – *Get to know the new design system*: Layout, Gruppierung statt Dekoration, Toolbar-/Tab-Bar-Struktur, Search-Tab, Scroll Edge Effects, konzentrische Formen.  
**[S4]** Apple Developer – *Applying Liquid Glass to custom views*: Custom Glass nur für echte Sonderfälle.  
**[S5]** Apple HIG – *Human Interface Guidelines*: zentrale Designbasis.  
**[S6]** WWDC25 – *Build a SwiftUI app with the new design*: Toolbar-Gruppierung, Search-Muster, Search-Tab, Bottom Accessory, Monochromie, Scroll Edge Effects.  
**[S7]** WWDC25 – *Build a UIKit app with the new design*: Präsentationen, Menüs/Popovers/Sheets morphen aus Quelle, Search in Toolbar/Tab, Tab-Bar-Verhalten.  
**[S8]** SwiftUI API-Doku: `ToolbarSpacer`, `searchToolbarBehavior`, `tabViewBottomAccessory`, `tabBarMinimizeBehavior`, `scrollEdgeEffectStyle`, `glassEffect`.  
**[S9]** SwiftUI API-Doku: `NavigationStack`, `TabView`, `searchable`.  
**[S10]** Apple Developer – *New design gallery*: reale Beispiele zu Such-Tab, Bottom Tab Bar, reduzierter Toolbar-Chrome, abgerundetem Compose-Feld.  
**[S11]** Apple HIG – *Buttons*.  
**[S12]** WWDC25 – *What’s new in UIKit*: flüssige und unterbrechbare Navigationstransitionen.  
**[S13]** SwiftUI API-Doku: `Menu`, `popover`.  
**[S14]** Apple HIG / SwiftUI API-Doku: `Sheets`, `Alerts`, `confirmationDialog`.  
**[S15]** Apple – *App Review Guidelines*: Qualität, einfache und verfeinerte UX, Copycats vermeiden, Demo-Zugang bereitstellen.  
**[S16]** Apple – *App Review Guidelines*, Abschnitt 4.2/4.2.6/4.3: keine Web-Clippings, keine rein template-artigen Generator-Apps, keine Spam-/Template-Anmutung.  
**[S17]** Apple HIG – *Typography*.  
**[S18]** Apple HIG – *SF Symbols*.  
**[S19]** Develop in Swift / SwiftUI-Doku: SwiftUI als Weg zu gut aussehenden Apps mit wenig Code; Dynamic Type.  
**[S20]** Apple HIG – *Color*.  
**[S21]** Apple HIG – *Accessibility*.  
**[S22]** SwiftUI-Doku – `DynamicTypeSize`, Large Content Viewer.  
**[S23]** Apple HIG – *Right to left*.  
**[S24]** SwiftUI-Doku – `LocalizedStringKey`, Preparing views for localization.  
**[S25]** Develop in Swift – App-Design-Zyklus: entdecken, prototypen, testen, iterieren.  
**[S26]** Develop in Swift / SwiftUI – SwiftUI hilft, mit wenig Code plattformweit gut aussehende Apps zu bauen.

## 6.8 Zustände: Laden, Leer, Fehler, Erfolg
Viele KI-generierte UIs sehen nur im Happy Path gut aus. Apple bewertet aber die ganze Experience. Die App muss in **allen Zuständen** sauber und nativer als die Website wirken.

**Pflicht pro Feature:**
- **Loading:** ruhige Skeletons oder progressive Placeholders; kein hektisches Spinner-Feuerwerk.
- **Empty:** sinnvolle Erklärung plus klare nächste Aktion.
- **Error:** knappe Ursache, klarer Wiederholungs- oder Ausweichpfad.
- **Success:** knapp bestätigen; keinen überinszenierten Celebration-Effekt.

**Regel:**  
Status- und Zustandsflächen gehören in den Content-Layer. Nur die auslösenden Controls, Toolbars und systemischen Präsentationen nutzen Glass. [S1, S2]

## 6.9 Formulare und Dateneingabe
JobBridge wird mit hoher Wahrscheinlichkeit Formulare, Präferenzen, Lebenslaufdaten, Anhänge und mehrstufige Eingaben haben. Genau hier kippen viele KI-UIs in Weboptik.

**Regeln für Eingabe-Flows:**
- Längere Bearbeitungen als eigener Edit-Flow oder Sheet, nicht als inline überladene Karte.
- Gruppiere Felder semantisch: Person, Präferenzen, Dokumente, Verfügbarkeit, Gehalt usw.
- Nutze native Picker, Date Pickers, Toggles, Stepper, Menus und Such-Patterns statt pseudo-webiger Input-Chips.
- Validierung sofort verständlich, aber nicht aggressiv.
- Fehlertext direkt am relevanten Feld oder in klarer Gruppenzusammenfassung.
- Keyboard- und Fokusverhalten müssen sich iOS-typisch anfühlen; keine verschobenen Fremd-Layouts.

## 6.10 Listen, Feed und Kartenbreite
Viele KI-Generatoren machen auf iOS zu breite Karten mit zu viel Padding, zu vielen Schatten und zu vielen Informationen pro Block.

**Regeln:**
- Bevorzuge klare vertikale Rhythmik.
- Pro Karte nur die Informationen, die für die Entscheidung in diesem Schritt nötig sind.
- Meta-Infos visuell nachrangig.
- Trenne primäre Aktion, sekundäre Aktion und reine Information klar.
- Nutze großzügigen Weißraum im Content, nicht zusätzliche Glasflächen.
- Falls Bilder/Branding vorkommen, sollen sie den Content stützen; sie dürfen nicht gegen Controls arbeiten. [S3, S10]

## 8.1 Mikrointeraktionen
Mikrointeraktionen sollen präzise und glaubwürdig sein:

- Tap → unmittelbare Rückmeldung
- Auswahl → sichtbarer Zustandswechsel
- Öffnen eines Menüs/Sheets → Herkunft erkennbar
- Suche aktivieren → Feld wächst systemisch und nicht wie ein fremdes Overlay [S6]
- Scrollen → Bars/Tab Bar reagieren zurückhaltend und inhaltsschonend [S3, S8]

## 8.2 Wann Custom Glass überhaupt erlaubt ist
Apple bietet `glassEffect` und `GlassEffectContainer`, aber daraus folgt **nicht**, dass man jetzt beliebige UI-Teile verglasen soll. [S4, S8]

Custom Glass ist nur zulässig, wenn alle vier Bedingungen erfüllt sind:
1. Es gibt kein adäquates natives Standard-Element.
2. Die Funktion liegt weiterhin in der Control-/Navigationsebene.
3. Die Lesbarkeit bleibt in allen Hintergründen stabil.
4. Reduced Motion, Reduced Transparency und Contrast bleiben korrekt respektiert. [S2]

Wenn eine dieser Bedingungen nicht erfüllt ist, **kein Custom Glass**.

## 10.1 SwiftUI-first, UIKit-second
SwiftUI ist der Default. UIKit nur dann ergänzend einsetzen, wenn:
- ein bestimmtes Systemverhalten in SwiftUI noch nicht sauber erreichbar ist,
- ein bestehender nativer Spezial-Controller unverzichtbar ist,
- oder ein Plattformdetail auf iPad/macOS ausnahmsweise UIKit-nahe APIs verlangt. [S6, S7, S26]

**Wichtig:**  
Die Designlogik bleibt gleich. UIKit ist kein Freifahrtschein für eigene Web-artige Komponenten.

## 10.2 Technische Qualitätsregeln für den KI-Agenten
- Keine View mit zu vielen Verantwortlichkeiten.
- Komponenten nach Rollen schneiden: Screen, Section, Row/Card, Control, Modal Content.
- Design-Tokens zentralisieren: Spacing, Corner Logic, Icon Usage, Tint Usage.
- Keine hart codierte Einmaloptik pro Screen.
- Dark Mode, Dynamic Type und State Variants in Previews/Testdaten mitdenken. [S17, S20, S22]

## 10.3 Preview- und QA-Pflicht
Jeder wichtige Screen soll vor Abnahme mindestens in diesen Varianten geprüft werden:
- Light / Dark
- Standardtextgröße / große Textgröße
- leer / geladen / Fehler / gefüllt
- kurze / lange Inhalte
- iPhone kompakt / iPad großzügiger

Der KI-Agent darf einen Screen nicht als „fertig“ behandeln, wenn nur der ideale Happy Path gut aussieht.

## 11.7 Benachrichtigungen, Deep Links, App-Nutzen
Damit JobBridge nicht wie ein App-Wrapper wirkt, sollte die mobile App dort eigenen Mehrwert liefern, wo das Gerät Vorteile hat:

- Push-bezogene Wiedereinstiege
- Deep Links in konkrete Jobs, Chats, Bewerbungen
- schnell erreichbare Suche
- laufender Statuskontext
- kamera-/dateibezogene Dokumentflows, wenn fachlich passend

Diese Punkte sind nicht bloß Nice-to-have, sondern helfen der App, sich von einer reinen Website-Hülle abzuheben. Das ist konsistent mit Apples Mindestanforderung, dass Apps über eine bloße Neuverpackung hinausgehen müssen. [S15, S16]

## 12.1 Design-Workflow nach Apple
Die von dir gelieferte Quelle „Develop in Swift“ ist wichtig, weil Apple dort den Designprozess selbst sehr systematisch beschreibt: Bedürfnisse verstehen, Features daraus ableiten, interaktive Prototypen bauen, testen und iterieren. [S25]

**Pflichtprozess für JobBridge:**
1. Web-Feature verstehen
2. mobiles Ziel neu formulieren
3. natives iOS-Pattern auswählen
4. Screen prototypisch bauen
5. mit echten Flows testen
6. iterativ vereinfachen, bevor man weiter dekoriert

**Wichtiger Punkt:**  
Nicht zuerst „schön machen“ und danach hoffen, dass die Logik passt. Erst Nutzung, dann Formverfeinerung.

## 12.2 Entscheidungsbaum für jede neue UI-Anfrage
Wenn der Agent einen neuen Wunsch bekommt, soll er intern diese Fragen in Reihenfolge beantworten:

1. Ist das Top-Level-Navigation, Kontextaktion, Eingabe, Suche, Bestätigung oder Detail?
2. Welches native Apple-Pattern ist dafür das kleinste passende Pattern?
3. Gehört das Element in Content oder in die Control-/Navigationsebene?
4. Falls Control-/Navigationsebene: übernimmt das System bereits Liquid Glass automatisch?
5. Braucht der Nutzer hier eher unmittelbare Aktion, kurze Kontextansicht oder fokussierte Teilaufgabe?
6. Muss der Übergang sichtbar aus einer Quelle hervorgehen?
7. Ist Accessibility mitgedacht?
8. Würde App Review das eher als native Utility oder eher als Web-Neuverpackung lesen? [S15, S16]

## 13.1 Red Flags für Review und Qualitätsverlust
Sobald eines dieser Muster auftaucht, muss der Agent stoppen und umplanen:

- Ein Screen sieht aus wie ein Dashboard aus einer SaaS-Web-App
- Jede Karte hat ihren eigenen Schatten, Border, Tint und Glass-Effekt
- Die App benutzt zu viele Farben im Chrome
- Der Screen braucht horizontales Denken, obwohl er auf iPhone vertikal gelöst werden sollte
- Ein Dropdown aus der Website wurde 1:1 übernommen
- Suche ist tief im Screen vergraben statt global zugänglich
- Ein Menü/Sheet erscheint losgelöst vom Auslöser
- Dark Mode oder Dynamic Type brechen die Komposition
- Die App wirkt wie „generiert“, nicht wie bewusst entworfen

## 14.1 Kompakte Entscheidungs-Matrix
**Wenn die Web-Version X hat, nutze auf iOS standardmäßig Y:**

- Header-Dropdown → `Menu` / `popover` / `confirmationDialog`
- Overlay-Dialog → `sheet` / `alert`
- Seitenweite Suche im Header → `searchable` / Search-Tab
- Sticky Bottom CTA global → nur wenn wirklich global, sonst in Content
- Filterpanel → meist `sheet`
- Mehr Optionen bei einer Zelle → `Menu` oder `contextMenu`
- Mehrstufige Bearbeitung → navigierter Detailflow oder `sheet`
- Einfache Einstellungsliste → native `Form`-artige Gruppierung, nicht Web-Card-Grid

## 15.1 Definition of Done für jeden Screen
Ein Screen ist erst fertig, wenn alle Punkte erfüllt sind:

- native Container korrekt gewählt
- Toolbar/Tab Bar/Search korrekt platziert
- keine unnötige Deko
- klare primäre Aktion
- Zustände für leer/lädt/Fehler gelöst
- Light/Dark brauchbar
- Dynamic Type brauchbar
- Übergänge wirken systemisch
- keine Web-Anmutung
- keine unnötigen Custom-Komponenten

## 17. Offizielle Referenzen (URLs)
1. Develop in Swift Tutorials — https://developer.apple.com/tutorials/develop-in-swift/
2. Human Interface Guidelines — https://developer.apple.com/design/human-interface-guidelines/
3. Adopting Liquid Glass — https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass
4. Applying Liquid Glass to custom views — https://developer.apple.com/documentation/SwiftUI/Applying-Liquid-Glass-to-custom-views
5. Meet Liquid Glass (WWDC25) — https://developer.apple.com/videos/play/wwdc2025/219/
6. Get to know the new design system (WWDC25) — https://developer.apple.com/videos/play/wwdc2025/356/
7. Build a SwiftUI app with the new design (WWDC25) — https://developer.apple.com/videos/play/wwdc2025/323/
8. Build a UIKit app with the new design (WWDC25) — https://developer.apple.com/videos/play/wwdc2025/284/
9. What’s new in UIKit (WWDC25) — https://developer.apple.com/videos/play/wwdc2025/243/
10. New design gallery — https://developer.apple.com/design/new-design-gallery/
11. NavigationStack — https://developer.apple.com/documentation/SwiftUI/NavigationStack
12. TabView — https://developer.apple.com/documentation/SwiftUI/TabView
13. searchable — https://developer.apple.com/documentation/swiftui/view/searchable%28text%3Aplacement%3Aprompt%3A%29
14. ToolbarSpacer — https://developer.apple.com/documentation/SwiftUI/ToolbarSpacer
15. searchToolbarBehavior — https://developer.apple.com/documentation/swiftui/view/searchtoolbarbehavior%28_%3A%29
16. tabViewBottomAccessory — https://developer.apple.com/documentation/swiftui/view/tabviewbottomaccessory%28content%3A%29
17. tabBarMinimizeBehavior — https://developer.apple.com/documentation/SwiftUI/View/tabBarMinimizeBehavior%28_%3A%29
18. glassEffect — https://developer.apple.com/documentation/swiftui/view/glasseffect%28_%3Ain%3A%29
19. GlassEffectContainer — https://developer.apple.com/documentation/swiftui/glasseffectcontainer
20. scrollEdgeEffectStyle — https://developer.apple.com/documentation/SwiftUI/View/scrollEdgeEffectStyle%28_%3Afor%3A%29
21. Menu — https://developer.apple.com/documentation/swiftui/menu
22. popover — https://developer.apple.com/documentation/swiftui/view/popover%28ispresented%3Aattachmentanchor%3Aarrowedge%3Acontent%3A%29
23. sheet — https://developer.apple.com/documentation/swiftui/view/sheet%28ispresented%3Aondismiss%3Acontent%3A%29
24. confirmationDialog — https://developer.apple.com/documentation/swiftui/view/confirmationdialog%28_%3Aispresented%3Atitlevisibility%3Aactions%3Amessage%3A%29
25. Alert — https://developer.apple.com/documentation/SwiftUI/Alert
26. Buttons (HIG) — https://developer.apple.com/design/human-interface-guidelines/buttons
27. Color (HIG) — https://developer.apple.com/design/human-interface-guidelines/color
28. Typography (HIG) — https://developer.apple.com/design/human-interface-guidelines/typography
29. SF Symbols (HIG) — https://developer.apple.com/design/human-interface-guidelines/sf-symbols
30. Accessibility (HIG) — https://developer.apple.com/design/human-interface-guidelines/accessibility
31. Right to left (HIG) — https://developer.apple.com/design/human-interface-guidelines/right-to-left
32. App Review Guidelines — https://developer.apple.com/app-store/review/guidelines/