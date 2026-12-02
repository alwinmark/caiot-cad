## **Arc42 – Entscheidungslog (konsolidiert)**

Zweck dieses Dokuments: Alle bisher getroffenen, impliziten Architekturentscheidungen einmal zentral festhalten (ADR-ähnlich), damit sie anschließend sauber in **Kapitel 4: Lösungsstrategie** und **Kapitel 5: Bausteinsicht** eingearbeitet werden können.

---

### **ADR-001 – Edge/Core-Aufteilung (Voice Nodes \+ AI Core Box)**

**Entscheidung:** Edge-Nodes (Raspberry Pi \+ AI HAT+2) übernehmen Wakeword \+ Speaker-ID \+ Raumautorität; ein/zwei stärkere AI-Core-Boxen (AMD-APU Mini-PC) übernehmen LLM-Routing, Embeddings, Tool-Runtime, Memory und Policies.  
**Motivation:** Latenzarm im Raum, skalierbar, datenschutzfreundlich, günstige Edge-Hardware, zentraler „Brain“-Knoten mit guter Wartbarkeit.  
**Konsequenzen:** k3s/Orchestrierung sinnvoll; klare Policy-Grenzen (Edge ist „dumm“, Core ist „schlau“).

### **ADR-002 – k3s als Laufzeit/Orchestrierung**

**Entscheidung:** k3s als leichtgewichtiges Cluster-Orchestrierungs-Backbone; GitOps/IaC als Betriebsmodell.  
**Motivation:** Reprovisionierung, Self-Healing, verteilte Workloads, deklarative Konfiguration.  
**Konsequenzen:** Node-Join/Bootstrap, Netzwerk-Policies, Observability.

### **ADR-003 – Immutable Edge Nodes \+ Full Reprovision**

**Entscheidung:** Edge Nodes sind „cattle“. Bei Problemen: vollständiges Wipe \+ Re-Provisioning (nicht nur Factory-Reset).  
**Motivation:** Verhindert „verbasteln“, reduziert Debug-/Wartungskosten.  
**Konsequenzen:** Bootstrapping (WPS/Netz), Zertifikate/Keys neu, State möglichst zentral.

### **ADR-004 – Controlled Egress / Online-Worker**

**Entscheidung:** Onlinezugriff über klar abgegrenzten Online-Worker (Sandbox/Policy). Option: zusätzliche VM-Isolation später.  
**Motivation:** Schadensradius reduzieren (Egress/Parsing/Dependencies). Prompt-Injection wird primär durch Tool-Gating/Policies adressiert.  
**Konsequenzen:** Egress-Allowlist/Proxy, klare Zustandsmeldung „offline/online“.

### **ADR-005 – Offline-First mit transparenter Kommunikation**

**Entscheidung:** Offline-Modus ist Default. Bei Online-Recherche: explizite Meldung; bei fehlendem Netz: Task-Queue \+ Benachrichtigung bei Wiederverfügbarkeit.  
**Motivation:** Robustheit, Erwartungsmanagement.  
**Konsequenzen:** Job-Queue, Retry-Mechanismus, UX-Status.

### **ADR-006 – Device Autodiscovery über USB \+ Katalog**

**Entscheidung:** Module werden am Edge über Linux/udev/USB-Events erkannt. Ein zentral provisionierter, versionierter Katalog mappt USB-Signaturen → Treiber/Runtime.  
**Motivation:** Low-level, robust, einfach erweiterbar.  
**Konsequenzen:** Discovery-Agent, Katalog-Schema, Healthchecks.

### **ADR-007 – Trusted Publisher Repositories (Linux-Repo-Modell)**

**Entscheidung:** Erweiterungen/Treiber kommen aus signierten Repositories. Admin wählt Publisher-Zertifikate als „trusted“; Trust wird auf alle Edge Nodes provisioniert.  
**Motivation:** OSS-/Hersteller-Erweiterbarkeit ohne Supply-Chain-Chaos.  
**Konsequenzen:** Truststore-Management, Scopes, Signaturprüfung, Sandbox für Treiber.

### **ADR-008 – Capability-/Policy-Gating für Tools & Secrets**

**Entscheidung:** Treiber/Extensions bekommen keine Secrets; Aktionen laufen über Tool-Runtime mit Policies (Rollen: Kinder/Gäste/Admin) und Auditlog.  
**Motivation:** Sicherheit/Datenschutz, insbesondere mit Kindern.  
**Konsequenzen:** Policy Engine, Secret Store, Audit.

### **ADR-009 – IR als Edge-Standardfeature**

**Entscheidung:** IR-Sender pro Raum/Edge Node zur Steuerung von Legacy-Geräten.  
**Motivation:** Cloudunabhängig, deterministisch, hoher Nutzerwert.  
**Konsequenzen:** Line-of-sight, IR-Fenster im Gehäuse, Code-Management.

### **ADR-010 – Kamera/Präsenzsensoren als lokale Event-Sensorik**

**Entscheidung:** Kamera/PIR/mmWave optional, lokal ereignisbasiert; Rohdaten werden nach Verarbeitung verworfen (Security-Mode separat).  
**Motivation:** Sensorfusion, Raumkontext, Privacy-by-default.  
**Konsequenzen:** Event-Schema, Storage-Policies.

### **ADR-011 – Security-Mode als separates Subsystem**

**Entscheidung:** Dashcam-/Security-Funktion (armed when away, event clips, retention) als eigenes Subsystem mit strikter Datenklassifizierung.  
**Motivation:** Andere Qualitätsanforderungen (Confidentiality/Integrity/Availability).  
**Konsequenzen:** Verschlüsselter Storage, Rollen, Audit, False-Positive-Strategie.

### **ADR-012 – Passive Kühlung \+ resonanzarme Aufstellung**

**Entscheidung:** Edge Nodes passive-first; thermische Kopplung an Metallmantel/Heatspreader; Entkopplungsfüße gegen Resonanz.  
**Motivation:** Lautstärke/Energie, Schlafzimmer/Nachttisch-tauglich.  
**Konsequenzen:** Thermal Path Design, Gehäusematerialmix.

### **ADR-013 – Modularer Kühlmantel (0/8/15 Metallsegmente)**

**Entscheidung:** 3D-gedrucktes Trägergehäuse mit Inlets für thermisch gekoppelte Metallsegmente (0/8/15). Pads statt Paste für tauschbare Interfaces.  
**Motivation:** Skalierbare Kühlleistung je Einsatzort (Wohnraum/Küche).  
**Konsequenzen:** Pressung/Klemmung, Heatspreader-Ring, Serviceability.

### **ADR-014 – Umgebungs-Temperatursensor thermisch entkoppelt**

**Entscheidung:** Raumfühler in belüfteter, thermisch isolierter Messkammer (seitlich unten), zusätzlich interne Systemtemperatur zur Selbstüberwachung.  
**Motivation:** Automationen (Heizung/Rollos) brauchen Raumluft, nicht Gehäusetemperatur.  
**Konsequenzen:** Messkammer-Design, Software-Filter.

### **ADR-015 – Tamper-Evidence \+ FDE/TPM (AI Core)**

**Entscheidung:** AI-Core mit FDE (LUKS) \+ TPM/Measured Boot; optional Gehäuse-Tamper-Switch als Lockdown-Trigger.  
**Motivation:** Schutz bei Diebstahl/physischer Manipulation.  
**Konsequenzen:** Recovery-Flow, Schlüsselmanagement.

---

## **Nächste Schritte**

1. **Kapitel 4**: Diese ADRs als „Architekturentscheidungen“ mit Zielkonfliktbezug einbauen.  
2. **Kapitel 5**: Bausteine ableiten (Edge Node, AI Core, Discovery Agent, Repo/Trust, Online Worker, Policy Engine, Storage).  
3. **Mechanik**: OpenSCAD/FreeCAD Modell für Edge Node (Hex-Mantel \+ Heatspreader-Ring \+ Segment-Inlets \+ Sensorfenster).
