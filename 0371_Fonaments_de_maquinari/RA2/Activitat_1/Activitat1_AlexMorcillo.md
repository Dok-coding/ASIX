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
  color: #965fd4 !important;
  background-color: #0f0f0f;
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
  border-left: 4px solid #965fd4;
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
  border-collapse: separate;
  border-spacing: 0;
  width: auto;
  max-width: 100%;
  margin: 14px 0;
  font-size: 10.5pt;
  border: 1px solid #d0d7de;
  border-radius: 6px;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.06);
  overflow: hidden;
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
  background-color: #f1f4f8;
}

th, td {
  padding: 6px 13px;
  border-right: 1px solid #d0d7de;
  border-bottom: 1px solid #d0d7de;
}

th {
  font-weight: bold;
  background-color: #ffffff;
}

th:last-child,
td:last-child {
  border-right: none;
}

tbody tr:last-child td {
  border-bottom: none;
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
  <h1>Activitat 2.1 - Clonació amb FOG</h1>
  <h3>Fonaments de maquinari(0371)</h3>

  <div class="dades">
    <p><strong>Cicle Formatiu:</strong> Administració de Sistemes Informàtics en Xarxa, perfil professional Ciberseguretat (ASIX)</p>
    <p><strong>Alumne:</strong> Alex Morcillo Quiñones</p>
    <p><strong>Data:</strong> Desembre 2026</p>
  </div>
</div>

<div style="page-break-after: always;"></div>

<!-- Index -->

<div class="index-personalitzat">

- [Introducció, Objectius i Infografia](#introducció-objectius-i-infografia)
  - [**Introducció:**](#introducció)
  - [**Objectius:**](#objectius)
  - [**Infografia**](#infografia)
- [**Preparació de l'entorn**](#preparació-de-lentorn)
  - [Preparació de les màquines virtuals:](#preparació-de-les-màquines-virtuals)
  - [Requisits de xarxa i personalització:](#requisits-de-xarxa-i-personalització)
  - [**Verificació de l'entorn base**](#verificació-de-lentorn-base)
- [**Instal·lació i configuració del servidor FOG**](#installació-i-configuració-del-servidor-fog)
  - [**Fonaments teòrics i arquitectura FOG**](#fonaments-teòrics-i-arquitectura-fog)
  - [**Desplegament del servidor FOG (AlmaLinux)**](#desplegament-del-servidor-fog-almalinux)
  - [**Configuració PXE i registre dels equips clients**](#configuració-pxe-i-registre-dels-equips-clients)
  - [**Captura d'imatges (Clients 1 i 2)**](#captura-dimatges-clients-1-i-2)
  - [**Desplegament i verificació (Clients 3 i 4)**](#desplegament-i-verificació-clients-3-i-4)
- [**Diagrama de l'arquitectura**](#diagrama-de-larquitectura)
- [**Solució de problemes (Troubleshooting)**](#solució-de-problemes-troubleshooting)
- [**Vídeo explicatiu, Conclusions i Webgrafia**](#vídeo-explicatiu-conclusions-i-webgrafia)
  - [**Conclusions finals**](#conclusions-finals)
  - [**Webgrafia**](#webgrafia)
- [**Annex: Configuració del túnel UDP**](#annex-configuració-del-túnel-udp)

</div>

<div style="page-break-after: always;"></div>

<!-- Aquí comença l'activitat -->

## Introducció, Objectius i Infografia

### **Introducció:**
En aquesta activitat es treballen els CA:

- 3.1: Identifica els suports de memòria auxiliar adequats per l’emmagatzematge i la restauració d’imatges de programari.
- 3.2: Reconeix la diferència entre una instal·lació estàndard i una preinstal·lació o imatge de programari.
- 3.3: Identifica i prova les diferents seqüències d’arrencada configurables en un equip.
- 3.4: Utilitza eines per la partició del disc.
- 3.5: Empra diferents utilitats i suports per realitzar imatges.
- 3.6: Restaura imatges des de diferents ubicacions.

### **Objectius:**

En aquesta activitat implementarem un sistema de clonació i desplegament d'imatges en xarxa mitjançant **FOG Project**, que permetrà capturar imatges de sistemes operatius Windows i GNU/Linux i desplegar-les en altres equips utilitzant l'arrencada per xarxa (PXE).

### **Infografia**
<img src="assets/image.png" width="720"/>

---

## **Preparació de l'entorn**

> [!WARNING]
> **Nomenclatura i identificador del grup:** Concatenem les dues primeres lletres del primer cognom de cada integrant (ex.: *Garcia i Perez* $\rightarrow$ `GAPE`). **Tots els noms dels equips (`hostname`), usuaris dels sistemes operatius i fitxers de la pràctica inclouen aquest identificador** (ex.: `FOG-GAPE-WIN`).  
> **El meu ID:** `MO`

### Preparació de les màquines virtuals:

Primer de tot preparem l'entorn base a VirtualBox creant tres màquines virtuals:

- **`Servidor FOG:`** AlmaLinux (última versió estable disponible)
  - Assignem prou espai de disc per poder emmagatzemar les imatges dels sistemes operatius de **`Client 1`** i **`Client 2`**.
  - Enllaços de descàrrega: [oficial](https://repo.almalinux.org/almalinux/10/isos/x86_64/AlmaLinux-10.3-x86_64-minimal.iso), [drive](https://drive.google.com/file/d/19IY0CNnWKpEc0j6nRo-dLaLpcPWZDz3R/view?usp=sharing).

- **`Client 1:`** Windows 11.
  - Utilitzem el particionador de l'instal·lador (o l'Administrador de discos de Windows) per crear una partició addicional **`D:`** destinada exclusivament a documents, definint-ne la mida segons el nostre criteri.
  - Enllaç de descàrrega: [oficial](https://www.microsoft.com/es-es/software-download/windows11)

- **`Client 2:`** Debian amb entorn gràfic (última versió estable disponible).
  - Utilitzem el particionador de l'instal·lador (o GParted) per crear una partició independent muntada a `/home`, definint-ne la mida segons el nostre criteri.
  - Enllaços de descàrrega: [oficial](https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-13.8.0-amd64-netinst.iso), [drive](https://drive.google.com/file/d/1zaIh9MUNy2JZdP9_ipT8b9CxbakX72jB/view?usp=sharing).

<div class="fila-sbs">
  <img src="assets/image-1.png"/>
  <img src="assets/image-3.png" width="265"/>
  <img src="assets/image-2.png" width="265"/>
  <img src="assets/image-4.png" width="265"/>
</div>


> [!TIP]
> **Ajustos recomanats de maquinari virtual a VirtualBox:**
> - **Requisits obligatoris de Windows 11:** A *Configuració → Sistema → Placa base*, activem **Habilitar EFI** i seleccionem **TPM 2.0** (marcant també **Secure Boot** si utilitzem la ISO oficial sense modificar) per evitar que l'instal·lador bloquegi el procés abans del particionat.
> - **Gestió de recursos simultanis:** Com que en tot moment només tindrem encesos alhora el `Servidor FOG` i un o dos clients, el consum real no supera els `6–8 GB` de RAM ni les `4 vCPUs` simultànies.
> - **Interfície de paravirtualització:** A *Sistema → Aceleració*, deixem la paravirtualització en `Predeterminado` (o bé `KVM` per a AlmaLinux/Debian i `Hyper-V` per a Windows 11) per minimitzar la latència d'E/S durant les transferències `NFS` de `Partclone`.

### Requisits de xarxa i personalització:

Totes les màquines han de complir els requisits següents:

- **Xarxa interna de VirtualBox:** `xarxa_FOG` (intercomunicades mitjançant un **túnel UDP**).
- **Rang IP:** `192.168.21.0/24`, amb una IP estàtica diferent per a cada equip.

> [!NOTE]
> Podem afegir un segon adaptador en mode **NAT** quan necessitem accés a Internet per actualitzar paquets o descarregar l'instal·lador de FOG.

> [!IMPORTANT]
> Personalitzem les instal·lacions dels dos clients canviant el fons d'escriptori i creant un fitxer `identificador_grup.txt` amb els noms dels integrants i la data (on `identificador_grup` és el nostre identificador de grup).

### **Verificació de l'entorn base**

- **Configuració de xarxa i estructura de particions dels dos clients:**

Comprovem la configuració de l'adaptador de xarxa a VirtualBox (`xarxa_FOG` amb túnel UDP) i verifiquem tant el direccionament IP (`192.168.21.0/24`) com l'esquema de particions a tots dos clients (`D:` a Windows 11 i `/home` muntat a part a Debian).

<img src="assets/captura0_xarxa_vbox.png" width="580"/>

<div class="fila-sbs">
  <img src="assets/captura0_win_particions_ip.png" width="340"/>
  <img src="assets/captura0_deb_particions_ip.png" width="340"/>
</div>

- **Personalitzacions dels equips clients:**

Verifiquem que tant `Client 1` (Windows 11) com `Client 2` (Debian) tenen el fons d'escriptori personalitzat, el `hostname` amb el nostre identificador i el fitxer `identificador_grup.txt` creat amb les dades del grup.

<div class="fila-sbs">
  <img src="assets/captura1_win_personalitzacio.png" width="340"/>
  <img src="assets/captura1_deb_personalitzacio.png" width="340"/>
</div>

## **Instal·lació i configuració del servidor FOG**

En aquesta fase despleguem **FOG Project** sobre el servidor AlmaLinux amb l'objectiu de:

1. **Registrar** els equips `Client 1` (Windows 11) i `Client 2` (Debian).
2. **Capturar i emmagatzemar** una imatge personalitzada dels sistemes operatius dels clients 1 i 2.
3. **Desplegar** les imatges en dues màquines virtuals noves (`Client 3` i `Client 4`), amb discos virtuals buits i capacitat suficient per restaurar les imatges dels clients 1 i 2, respectivament.
4. **Verificar** que els equips clonats funcionen correctament i conserven tant les personalitzacions com l'estructura de particions.

### **Fonaments teòrics i arquitectura FOG**

*Enunciat: Consulteu la documentació oficial de FOG Project i responeu les qüestions següents:*

1. **Com funciona FOG?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

2. **Com s'instal·la i es configura FOG?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

3. **Quina funció té el protocol TFTP?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

4. **Què és PXE i quina funció té?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

5. **Com es capturen i despleguen les imatges amb FOG?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

6. **Quines diferències hi ha entre una instal·lació convencional d'un sistema operatiu i el desplegament d'una imatge amb FOG? Indiqueu-ne els avantatges i inconvenients.**
   - <span class="resposta">[Escriu aquí la resposta]</span>

7. **Quins suports de memòria auxiliar són adequats per emmagatzemar i restaurar imatges de sistemes operatius? Quin utilitzaríeu per al servidor FOG i per què?**
   - <span class="resposta">[Escriu aquí la resposta]</span>

### **Desplegament del servidor FOG (AlmaLinux)**

>[!TIP]
>Abans d'executar l'instal·lador de FOG (`./installfog.sh`), configurem una **IP estàtica** a la interfície de xarxa interna (`192.168.21.0/24`), ajustem el tallafocs (`firewalld`) i posem SELinux en mode `permissive` (o amb les regles corresponents) per evitar bloquejos amb els serveis TFTP, NFS i HTTP.

```bash
# Comandes utilitzades per preparar el sistema i instal·lar FOG
```

Mostrem l'execució de l'assistent d'instal·lació de FOG al terminal d'AlmaLinux (selecció de distribució, interfície de xarxa interna, DHCP integrat i actualització de l'esquema de base de dades).

<img src="assets/fog_install_cli.png" width="620"/>

Un cop finalitzada la instal·lació, accedim a la consola web de gestió (`http://192.168.21.X/fog/management`) per inicialitzar la base de dades i verificar que el servei està operatiu.

- **Captura 2 — Interfície web de FOG funcionant:**

<img src="assets/captura2.png" width="720"/>

### **Configuració PXE i registre dels equips clients**

Configurem la seqüència d'arrencada a VirtualBox perquè els equips clients arrenquin en primer lloc per xarxa (`PXE Boot`), carreguin el menú d'arrencada de FOG i puguem fer el registre (*Full Host Registration and Inventory*) tant del `Client 1` com del `Client 2`, associant a cadascun la seva definició d'imatge.

- **Captura 3 — Configuració de l'arrencada i menú PXE:**

<div class="fila-sbs">
  <img src="assets/captura3_vbox_boot.png" width="330"/>
  <img src="assets/captura3_pxe_menu.png" width="350"/>
</div>

- **Captura 4 — Equips registrats i imatges creades a FOG:**

<div class="fila-sbs">
  <img src="assets/captura4_hosts.png" width="340"/>
  <img src="assets/captura4_images.png" width="340"/>
</div>

### **Captura d'imatges (Clients 1 i 2)**

Des de la interfície web de FOG, creem les tasques de captura (*Capture*) per a `Client 1` i `Client 2`, reiniciem els dos equips perquè arrenquin per PXE i executem el bolcat complet de les seves particions cap al repositori `/images` del servidor.

- **Captura 5 — Procés de captura de les imatges a clients 1 i 2:**

<img src="assets/captura5_tasques_capture.png" width="640"/>

<div class="fila-sbs">
  <img src="assets/captura5_partclone_win.png" width="340"/>
  <img src="assets/captura5_partclone_deb.png" width="340"/>
</div>

Comprovem també des de la web de FOG (o al directori `/images` del servidor) que les imatges s'han emmagatzemat correctament i ocupen l'espai esperat.

<img src="assets/captura5_imatges_desades.png" width="640"/>

### **Desplegament i verificació (Clients 3 i 4)**

Creem dues màquines virtuals noves (`Client 3` i `Client 4`) amb discos virtuals buits de capacitat igual o superior als originals. Les registrem a FOG, llancem les tasques de desplegament (*Deploy*) de les imatges de Windows 11 i Debian respectivament, i comprovem que arrenquen sense errors conservant tant les personalitzacions (fons de pantalla i fitxer `identificador_grup.txt`) com l'estructura de particions (`D:` a Windows i `/home` a Debian).

- **Captura 6 — Procés de desplegament de les imatges a clients 3 i 4:**

<div class="fila-sbs">
  <img src="assets/captura6_deploy_win.png" width="340"/>
  <img src="assets/captura6_deploy_deb.png" width="340"/>
</div>

- **Captura 7 — Equips clonats (clients 3 i 4) funcionant amb les personalitzacions originals i l'estructura de particions conservada:**

<div class="fila-sbs">
  <img src="assets/captura7_client3_win_ok.png" width="340"/>
  <img src="assets/captura7_client4_deb_ok.png" width="340"/>
</div>

<div class="fila-sbs">
  <img src="assets/captura7_client3_particions.png" width="340"/>
  <img src="assets/captura7_client4_particions.png" width="340"/>
</div>

## **Diagrama de l'arquitectura**

*Enunciat: Dissenyeu un diagrama amb Lucidchart o draw.io que representi l'arquitectura completa desplegada (equips, serveis, protocols, funcions i connexions).*

Hem elaborat el diagrama d'arquitectura detallant:
- **Equips i serveis desplegats:** Servidor FOG (AlmaLinux), Clients d'origen (`Client 1` i `Client 2`), Clients clonats (`Client 3` i `Client 4`), i els serveis interns de FOG (`DHCP`, `TFTP`, `NFS`, `HTTP/Web UI` i base de dades `MariaDB`).
- **Protocols utilitzats:** `PXE`, `DHCP`, `TFTP`, `HTTP/HTTPS`, `NFS` i `UDP Tunnel`.
- **Funció de cada element i connexions** dins la xarxa `192.168.21.0/24`.

<img src="assets/diagrama_arquitectura.png" width="720"/>

- [**Enllaç al diagrama**](URL_DEL_DIAGRAMA)

## **Solució de problemes (Troubleshooting)**

Durant la preparació de l'entorn, la instal·lació de FOG i les proves de clonació per xarxa ens hem trobat amb les incidències següents i les hem resolt d'aquesta manera:

| Incidència / Error | Causa detectada | Solució aplicada |
| :--- | :--- | :--- |
| *Ex.: Error d'arrencada PXE / Timeout TFTP* | *Ex.: Bloqueig de `firewalld` o paràmetres DHCP incorrectes* | *Ex.: Obertura de ports UDP/TCP necessaris i verificació de `next-server`* |
| | | |
| | | |

## **Vídeo explicatiu, Conclusions i Webgrafia**

>[!NOTE]
>**Contingut del vídeo (màx. 5:00 minuts):**
>1. Arquitectura desplegada recolzant-nos en el diagrama.
>2. Funcionament de FOG i procés complet de captura i desplegament d'imatges.
>3. Problemes trobats durant la pràctica i com els hem resolt.
>4. Valoració final i conclusions sobre l'eina i la pràctica.

- [**Enllaç al vídeo explicatiu**](URL_DEL_VIDEO)

### **Conclusions finals**

<span class="resposta">[Escriu aquí la valoració final i conclusions tècniques de la pràctica]</span>

### **Webgrafia**
- [Documentació oficial de FOG Project](https://docs.fogproject.org/)
- [AlmaLinux OS – Descàrregues i documentació](https://almalinux.org/)
- [Debian – Guia d'instal·lació i documentació](https://www.debian.org/doc/)

## **Annex: Configuració del túnel UDP**

Per intercomunicar les màquines virtuals a VirtualBox mitjançant un **túnel UDP**, hem aplicat la configuració següent:


<div class="nota">

*Ús de la IA (Gemini): En aquesta activitat s'ha utilitzat la IA per corregir errors ortogràfics i estructurar el document Markdown, juntament amb el corrector de [Softcatalà](https://www.softcatala.org/corrector/).*

</div>