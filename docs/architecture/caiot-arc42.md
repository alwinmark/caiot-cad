# CAIOT – Systemarchitektur (arc42)

Status: rekonstruierter Arbeitsstand, 2026-12-02. Kapitel 1–5 bilden die konsolidierte Basis; Kapitel 6–12 sind ergänzende Arbeitsentwürfe, keine neu beschlossenen Entscheidungen.

## Dokumentkontext

- `ADR-CAIOT.md`: maßgebliche Quelle für Architekturentscheidungen ADR-001 bis ADR-015.
- `caiot-arc42.md`: Systembeschreibung und Ableitung der Entscheidungen.
- [caiot-cad](https://github.com/alwinmark/caiot-cad): mechanische Konstruktion; Repository-Inhalt wurde für diese Rekonstruktion nicht geprüft.
- Die bisher hinterlegte `architecture.md` enthält Protopipe-Kontext und ist keine CAIOT-Quelle.

Für nachfolgende Chats: ADRs nicht stillschweigend überschreiben. Vorschläge, offene Fragen und abgeleitete Anforderungen von beschlossenen Entscheidungen unterscheiden. Bei Widersprüchen die ADRs und den Nutzer konsultieren. Dieses Dokument rekonstruiert den verfügbaren Diskussionsstand, nicht den exakten Wortlaut der ursprünglichen Kapitel.

## 1. Einführung und Ziele

### 1.1 Aufgabenstellung

CAIOT soll ein smarter Home Assistant sein, der über reine Sprachbefehle und isolierte Automationen hinausgeht. Er verbindet lokale KI, raumbezogene Interaktion, Sensorik, Gerätesteuerung und kontextbezogene Assistenz in einem modularen, privat betriebenen System.

Wesentliche Fähigkeiten:

- Sprachinteraktion mit lokaler Wakeword-Erkennung, Sprecheridentifikation und Raumkontext.
- Kontextbezogene Assistenz mit LLM-Routing, Memory und kontrollierter Tool-Ausführung.
- Lokale Steuerung von Haushaltsgeräten einschließlich IR-basierter Bestandsgeräte.
- Erweiterbare Sensorik und Aktorik; lokale Verarbeitung von Präsenzereignissen.
- Transparente Online-Recherche bei Bedarf; Grundfunktionen ohne Internet.
- Zentraler Betrieb und reproduzierbare Wiederherstellung verteilter Raumgeräte.

### 1.2 Qualitätsziele

| Ziel | Bedeutung |
|---|---|
| Datenschutz und Sicherheit | Lokale Verarbeitung, minimale Datenhaltung, explizite Berechtigungen und kontrollierter Internetzugriff. |
| Offline-Fähigkeit | Lokale Funktionen dürfen nicht von Cloud-Diensten abhängen. |
| Wartbarkeit | Austauschbare, vollständig reprovisionierbare Edge Nodes; deklarativer Betrieb. |
| Erweiterbarkeit | Mechanisch und elektrisch modulare Hardware sowie vertrauenswürdige Softwareerweiterungen. |
| Alltagstauglichkeit | Raumbezogene, latenzarme Interaktion und geräuscharmer Betrieb in Wohn- und Schlafräumen. |

Die Reihenfolge ist keine bestätigte Priorisierung; quantitative Zielwerte sind offen.

### 1.3 Stakeholder

Abgeleitete Rollen: Bewohner (einschließlich Kinder), Gäste, Haushaltsadministratoren, Entwickler und Hersteller von Erweiterungen. Administratoren verwalten Trust, Policies und Geräte; Bewohner nutzen Assistenz und Automationen entsprechend ihrer Berechtigungen.

## 2. Randbedingungen

### 2.1 Technische und betriebliche Randbedingungen

- Lokaler Betrieb im Haushaltsnetz; Internetzugriff ist eine kontrollierte Zusatzfähigkeit (ADR-004/005).
- Edge/Core-Aufteilung; Raspberry Pi mit AI HAT+2 und AMD-APU-Mini-PC als dokumentierte Hardwarebasis (ADR-001), konkrete Dimensionierung offen.
- k3s und deklarativer Betrieb über GitOps/IaC (ADR-002).
- Edge Nodes sind vollständig reprovisionierbar; persistenter fachlicher Zustand liegt möglichst zentral (ADR-003).
- USB-basierte Modulerkennung und signierte Publisher-Repositories (ADR-006/007).

### 2.2 Hardware und Gehäuse

- Edge Nodes sind wohnraumtaugliche Geräte für dauerhaften Betrieb; passive Kühlung hat Vorrang, resonanzarme Aufstellung ist vorgesehen (ADR-012).
- Mechanische und elektrische Erweiterbarkeit ist ein Designziel; Schnittstellen und Toleranzen müssen noch spezifiziert werden.
- Kühlleistung soll durch austauschbare Metallsegmente skalierbar sein (ADR-013).
- Raumtemperaturmessung muss thermisch von der Geräteabwärme entkoppelt sein (ADR-014).
- IR benötigt geeignete optische Austrittsflächen und Sichtverbindung (ADR-009).
- Ein zentraler Core im Serverschrank moderner Häuser ist eine diskutierte Aufstellungsoption, keine Pflicht.

### 2.3 Offene Randbedingungen

Budget, Leistungsaufnahme, Abmessungen, elektrische Sicherheit, Brandschutz, thermische Grenzwerte, Schallpegel, Netzwerkverfügbarkeit und regulatorische Anforderungen sind noch zu konkretisieren.

## 3. Kontextabgrenzung

### 3.1 Fachlicher Kontext

| Nachbar / Akteur | Austausch |
|---|---|
| Bewohner und Gäste | Sprache, Antworten, Benachrichtigungen, autorisierte Aktionen |
| Administrator | Provisionierung, Truststore, Policies, Wartung |
| Haushaltsgeräte | Steuerbefehle, Zustände und Ereignisse |
| Raumumgebung | Audio, Temperatur, optionale Präsenz- und Kameraereignisse |
| Publisher | Signierte Erweiterungen und Metadaten |
| Internetdienste | Kontrollierte Recherche und freigegebene externe Interaktionen |

### 3.2 Technischer Kontext

Edge Nodes und Core kommunizieren über das lokale IP-Netz. Module werden über USB erkannt; IR dient als lokaler Aktor. Weitere IoT-Protokolle, Home-Assistant-Integration, WLAN-/LAN-Anforderungen und API-Verträge sind nicht abschließend festgelegt.

```mermaid
flowchart LR
  U[Bewohner] <--> E[Edge Nodes]
  E <--> C[AI Core]
  E <--> D[Sensoren und Aktoren]
  A[Administrator] --> C
  P[Publisher-Repositories] --> C
  C <--> W[Online Worker]
  W <--> I[Internetdienste]
```

Logische Kontextdarstellung; keine Festlegung konkreter Netzwerksegmente oder physischer Deployments.

## 4. Lösungsstrategie

| Strategie | Architekturbezug |
|---|---|
| Raumnahe Verarbeitung, zentrale Intelligenz | ADR-001 |
| Deklarative Orchestrierung und vollständiger Neuaufbau | ADR-002/003 |
| Offline-first und isolierter Onlinezugriff | ADR-004/005 |
| Hardware-Discovery und kontrollierte Software-Lieferkette | ADR-006/007 |
| Policy-vermittelte Aktionen und Secret-Isolation | ADR-008 |
| Lokale IR-Steuerung und datensparsame Sensorik | ADR-009/010 |
| Separater Security-Mode | ADR-011 |
| Passive, modulare Kühlung und entkoppelte Messung | ADR-012/013/014 |
| Schutz zentraler Daten und Boot-Integrität | ADR-015 |

Zentrale Intelligenz reduziert die Anforderungen an Raumgeräte, erhöht aber die Abhängigkeit vom Core. Offline-first bedeutet zunächst Unabhängigkeit vom Internet, nicht automatisch Unabhängigkeit vom Core. Signaturen belegen Herkunft und Integrität, nicht die Unbedenklichkeit von Erweiterungen.

## 5. Bausteinsicht

### 5.1 Systemzerlegung

| Baustein | Verantwortung |
|---|---|
| Edge Node | Wakeword, Sprecheridentifikation, Raumkontext, lokale Sensorik und Aktorik |
| AI Core | LLM-Routing, Embeddings, Memory, Tool-Runtime und Policies |
| Discovery Agent | USB-Ereignisse erkennen, Module anhand des Katalogs zuordnen |
| Katalog / Repository / Trust | Versionierte Modulzuordnung, Publisher-Vertrauen und Signaturprüfung |
| Provisionierung / Orchestrierung | Deklarativer Sollzustand, Node-Bootstrap, Updates und Wiederherstellung |
| Online Worker | Kontrollierter externer Zugriff, Isolation und Statuskommunikation |
| Policy Engine / Tool-Runtime | Autorisierung, Ausführungskontrolle und Audit |
| Secret Store | Geschützte Zugangsdaten; keine direkte Weitergabe an Erweiterungen |
| Storage / Memory | Zentraler persistenter Zustand und Datenlebenszyklus |
| Security-Subsystem | Separat klassifizierte Sicherheitsereignisse und Clips |

Die Tabelle beschreibt logische Verantwortlichkeiten, nicht zwingend eigenständige Microservices.

### 5.2 Edge Node

Hardwarebasis gemäß ADR-001; lokale Audioverarbeitung, IR als Standardfeature, optionale Kamera/PIR/mmWave-Sensorik. USB-Module werden über Discovery und den zentral bereitgestellten Katalog integriert. Erweiterungen unterliegen Trust- und Policy-Grenzen. Normale Sensorrohdaten werden nach Verarbeitung verworfen; der Security-Mode ist davon getrennt.

### 5.3 AI Core

Ein oder zwei leistungsfähigere AMD-APU-Mini-PCs als dokumentierter Ansatz. Der Core übernimmt KI-Verarbeitung, Tool-Ausführung, Memory, Policies und zentrale Betriebsfunktionen. FDE (LUKS) und TPM/Measured Boot schützen zentrale Daten; ein Tamper-Switch ist optional. Hochverfügbarkeit, Datenreplikation und Datenbankwahl sind offen.

### 5.4 Mechanische Architektur

Beschlossen: passiv bevorzugte Kühlung, Heatspreader/Metallmantel, entkoppelte Füße, gedruckter Träger mit 0/8/15 Metallsegmenten und austauschbaren Wärmeleitpads. Separater belüfteter Raumtemperatur-Messbereich seitlich unten; interne Temperaturüberwachung.

Diskutierte, noch nicht als ADR bestätigte Designvarianten:

- Hexagonale, stapelbare Module mit mechanischer Führung und ringförmig angeordneten Pogo-Pins am Rand.
- Seitliche Lufteinlässe im unteren Drittel, zentraler durchgehender Luftkanal, Kühlrippen im Luftstrom.
- Alternativ geschlossener Körper mit Kupfer-Wärmeführung zu Außenrippen und vertikal ausgerichteten Rippenkanälen für natürliche Konvektion.

Die Varianten sind gegen ADR-013, thermische Simulation, elektrische Kontaktierung, Stabilität und Fertigbarkeit zu prüfen. Keine Festlegung auf eine der Varianten. Pinout, Leistung, Hot-Plug, Kontaktlebensdauer und Maße bleiben offen.

## 6. Laufzeitsicht (Arbeitsentwurf)

### 6.1 Sprachinteraktion

Edge erkennt Wakeword und Sprecher, übermittelt benötigten Kontext an Core; Core verarbeitet die Anfrage, prüft bei Aktionen die Berechtigung und führt freigegebene Tools aus. Antwort geht an den zuständigen Raum. Sprecheridentifikation allein sollte nicht als hinreichende Authentifizierung für kritische Aktionen gelten (Vorschlag).

### 6.2 Modulintegration

USB-Ereignis → Katalogzuordnung → Prüfung des Publisher-Vertrauens und der Signatur → Bereitstellung der Runtime → Healthcheck → Freigabe der Fähigkeiten nach Policy. Fehlerbehandlung und genaue Reihenfolge sind zu spezifizieren.

### 6.3 Online-Recherche

Core delegiert erlaubte externe Recherche an den Online Worker; Nutzer erhält eine Statusmeldung. Bei fehlender Verbindung wird der geeignete Auftrag in die Queue gestellt und nach Wiederverfügbarkeit bearbeitet; Nutzer wird benachrichtigt. Externe Inhalte sind nicht automatisch vertrauenswürdig.

### 6.4 Wiederherstellung

Edge wird vollständig neu provisioniert, statt manuell repariert. Zertifikate und Schlüssel werden neu bereitgestellt. PXE beziehungsweise Netzwerkboot durch den Core, einschließlich vollständigem Wipe bei Kopplung, ist ein diskutierter Designvorschlag, kein Pflichtkriterium. Sichere Bootkette, Identitätsprüfung, Widerruf alter Credentials und Hardwareunterstützung sind zu klären.

## 7. Verteilungssicht (Arbeitsentwurf)

Core im lokalen Netz, Edge Nodes verteilt in Räumen, Module an den Edge Nodes. k3s als Orchestrierungsbasis; genaue Control-Plane-/Worker-Verteilung offen. Ein Serverschrank ist eine mögliche Core-Aufstellung. Online Worker ist logisch isoliert; zusätzliche VM-Isolation optional. Netzwerksegmentierung, Backup-Ziel und Ausfalltopologie sind noch nicht entschieden.

## 8. Querschnittliche Konzepte (Arbeitsentwurf)

- Security: Capability-Gating, Rollen, Audit, Secret Store, Publisher-Trust, kontrollierter Egress und geschützter Core-Boot.
- Datenschutz: lokale Verarbeitung, Datenminimierung, getrennte Security-Daten und Retention.
- Betrieb: GitOps/IaC, reproduzierbare Images, Healthchecks, Observability, vollständige Reprovisionierung.
- Daten: zentrale Persistenz bevorzugt; Datenbanktechnologie, Schema, Backup und Löschkonzept offen.
- Hardware: austauschbare Module, passive Kühlung bevorzugt, getrennte System- und Raumtemperaturmessung.

## 9. Architekturentscheidungen

Siehe [ADR-CAIOT.md](ADR-CAIOT.md), ADR-001 bis ADR-015. Kapitel 4 enthält die Zuordnung zur Lösungsstrategie. PXE, Serverschrank-Aufstellung und alternative Gehäusevarianten sind noch keine beschlossenen ADRs. Neue Entscheidungen werden im ADR-Dokument festgehalten und anschließend in die betroffenen arc42-Sichten übernommen.

## 10. Qualitätsanforderungen (vorgeschlagene Prüfszenarien)

| Szenario | Erwartung | Messgröße (Zielwert offen) |
|---|---|---|
| Internet fällt aus | Lokale Assistenz bleibt nutzbar | Erfolgsrate lokaler Aufgaben |
| Edge wird ersetzt | Zentraler Sollzustand wird wiederhergestellt | Wiederherstellungszeit |
| Nicht vertrauenswürdiges Modul | Keine ungeprüfte Runtime-Freigabe | Abgewiesene Installationen |
| Kind fordert gesperrte Aktion an | Policy verhindert Ausführung | Unautorisierte Aktionen |
| Dauerlast im Wohnraum | Sicherer, geräuscharmer Betrieb | Temperatur, Schallpegel, Throttling |
| Gerät erwärmt sich | Raumfühler bleibt hinreichend genau | Messabweichung zur Referenz |

## 11. Risiken und technische Schulden (Arbeitsentwurf)

- Core als möglicher Single Point of Failure; Verhalten bei Core-Ausfall und HA-Konzept offen.
- k3s-Ressourcenbedarf und Komplexität auf Edge-Hardware müssen validiert werden.
- Reprovisionierung allein garantiert keine Wiederherstellung nach Firmware- oder Bootketten-Kompromittierung.
- Sprecheridentifikation, Prompt-Injection und signierte, aber schädliche Erweiterungen benötigen zusätzliche Schutzmaßnahmen.
- Thermische Tragfähigkeit gestapelter Module, Pogo-Pin-Zuverlässigkeit und Sensor-Messfehler sind nicht nachgewiesen.
- Datenbankwahl, Retention, Backup/Restore, Schlüssel-Recovery und konkrete Schnittstellen fehlen.

## 12. Glossar

| Begriff | Bedeutung im Projekt |
|---|---|
| CAIOT | Projektname des lokalen smarten Home Assistant; ausgeschriebene Bedeutung hier nicht festgelegt. |
| Edge Node / Voice Node | Raumbezogenes Gerät für lokale Interaktion und Hardwareintegration. |
| AI Core / Core Box | Zentraler KI- und Betriebsbaustein. |
| Raumautorität | Zuständigkeit eines Edge Node für seinen Raum; genaue Semantik offen. |
| Online Worker | Kontrollierter Baustein für externe Kommunikation. |
| Full Reprovision | Vollständiger Neuaufbau eines Edge Node aus definiertem Sollzustand. |
| Trusted Publisher | Vom Administrator als vertrauenswürdig eingestufter Herausgeber signierter Erweiterungen. |
| Security-Mode | Separates Subsystem für sicherheitsbezogene Ereignisse und Aufzeichnungen. |
| PXE | Netzwerkboot-Verfahren; als Provisionierungsoption diskutiert. |
