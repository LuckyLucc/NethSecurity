# 🛡️ NethWatcher – README

## 📌 Panoramica

**NethWatcher** è una piattaforma avanzata per il monitoraggio della sicurezza di rete, progettata per attività di **network analysis**, **vulnerability assessment** e **security event tracking**.
Il progetto integra strumenti di raccolta dati, database locali e componenti di analisi per fornire una visione centralizzata dello stato di sicurezza di sistemi e infrastrutture.

---

## ⚙️ Funzionalità principali

* 🔍 **Monitoraggio dei target**

  * Gestione e tracciamento di host e dispositivi di rete
  * Database locale dei target (`targets.db`)

* 🧠 **Analisi vulnerabilità**

  * Integrazione con database CVE (`cve_database.db`)
  * Correlazione tra servizi e vulnerabilità note

* 🚨 **Security Event Tracking**

  * Raccolta eventi di sicurezza (`security_events.db`)
  * Logging e analisi attività sospette

* 🧪 **Ambiente pentest integrato**

  * Virtual environment Python dedicato (`/pentest`)
  * Tool già pronti (es. Scapy, Flask, ecc.)

* 🌐 **Estendibilità**

  * Architettura modulare
  * Possibilità di integrare nuovi scanner o moduli di analisi

---

## 🗂️ Struttura del progetto

```
NethWatcher_Prop_Custom/
│
├── netwatcher_workspace/
│   └── data/
│       ├── targets.db
│       ├── cve_database.db
│       └── security_events.db
│
├── pentest/
│   ├── bin/
│   ├── lib/
│   └── pyvenv.cfg
│
└── (altri moduli e componenti)
```

### Descrizione delle cartelle principali

* **`netwatcher_workspace/data/`**

  * Contiene i database SQLite utilizzati dal sistema

* **`pentest/`**

  * Ambiente virtuale Python isolato
  * Include dipendenze e tool per test di sicurezza

---

## 🚀 Installazione

### Prerequisiti

* Python 3.10+
* pip
* Sistema Linux/macOS (consigliato)

### Setup

1. Clona o estrai il progetto:

   ```bash
   unzip NethWatcher_Prop_Custom.zip
   cd NethWatcher_Prop_Custom
   ```

2. Attiva l’ambiente virtuale:

   ```bash
   source pentest/bin/activate
   ```

3. (Opzionale) Installa dipendenze aggiuntive:

   ```bash
   pip install -r requirements.txt
   ```

---

## ▶️ Utilizzo

A seconda dei moduli implementati, puoi:

* Avviare un servizio Flask:

  ```bash
  flask run
  ```

* Eseguire script di scansione:

  ```bash
  python scanner.py
  ```

* Interagire con i database:

  ```bash
  sqlite3 netwatcher_workspace/data/targets.db
  ```

---

## 🧩 Componenti chiave

| Componente  | Descrizione                   |
| ----------- | ----------------------------- |
| Targets DB  | Elenco dispositivi monitorati |
| CVE DB      | Database vulnerabilità        |
| Events DB   | Log eventi sicurezza          |
| Pentest Env | Tool e librerie per test      |

---

## 🔐 Sicurezza

⚠️ Questo progetto include strumenti potenzialmente offensivi.
Utilizzalo **solo in ambienti autorizzati** e per scopi legittimi (lab, audit, ricerca).

---

## 📈 Possibili sviluppi futuri

* Dashboard web avanzata
* Integrazione con API esterne (es. threat intelligence)
* Automazione scansioni periodiche
* Sistema di alert in tempo reale
* Supporto multi-utente

---

## 👨‍💻 Autore

Progetto personalizzato **NethWatcher** – versione custom per monitoraggio e pentesting realizzato da: SqueezeMangroove

---

## 📄 Licenza

Da definire (consigliato: MIT / GPL a seconda dell’uso).

---

## 💡 Note finali

Questo progetto è una base solida per:

* SOC (Security Operations Center) lightweight
* Laboratori di cybersecurity
* Tool personalizzati di pentesting

Può essere facilmente esteso per adattarsi a diversi scenari operativi.
Qualisasi utilizzo illecito o non autorizzato è espressamente ripudiato dal creatore del codice.
Il come e il dove utilizzare il codice è a discrezione dell'utente finale che lo usa, non del proprio creatore.

---
