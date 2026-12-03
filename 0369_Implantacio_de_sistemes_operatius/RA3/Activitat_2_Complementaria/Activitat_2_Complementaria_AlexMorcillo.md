<!-- Aquest codi és necessari només per passar el markdown a pdf amb les pautes demanades a l'activitat -->

<style>
@page {
  margin: 2.5cm;
  @bottom-right {
    content: counter(page);
    font-size: 10pt;
    font-family: sans-serif;
  }
}

body {
  font-family: Arial, Helvetica, sans-serif;
  font-size: 11pt;
  line-height: 1.5;
}

ul {
  padding-left: 20px;
}

code {
  color: rgb(234, 128, 0) !important;
  background-color: rgb(40, 40, 40);
  padding: 2px 4px;
  border-radius: 3px;
}

.resposta {
  color: #1a5276;
  font-weight: bold;
}

.portada {
  text-align: center;
  padding-top: 50px;
}

.portada h1 {
  font-size: 24pt;
  margin-bottom: 20px;
}

.portada h3 {
  font-size: 16pt;
  color: #555;
  margin-bottom: 40px;
}

.portada .dades {
  font-size: 12pt;
  margin-top: 150px;
  text-align: left;
  border-left: 4px solid #ea8000;
  padding-left: 15px;
}

h2 {
  page-break-before: always;
}

.index-personalitzat {
  font-size: 14pt;
  line-height: 2;
}

.nota {
  font-size: 8pt;
  color: rgb(40, 40, 40);
}

kbd {
  display: inline-block;
  padding: 2px 6px;
  font-family: monospace;
  font-size: 9.5pt;
  font-weight: bold;
  line-height: 1.1;
  color: #24292f;
  background-color: #f6f8fa;
  border: 1px solid #d0d7de;
  border-bottom-width: 2px;
  border-radius: 4px;
  box-shadow: inset 0 -1px 0 #d0d7de;
}

img {
  display: block;
  margin: 14px auto;
  max-width: 95%;
  object-fit: contain;
  border: 1px solid #d0d7de;
  border-radius: 6px;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
  page-break-inside: avoid;
}

.fila-sbs {
  display: flex;
  align-items: center;
  justify-content: space-evenly;
  gap: 18px;
  margin: 14px 0;
  page-break-inside: avoid;
  flex-wrap: wrap;
}

.fila-sbs img {
  margin: 0;
  flex-shrink: 0;
}

.fila-sbs .text-costat {
  flex: 1;
}

.callout-note, .callout-tip, .callout-important, .callout-warning {
  padding: 10px 14px;
  margin: 14px 0;
  border-left: 4px solid;
  border-radius: 4px;
  background-color: #f8f9fa;
  page-break-inside: avoid;
}

.callout-title {
  font-weight: bold;
  display: block;
  margin-bottom: 4px;
}

/* NOTE */
.callout-note { border-color: #0969da; background-color: #f0f7ff; }
.callout-note .callout-title { color: #0969da; }

/* TIP */
.callout-tip { border-color: #1a7f37; background-color: #f0fdf4; }
.callout-tip .callout-title { color: #1a7f37; }

/* IMPORTANT */
.callout-important { border-color: #8250df; background-color: #f8f5ff; }
.callout-important .callout-title { color: #8250df; }

/* WARNING */
.callout-warning { border-color: #d1242f; background-color: #fff5f5; }
.callout-warning .callout-title { color: #d1242f; }

table {
  border-collapse: collapse;
  border-spacing: 0;
  width: auto;
  max-width: 100%;
  margin: 14px 0;
  font-size: 10.5pt;
}

thead {
  display: table-header-group;
}

tr {
  background-color: #ffffff;
  page-break-inside: avoid;
  break-inside: avoid;
}

tbody tr:nth-child(even) {
  background-color: #f6f8fa;
}

th, td {
  border: 1px solid #d0d7de;
  padding: 6px 13px;
}

th {
  font-weight: bold;
  background-color: #ffffff;
}

ol ol {
  list-style-type: upper-roman;
}

ol ol::marker,
ol ol li::marker {
  font-family: 'Times New Roman', Times, serif;
}


</style>
<script>
document.addEventListener("DOMContentLoaded", () => {
  const types = {
    "[!NOTE]": { cls: "callout-note", label: "ℹ️ Nota" },
    "[!TIP]": { cls: "callout-tip", label: "💡 Consell" },
    "[!IMPORTANT]": { cls: "callout-important", label: "❗ Important" },
    "[!WARNING]": { cls: "callout-warning", label: "⚠️ Atenció" }
  };

  document.querySelectorAll("blockquote").forEach(bq => {
    const firstP = bq.querySelector("p");
    if (!firstP) return;
    const text = firstP.innerHTML.trim();

    for (const [tag, info] of Object.entries(types)) {
      if (text.startsWith(tag)) {
        bq.className = info.cls;
        bq.style.color = "inherit";
        firstP.innerHTML = `<span class="callout-title">${info.label}</span>` + text.slice(tag.length).replace(/^<br\s*\/?>/i, "");
        break;
      }
    }
  });
});
</script>

<!-- PORTADA -->

<div class="portada">
  <h1>RA3 :  Activitat 2 ALTERNATIVA AMPLIADA – Automatització Windows i Linux</h1>
  <h3>Implantació de Sistemes Operatius (0369)</h3>

  <div class="dades">
    <p><strong>Cicle Formatiu:</strong> Administració de Sistemes Informàtics en Xarxa, perfil professional Ciberseguretat (ASIX)</p>
    <p><strong>Alumne:</strong> Alex Morcillo Quiñones</p>
    <p><strong>Data:</strong> Desembre 2026</p>
  </div>
</div>

<div style="page-break-after: always;"></div>

<!-- Index -->

<div class="index-personalitzat">

- [Objectius, Competències professionals, personals i socials i Requeriments](#objectius-competències-professionals-personals-i-socials-i-requeriments)
  - [**Objectius:**](#objectius)
  - [**Requeriments:**](#requeriments)
- [1a PART – Automatització en Windows (eines avançades)](#1a-part--automatització-en-windows-eines-avançades)
  - [Acció 1 — Configuració d’un esdeveniment d’alt ús de CPU](#acció-1--configuració-dun-esdeveniment-dalt-ús-de-cpu)
  - [Acció 2 — Creació d’una tasca basada en aquests esdeveniments](#acció-2--creació-duna-tasca-basada-en-aquests-esdeveniments)
  - [Acció 3 — Acció i comportament de la tasca](#acció-3--acció-i-comportament-de-la-tasca)
  - [Acció 4 — Validacions](#acció-4--validacions)
- [Reflexió Windows](#reflexió-windows)

</div>

<div style="page-break-after: always;"></div>

<!-- Aquí comença l'activitat -->

## Objectius, Competències professionals, personals i socials i Requeriments

### **Objectius:**
- Configurar automatitzacions avançades tant a Windows com a Linux.
- Investigar eines de sistema i comprendre com reaccionen a esdeveniments.
- Entendre les diferències entre Windows i Linux en mecanismes d’automatització.

### **Requeriments:**
- VirtualBox.
- 1 MV Ubuntu Desktop 18 o superior.
- 1 MV Windows 10 o superior.

![LAS 2 MV](assets/image.png)

---

## 1a PART – Automatització en Windows (eines avançades)

---

### Acció 1 — Configuració d’un esdeveniment d’alt ús de CPU

1. Obre el Visor d’esdeveniments.
2. Ves a:
   - *Microsoft → Windows → Diagnostics-Performance → Operational*
3. Investiga quins esdeveniments registren problemes de rendiment:
   - Arrencada lenta
   - Temps de resposta elevat
   - Problemes de disc o CPU
4. Identifica almenys dos ID d’esdeveniment relacionats amb el rendiment.
   - Anota’ls per usar-los a la tasca.

![vamos a la ruta esa](assets/image-1.png)
![advertencia arrancada lenta](assets/image-2.png)
![advertencia shutdown performance](assets/image-4.png)
![temps arrencada elevat critic](assets/image-3.png)

Boot performance ID: 101 i 100

---

### Acció 2 — Creació d’una tasca basada en aquests esdeveniments

Crea una tasca al Programador de Tasques amb:
1. **Activador (Trigger)**
   - Basada en **un dels esdeveniments** trobats.
   - Aplica un **filtratge XML manual** per assegurar que només es detecten esdeveniments específics.
     - *Obrir Filtre → XML → Editar → Habilitar consulta manual.*

![creamos tasca](assets/image-5.png)
![xml](assets/image-6.png)
![me habia equivocado usamos filtro](assets/image-7.png)
![no me habia equivocado, version escrita xml](assets/image-8.png)

---

### Acció 3 — Acció i comportament de la tasca
La tasca ha de:
1. Mostrar una notificació a l’usuari mitjançant una ordre com `msg * "Alerta: alta càrrega de CPU"`
2. Estar configurada perquè:
   - S’aturi si dura més d’**1 minut**
   - S’executi amb privilegis elevats
   - Només funcioni si l’ordinador està **connectat a la corrent**
   - NO s’executi si l’usuari està **inactiu més de 15 minuts**

![consulta correcta](assets/image-9.png)
![hay que escribir 1 minuto a mano](assets/image-10.png)
![Alerta](assets/image-11.png)
![hay que poner mensajito si no no detecta](assets/image-12.png)
Le he preguntado al profe, la ultima parte no se puede hacer(lo de los 15 mins)
![lo del minuto](assets/image-13.png)

![desactualizao lo de mensaje usamos comando](assets/image-14.png)
![la tenemos](assets/image-15.png)

### Acció 4 — Validacions
Realitza totes aquestes comprovacions:
- Provoca un escenari de càrrega alta (diverses aplicacions obertes).
- Confirma que l’esdeveniment apareix al Visor.
- Verifica que la tasca s’executa automàticament.
- Consulta l’historial de la tasca.
- Revisa les execucions fallides i explica el motiu d’una de les fallades trobades.

## Reflexió Windows
Explica per què rebre alertes automàtiques de rendiment pot evitar incidències greus en:
- Servidors
- Ordinadors corporatius
- Entorns educatius
- Ordinadors compartits

**Proporciona exemples reals.**

*Enunciat: Explica per què rebre alertes automàtiques de rendiment pot evitar incidències greus en servidors, ordinadors corporatius, entorns educatius i ordinadors compartits. Proporciona exemples reals.*

La configuració d'alertes automàtiques mitjançant el **Monitor de rendiment** (*PerfMon* / *Data Collector Sets*) permet passar d'un manteniment reactiu a un de **preventiu**, detectant colls d'ampolla abans que provoquin caigudes del servei o pèrdua de dades:

| Entorn | Per què evita incidències greus | Exemple real |
| :--- | :--- | :--- |
| **Servidors** |  |  |
| **Ordinadors corporatius** |  |  |
| **Entorns educatius** |  |  |
| **Ordinadors compartits** |  |  |

> [!TIP]
> A Windows, aquestes alertes es poden enllaçar directament amb el **Programador de tasques** perquè, en superar un llindar crític (per exemple, < 5 % d'espai lliure o > 95 % d'ús de RAM), s'executi automàticament una acció correctiva o s'enviï una notificació a l'administrador.
