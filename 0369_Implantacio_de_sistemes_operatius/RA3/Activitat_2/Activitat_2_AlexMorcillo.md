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
  <h1>RA3: Activitat 2 – Automatització</h1>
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

- [Objectius, Competències i Requeriments](#objectius-competències-i-requeriments)
  - [**Objectius**](#objectius)
  - [**Competències professionals, personals i socials**](#competències-professionals-personals-i-socials)
  - [**Requeriments**](#requeriments)
- [1a part: Automatització en Windows](#1a-part-automatització-en-windows)
  - [**Enunciat i requisits de la tasca**](#enunciat-i-requisits-de-la-tasca)
  - [**Configuració al Programador de tasques**](#configuració-al-programador-de-tasques)
  - [**Execució manual, cancel·lació i consulta de l'historial**](#execució-manual-cancellació-i-consulta-de-lhistorial)
  - [**Reflexió: Altres tasques útils i alertes de rendiment**](#reflexió-altres-tasques-útils-i-alertes-de-rendiment)
- [2a part: Automatització en Linux](#2a-part-automatització-en-linux)
  - [**1. Comprovació de l'estat del dimoni `cron`**](#1-comprovació-de-lestat-del-dimoni-cron)
  - [**2. Anàlisi del fitxer `/etc/crontab`**](#2-anàlisi-del-fitxer-etccrontab)
  - [**3. Automatització periòdica mitjançant `crontab`**](#3-automatització-periòdica-mitjançant-crontab)
  - [**4. Execució diferida mitjançant `at`**](#4-execució-diferida-mitjançant-at)
  - [**5. Paràmetres de `/etc/init.d/cron` i reinici del servei**](#5-paràmetres-de-etcinitdcron-i-reinici-del-servei)
  - [**6. Arrencada automàtica de `cron` a l'inici del sistema**](#6-arrencada-automàtica-de-cron-a-linici-del-sistema)

</div>

<div style="page-break-after: always;"></div>

<!-- Aquí comença l'activitat -->

## Objectius, Competències i Requeriments

### **Objectius**
L’objectiu principal d’aquesta pràctica és conèixer i aplicar els diferents mètodes d’automatització de tasques que ens ofereixen els sistemes operatius Windows i GNU/Linux.

### **Competències professionals, personals i socials**
Assegurar el sistema i les dades segons les necessitats d’ús i les condicions de seguretat establertes per prevenir errors i atacs externs.

### **Requeriments**

<div style="display: flex; align-items: center; justify-content: space-between; gap: 20px;">
  <ul>
    <li>VirtualBox.</li>
    <li>1 MV Ubuntu Desktop 18 o superior.</li>
    <li>1 MV Windows 10 o superior.</li>
  </ul>
  <img src="assets/image-18.png" width="220" />
</div>

---

## 1a part: Automatització en Windows

### **Enunciat i requisits de la tasca**

En aquesta primera part configurem una tasca al **Programador de tasques** de Windows que compleixi els requisits següents:

1. Alliberar espai del disc una vegada per setmana a les **23:00 h** de cada **diumenge** utilitzant l'eina *Liberador de espacio en disco* (`cleanmgr.exe`), i cada **dia 20** dels **mesos imparells** a les **6:00 h** del matí.
2. Configurar la compatibilitat de la tasca exclusivament per a **Windows 10 o superior**.
3. Executar la tasca amb els **privilegis més alts** per poder accedir a qualsevol ubicació del disc.
4. Eliminar automàticament la tasca passats **6 mesos** des de la seva programació.
5. Restringir l'alliberament d'espai exclusivament a la unitat principal **`C:`** mitjançant els arguments corresponents de `cleanmgr.exe`.
6. Executar manualment la tasca i cancel·lar l'operació abans de confirmar-la.
7. Habilitar i consultar l'**Historial** de la tasca per verificar els esdeveniments registrats.

### **Configuració al Programador de tasques**

Obrim el **Programador de tasques** (*Task Scheduler*) des del menú d'inici de Windows. Inicialment provem l'assistent de *Crear tarea básica*, però com que necessitem definir múltiples desencadenadors, expiració i opcions avançades de seguretat, optem directament per l'opció **Crear tarea...** del panell d'accions.

<div class="fila-sbs">
  <img src="assets/image.png" width="265"/>
  <img src="assets/image-1.png" width="265"/>
</div>

<div class="fila-sbs">
  <img src="assets/image-3.png" width="265"/>
  <img src="assets/image-4.png" width="265"/>
</div>

> [!NOTE]
> L'assistent de *Tasca bàsica* limita la configuració a un únic desencadenador sense opcions d'expiració directe; per aquest motiu fem servir **Crear tarea...** per tenir accés complet a totes les pestanyes de configuració.

A la pestanya **General** assignem un nom descriptiu a la tasca (`NetejarDisc`), marquem la casella **Ejecutar con los privilegios más altos** i seleccionem **Windows 10** al desplegable *Configurar para*.

<img src="assets/image-5.png" width="700"/>
<img src="assets/image-13.png" width="700"/>

Tot seguit, a la pestanya **Desencadenadores**, creem dues programacions independents i activem l'opció **Expiración** a totes dues perquè la tasca s'elimini automàticament al cap de **6 mesos**:
- **Desencadenador setmanal:** Cada **diumenge** a les **23:00:00** amb sincronització de zones horàries.
- **Desencadenador mensual:** El **dia 20** dels mesos imparells (**gener, març, maig, juliol, setembre i novembre**) a les **06:00:00**.

<img src="assets/image-6.png" width="700"/>

<img src="assets/image-7.png" width="700"/>

<img src="assets/image-8.png" width="700"/>

A la pestanya **Acciones**, seleccionem *Iniciar un programa* i indiquem la ruta de l'executable del *Liberador de espacio en disco* (`C:\Windows\System32\cleanmgr.exe`).  
Al camp **Agregar argumentos (opcional)** afegim el paràmetre **`/d C:`** per limitar l'anàlisi i la neteja exclusivament a la unitat `C:`.

<img src="assets/image-9.png" width="700"/>
<img src="assets/image-10.png" width="700"/>

<img src="assets/image-11.png" width="700"/>

Finalment, a la pestanya **Condiciones**, marquem **Activar el equipo para ejecutar esta tarea** per assegurar-nos que l'equip surti de l'estat de suspensió si arriba l'hora programada (i deixem desmarcada la condició d'inactivitat perquè s'executi puntualment).

<img src="assets/image-12.png" width="700"/>

### **Execució manual, cancel·lació i consulta de l'historial**

Localitzem la tasca `NetejarDisc` dins de la *Biblioteca del Programador de tareas*, fem clic dret sobre ella i premem **Ejecutar**. Quan s'obre la finestra del *Liberador de espacio en disco* analitzant la unitat `C:`, premem **Cancelar** abans de confirmar l'esborrat.

<div class="fila-sbs">
  <img src="assets/image-14.png" width="700"/>
  <img src="assets/image-15.png" width="700"/>
</div>

Per comprovar el registre d'activitat, activem l'opció **Habilitar el historial de todas las tareas** al panell dret d'accions i obrim la pestanya **Historial** de la nostra tasca, on queden reflectits tots els esdeveniments (`100 Task Started`, `200 Action started`, `102 Task completed` i `111 Task terminated`).

<div class="fila-sbs">
  <img src="assets/image-16.png" width="700"/>
  <img src="assets/image-17.png" width="700"/>
</div>

### **Reflexió: Altres tasques útils i alertes de rendiment**

*Enunciat: Quines altres tasques creus que serien útils fer a un sistema Windows amb el programador de tasques que acabes de provar?*

A banda del manteniment de disc, el Programador de tasques permet automatitzar **còpies de seguretat periòdiques** de carpetes crítiques sense dependre de la memòria de l'usuari, o bé vincular tasques a **esdeveniments específics**: per exemple, llançar un *script* de còpia de seguretat en tancar editors de treball (*com VS Code*), o crear perfils d'ús que obrin automàticament aplicacions auxiliars (*Discord, Spotify*) i tanquin processos pesats de feina en detectar l'execució d'un executable concret.

---

## 2a part: Automatització en Linux

> [!IMPORTANT]
> Totes les comprovacions i configuracions d'aquest apartat s'han de realitzar des del terminal d'Ubuntu.

### **1. Comprovació de l'estat del dimoni `cron`**

*Enunciat: Comprova si el daemon de cron està en marxa. Quina comanda has fet servir?*

Utilitzem la comanda `systemctl status cron` per verificar que el servei està actiu (`active (running)`) i habilitat:

```bash
systemctl status cron
```

<div class="fila-sbs">
  <img src="assets/image-19.png" width="700"/>
</div>

> [!TIP]
> **Comandes bàsiques de gestió de `crontab` per usuari:**
> - `crontab -l` — Mostra les tasques programades de l'usuari actual.
> - `crontab -e` — Edita la taula de tasques programades de l'usuari.
> - `crontab -r` — Elimina la taula de tasques de l'usuari.

### **2. Anàlisi del fitxer `/etc/crontab`**

*Enunciat: Obre el fitxer `/etc/crontab` i explica les programacions que hi ha al sistema. Amb quina comanda es mostra aquesta informació pel terminal? Què surt actualment pel terminal? Per què?*

Mostrem el contingut del fitxer de configuració global amb `cat /etc/crontab`:

```bash
alex@ubuntu26:~$ cat /etc/crontab
# /etc/crontab: system-wide crontab
# Unlike any other crontab you don't have to run the `crontab'
# command to install the new version when you edit this file
# and files in /etc/cron.d. These files also have username fields,
# that none of the other crontabs do.

SHELL=/bin/sh
# You can also override PATH, but by default, newer versions inherit it from the environment
#PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# Example of job definition:
# .---------------- minute (0 - 59)
# |  .------------- hour (0 - 23)
# |  |  .---------- day of month (1 - 31)
# |  |  |  .------- month (1 - 12) OR jan,feb,mar,apr ...
# |  |  |  |  .---- day of week (0 - 6) (Sunday=0 or 7) OR sun,mon,tue,wed,thu,fri,sat
# |  |  |  |  |
# *  *  *  *  * user-name command to be executed
17 *	* * *	root	cd / && run-parts --report /etc/cron.hourly
25 6	* * *	root	test -x /usr/sbin/anacron || { cd / && run-parts --report /etc/cron.daily; }
47 6	* * 7	root	test -x /usr/sbin/anacron || { cd / && run-parts --report /etc/cron.weekly; }
52 6	1 * *	root	test -x /usr/sbin/anacron || { cd / && run-parts --report /etc/cron.monthly; }
```
  <img src="assets/image-20.png" width="700"/>

**Explicació de les entrades del sistema:**
- Actualment defineix quatre tasques de manteniment periòdic del sistema gestionades mitjançant `run-parts`:
  1. **Cada hora (minut 17):** Executa els *scripts* ubicats a `/etc/cron.hourly`.
  2. **Cada dia a les 06:25:** Executa `/etc/cron.daily` (si no està gestionat per `anacron`).
  3. **Cada diumenge (`7`) a les 06:47:** Executa `/etc/cron.weekly`.
  4. **El dia 1 de cada mes a les 06:52:** Executa `/etc/cron.monthly`.

### **3. Automatització periòdica mitjançant `crontab`**

1. **Creació i permisos de l'script `tasca.sh`:**
   Creem el fitxer `~/tasca.sh` al directori personal amb l'ordre `ls -l > /home/alex/sortida.txt` i li assignem permisos d'execució amb `chmod +x ~/tasca.sh`.

   <div class="fila-sbs">
     <img src="assets/image-22.png"/>
     <img src="assets/image-24.png"/>
   </div>

   <img src="assets/image-25.png" width="700"/>

2. **Programació de la tasca cada minut:**
   Executem `crontab -e`, seleccionem `nano` com a editor i afegim la línia `* * * * * /home/alex/tasca.sh` perquè s'executi cada minut amb el nostre usuari.
<img src="assets/image-27.png"/>



<img src="assets/image-26.png"/>

<img src="assets/image-28.png"/>

1. **Visualització de la taula `crontab` de l'usuari:**
   Mostrem la programació activa de l'usuari amb `crontab -l`.

   <img src="assets/image-29.png" width="620"/>

2. **Comprovació del funcionament:**
   Verifiquem amb `ls -l` que el fitxer `sortida.txt` es genera i s'actualitza automàticament cada minut (16:49, 16:50, 16:51).

   <img src="assets/image-30.png" width="620"/>

3. **Eliminació de l'script al finalitzar:**
   Un cop verificada l'execució periòdica, eliminem `tasca.sh` amb `rm tasca.sh` (i netegem el `crontab` de l'usuari).

   <img src="assets/image-31.png" width="600"/>

### **4. Execució diferida mitjançant `at`**

1. **Programació a 3 minuts vista:**
   *Enunciat: Esborra l’arxiu `sortida.txt` (si s’ha creat). Fent servir la comanda `at`, executa l’arxiu `tasca.sh` d’aquí a 3 minuts. Quina comanda has fet servir? Quin resultat dóna? Per què?*

   Com que el paquet `at` no ve instal·lat per defecte a Ubuntu, l'instal·lem prèviament amb `sudo apt install at`. Després de tornar a crear `tasca.sh` i esborrar `sortida.txt`, programem l'execució diferida amb:

   ```bash
   echo "./tasca.sh" | at now + 3 minutes
   ```

   **Resultat i explicació:** El sistema retorna `warning: commands will be executed using /bin/sh` seguit de `job 1 at Wed Dec 2 17:37:00 2026`. Això indica que el dimoni `atd` ha encuat correctament el treball amb identificador `1` per executar-lo una sola vegada 3 minuts després de l'hora actual utilitzant l'intèrpret estàndard `/bin/sh`.

     <img src="assets/image-32.png"/>

     <img src="assets/image-33.png"/>

2. **Consulta de tasques pendents i verificació:**
   *Enunciat: Mentre esperes que la comanda anterior s’executi, mostra la llista de tasques pendents de realitzar i comprova que està la que has programat a l’apartat anterior.*

   Executem **`atq`** (*at queue*) per llistar els treballs pendents i comprovem que apareix el `job 1` programat per a les `17:37:00`. Un cop arribada l'hora, verifiquem amb `ls -l` que s'ha tornat a crear `sortida.txt` a les `17:37`.

<div class="fila-sbs">
  <img src="assets/image-34.png" width="270"/>
  <img src="assets/image-35.png" width="270"/>
</div>

### **5. Paràmetres de `/etc/init.d/cron` i reinici del servei**

*Enunciat: Quins arguments (paràmetres) accepta el script `cron` situat a `/etc/init.d`? Reinicia aquesta comanda fent servir la comanda `service`.*

Consultem l'ajuda de l'script d'inicialització amb `/etc/init.d/cron --help`, que ens mostra els arguments disponibles: `start`, `stop`, `status`, `restart`, `reload` i `force-reload`. Tot seguit reiniciem el servei mitjançant `sudo service cron restart`.

```bash
alex@ubuntu26:~$ /etc/init.d/cron --help
 * Usage: /etc/init.d/cron {start|stop|status|restart|reload|force-reload}
```

<img src="assets/image-36.png"/>

### **6. Arrencada automàtica de `cron` a l'inici del sistema**

*Enunciat: Està configurat `cron` per a què s’arrenqui automàticament en iniciar el sistema? Quina comanda has fet servir per comprovar-ho?*

Sí, el servei està configurat per arrencar automàticament a l'inici del sistema. Ho comprovem amb la comanda **`systemctl is-enabled cron`**, que ens retorna **`enabled`**.

<img src="assets/image-37.png"/>

---

<div class="nota">

*Ús de la IA (Gemini): En aquesta activitat s'ha utilitzat la IA per corregir errors ortogràfics i estructurar el document Markdown, juntament amb el corrector de [Softcatalà](https://www.softcatala.org/corrector/).*

</div>