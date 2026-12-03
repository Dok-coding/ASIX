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
  color: #ea8000 !important;
  background-color: rgb(61, 58, 58);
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
  border-collapse: separate;
  border-spacing: 0;
  width: auto;
  max-width: 100%;
  margin: 14px 0;
  font-size: 10.5pt;
  border: 1px solid #000000 !important;
  border-radius: 6px;
  overflow: hidden;
}

thead {
  display: table-header-group;
}

thead, tbody, tr {
  border: none !important;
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
  border-top: none !important;
  border-left: none !important;
  border-right: 1px solid #000000 !important;
  border-bottom: 1px solid #000000 !important;
}

th {
  font-weight: bold;
  background-color: #ffffff;
}

th:last-child,
td:last-child {
  border-right: none !important;
}

tbody tr:last-child td {
  border-bottom: none !important;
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
  <h1>RA3: Activitat 1:  Sistema de fitxers</h1>
  <h3>Implantació de Sistemes Operatius (0369)</h3>

  <div class="dades">
    <p><strong>Cicle Formatiu:</strong> Administració de Sistemes Informàtics en Xarxa, perfil professional Ciberseguretat (ASIX)</p>
    <p><strong>Alumne:</strong> Alex Morcillo Quiñones</p>
    <p><strong>Data:</strong> Novembre 2026</p>
  </div>
</div>

<div style="page-break-after: always;"></div>

<!-- Index -->

<div class="index-personalitzat">

- [Objectius i Requeriments](#objectius-i-requeriments)
  - [**Objectius:**](#objectius)
  - [**Requeriments:**](#requeriments)
- [Estructura de directoris](#estructura-de-directoris)
  - [1. Relacioneu cadascun dels directoris de l’FHS amb la seva utilitat:](#1-relacioneu-cadascun-dels-directoris-de-lfhs-amb-la-seva-utilitat)
  - [2. Quin directori de l’FHS conté informació útil sobre l’estat del sistema? Quant d’espai ocupa? Com està organitzat internament?](#2-quin-directori-de-lfhs-conté-informació-útil-sobre-lestat-del-sistema-quant-despai-ocupa-com-està-organitzat-internament)
  - [3. Raona quin seria el lloc més adequat per guardar una base de dades en una màquina Linux. Per què?](#3-raona-quin-seria-el-lloc-més-adequat-per-guardar-una-base-de-dades-en-una-màquina-linux-per-què)
- [Camins absoluts i relatius](#camins-absoluts-i-relatius)
  - [4. Donats els camins d’origen següents, de Windows i de Linux, escriviu l’ordre necessària per arribar als directoris destí indicats. Feu el canvi de directori mitjançant rutes relatives.](#4-donats-els-camins-dorigen-següents-de-windows-i-de-linux-escriviu-lordre-necessària-per-arribar-als-directoris-destí-indicats-feu-el-canvi-de-directori-mitjançant-rutes-relatives)
  - [5. Indiqueu si els camins següents són absoluts o relatius.](#5-indiqueu-si-els-camins-següents-són-absoluts-o-relatius)
  - [6. Marqueu si són vertaderes (V) o falses (F) les opcions següents:](#6-marqueu-si-són-vertaderes-v-o-falses-f-les-opcions-següents)
  - [7. Marqueu si són vertaderes (V) o falses (F) les opcions següents:](#7-marqueu-si-són-vertaderes-v-o-falses-f-les-opcions-següents)
- [Operacions bàsiques a Linux](#operacions-bàsiques-a-linux)

</div>

<div style="page-break-after: always;"></div>

<!-- Aquí comença l'activitat -->

## Objectius i Requeriments

### **Objectius:**
L’objectiu principal d’aquesta pràctica és fer un repàs de comandes dels diferents sistemes de fitxers conèixer més a fons l’estàndard d’estructura de directoris que utilitza el sistema operatiu Linux, el FHS i el sistema Windows.

### **Requeriments:**
- VirtualBox
- Màquina virtual Ubuntu

---

## Estructura de directoris

### 1. Relacioneu cadascun dels directoris de l’FHS amb la seva utilitat:

|Núm|Pregunta|Resposta|
|:---:|:---|:---|
|1|`bin`|Executables bàsics pel funcionament del sistema.|
|2|`boot`|Nucli de linux i altres arxius d'arrencada|
|3|`dev`|Conté els descriptors dels dispositius utilitzats al sistema.|
|4|`etc`|Conté els fitxers de configuració del sistema.|
|5|`lost+found`|Conté els fitxers recuperats després d'una fallada del sistema.|
|6|`media`|Punts de muntatge per a dispositius.|
|7|`var`|Emmagatzema típicament dades amb canvis constants.|
|8|`root`|Home del superusuari.|

### 2. Quin directori de l’FHS conté informació útil sobre l’estat del sistema? Quant d’espai ocupa? Com està organitzat internament?

Considero que es el directori `/proc`, ja que econté informació en temps real sobre l'estat del sistema (processos, memòria, CPU i nucli).

A Linux, correspon a un muntatge **procfs**, per tant ocupa 0 bytes al disc dur, ja que es un sistema de fitxers virtual que es genera dinàmicament a la memòria RAM pel kernel de Linux mentre el sistema està encès.

<img src="assets/image.png" width="720"/>

S'organitza amb directoris individuals per cada procés, amb la seguent estructura: `/proc/PID` sent PID el número de procés. 

<img src="assets/image-1.png" width="720"/>

Cada directori te informació sobre un procés individual per exemple al directorio de firefox *(que en el meu cas te PID 6158)*veiem:

`/proc/6158/cwd`, un enllaç simbòlic al directori de treball actual *(current working directory)* del procés.
`/proc/6158/fd`, un directori que conté un enllaç simbòlic per a cada descriptor de fitxer obert.
`/proc/6158/fdinfo`, un directori que conté entrades que descriuen la posició i els indicadors de cada descriptor de fitxer obert.
`/proc/6158/maps`, un fitxer de text que conté informació sobre els fitxers i blocs mapejats *(com ara muntura i pila)*.
`/proc/6158/net`, un directori que conté informació útil sobre la pila de xarxa, en particular `/proc/net/nf_conntrack`, que llista les connexions de xarxa existents.
`/proc/6158/root`, un enllaç simbòlic al camí arrel vist pel procés. Per a la majoria dels processos això serà un enllaç a / llevat que el procés s'executi en una presó chroot.
`/proc/6158/task`, un directori que conté enllaços durs a qualsevol tasca iniciada per aquest procés *(és a dir: el pare)*.
`/proc/6158/exe`, un enllaç simbòlic al fitxer executable original, si encara existeix (un procés pot continuar executant-se després que s'hagi suprimit o reemplaçat el seu executable original).
Entre altres

<img src="assets/image-2.png" width="720"/>


### 3. Raona quin seria el lloc més adequat per guardar una base de dades en una màquina Linux. Per què?

El lloc més adequat per guardar una base de dades en un sistema Linux, seguint l'estàndard FHS, seria a un subdirectori específic dins de `/var/lib/` *(per exemple, /var/lib/mysql o /var/lib/mariadb)*.

Per què és l'opció més adequada?

- **Naturalesa de les dades (`/var`):** El directori `/var` *(variable)* està dissenyat per emmagatzemar fitxers que canvien de mida i contingut constantment mentre el sistema està en funcionament, com ara registres, cues i bases de dades.
- **Persistència d'estat (`/var/lib`):** Dins de `/var`, la carpeta `lib` guarda informació d'estat persistent que els programes modifiquen durant la seva execució i que s'ha de conservar encara que es reiniciï la màquina.
- **Aïllament i seguretat:** Guardar la base de dades en una partició separada muntada a `/var` o `/var/lib` evita que, si la base de dades creix molt de cop i omple el disc, bloquegi la partició arrel *(`/`)* i deixi inoperatiu tot el sistema operatiu.
- **Estandardització:** És la ruta per defecte que fan servir la majoria de gestors de bases de dades *(MySQL, MariaDB, PostgreSQL, MongoDB)* i eines de còpies de seguretat en distribucions Linux, cosa que facilita el manteniment i la gestió de permisos.

## Camins absoluts i relatius

### 4. Donats els camins d’origen següents, de Windows i de Linux, escriviu l’ordre necessària per arribar als directoris destí indicats. Feu el canvi de directori mitjançant rutes relatives.

|Orígen|Destí|Ordre|Imatge|
|:---|:---|:---|:---:|
|`/`|`/home/estudiant`|`cd ./home/alex` o `cd`|1|
|`/home/estudiant`|`/`|`cd ../..`|2|
|`/etc`|`/home/estudiant`|`cd ../home/alex`|3|
|`/home/estudiant`|`/boot/grub`|`cd ../../boot/grub2`*(per poder accedir necessitem estar primer a una terminal de root)*|4|
|`C:\Windows`|`C:\Users\Estudiant`|`cd ..\Users\alex`|5|

<div class="fila-sbs">
    <img src="assets/image-3.png"/>
    <img src="assets/image-7.png"/>
    <img src="assets/image-4.png"/>
    <img src="assets/image-5.png"/>
    <img src="assets/image-6.png"/>
</div>

>[!TIP]
>Per norma general `/` es directori de Linux i `\` es Windows, Windows també utilitza una lletra com a arrel *(`C:\`)* en quest cas.

### 5. Indiqueu si els camins següents són absoluts o relatius.

|Camí|Absolut|Relatiu|
|:-|:-:|:-:|
|`home/estudiant`||[x]|
|`C:\Windows\System32`|[x]||
|`/etc/passwd`|[x]||
|`C:\Program files\Microsoft`|[x]||

### 6. Marqueu si són vertaderes (V) o falses (F) les opcions següents:

|Núm|Pregunta|V|F|
|:-:|:-|:-:|:-:|
|1|**`/var/log/messages`** és un camí absolut.|[x]||
|2|**`/etc/passwd`** és un camí absolut|[x]||
|3|**`fitxer.pdf`** és un camí relatiu|[x]||
|4|**`C:\Windows\System32`** és un camí relatiu||[x]|

### 7. Marqueu si són vertaderes (V) o falses (F) les opcions següents:

|Núm|Pregunta|V|F|
|:-:|:-|:-:|:-:|
|1|A Windows es pot fer servir la contrabarra `\` per als noms dels fitxers.||[x]|
|2|A Linux es pot fer servir la contrabarra `\` per als noms dels fitxers|[x]||
|3|Windows utilitza l’extensió per conèixer el tipus d’un fitxer.|[x]||
|4|Linux utilitza l’extensió per conèixer el tipus d’un fitxer.||[x]|
|5|Els fitxers meu.txt i mèu.txt són el mateix a Windows||[x]|
|6|Els fitxers Meu.txt i meu.txt són el mateix a Linux||[x]|

## Operacions bàsiques a Linux

### 8. L’ordre `ls` no mostra per defecte els arxius ocults. Consulteu el manual del sistema i esbrineu què cal fer perquè els mostri.

Consultant el manual del sistema amb l'ordre `man ls`, observem que a Linux els fitxers i directoris ocults són aquells el nom dels quals comença per un punt *(per exemple, `.bashrc` o `.config`)*. Per mostrar-los disposem de dues opcions principals:

- **`ls -a`** *(`--all`)*: Mostra tots els fitxers i directoris, inclosos els ocults i les entrades especials `.` *(directori actual)* i `..` *(directori pare)*.
- **`ls -A`** *(`--almost-all`)*: Mostra tots els fitxers i directoris ocults, però omet les entrades `.` i `..`.

<img src="assets/image-9.png" width="720"/>

### 9. Quina és l’opció de l’ordre `cp` que permet copiar una estructura de directoris completa?

Per copiar un directori juntament amb tot el seu contingut i subdirectoris de manera recursiva s'utilitza l'opció **`-r`** o **`-R`** *(`--recursive`)*. També es pot fer servir l'opció **`-a`** *(`--archive`)*, que copia recursivament tota l'estructura conservant permisos, propietaris, enllaços simbòlics i dates de modificació.

### 10. Si executeu l’ordre `cd` sense cap paràmetre, on us envia?

Si executem l'ordre `cd` sense cap argument, el sistema ens envia directament al **directori personal *(`home`)* de l'usuari actual** *(el camí emmagatzemat a la variable d'entorn `$HOME`, com ara `/home/alex` o `/root` en el cas del superusuari)*. Té exactament el mateix efecte que executar `cd ~`.

### 11. Experimenteu amb les ordres següents el funcionament dels metacaràcters de Unix. Expliqueu què fa cadascuna de les ordres següents:

- **`ls /bin/l*n`**: Llista tots els fitxers o directoris dins de `/bin` el nom dels quals **comenci per `l` i acabi per `n`**, amb qualsevol seqüència de caràcters *(fins i tot cap)* entremig *(per exemple, `ln` o `login`)*.
  
- **`ls /bin/l???n`**: Llista els elements dins de `/bin` el nom dels quals tingui **exactament 5 caràcters**, comenci per `l`, acabi per `n` i tingui **3 caràcters qualsevol** al mig *(el comodí `?` substitueix un únic caràcter)*.

- **`ls /bin/[aeiou]*[a-f]`**: Llista els elements de `/bin` que **comencin per una vocal minúscula** *(`a`, `e`, `i`, `o` o `u`)*, continuïn amb zero o més caràcters qualsevol *(`*`)* i **acabin amb una lletra minúscula compresa entre la `a` i la `f`**.

- **`ls /bin/*[!0-9]*`**: Llista tots els elements de `/bin` el nom dels quals contingui **almenys un caràcter que NO sigui un dígit numèric** *(`0` al `9`)*. Només exclouria fitxers el nom dels quals estigués format exclusivament per números.

- **`ls ~`**: Llista el contingut del **directori personal *(`$HOME`)* de l'usuari actual**, ja que el metacaràcter `~` s'expandeix automàticament a la ruta personal de l'usuari.

<img src="assets/image-10.png" width="720"/>
<img src="assets/image-11.png" width="720"/>

### 12. Mitjançant el terminal o CMD, dueu a terme les accions següents:

**A Linux:**
1. Situar-se en el directori arrel del sistema:
   ```bash
   cd /
   ```
2. Sense canviar de directori, crear un nou directori dins del directori d'usuari:
   ```bash
   mkdir ~/copia_passwd
   ```
3. Copiar l'arxiu `/etc/passwd` al directori creat sense moure's de `/`:
   ```bash
   cp /etc/passwd ~/copia_passwd/
   ```

<!-- CAPTURA 12: Terminal executant cd /, mkdir ~/copia_passwd, cp /etc/passwd ~/copia_passwd/ i comprovant amb pwd i ls -l ~/copia_passwd -->
<img src="assets/image-12.png" width="720"/>

### 13. Trieu les opcions correctes. Si, en el terminal de Linux, us trobeu a /home/estudiant1 i voleu anar a /home/estudiant2, quines de les següents ordres us hi portaran?

|Núm|Ordre|Correcta|Explicació|
|:---:|:---|:---:|:---|
|1|`cd estudiant2`||Buscaria `/home/estudiant1/estudiant2`, que no existeix.|
|2|`cd ../estudiant2`|[x]|Puja un nivell fins a `/home` mitjançant ruta relativa i entra a `estudiant2`.|
|3|`ls /home/estudiant2`||Només llista el contingut del directori, però no canvia la ubicació actual.|
|4|`cd ..\estudiant2`||Fa servir la contrabarra `\` pròpia de Windows; a Linux s'interpreta com a caràcter d'escapament.|
|5|`cd ~estudiant2`|[x]|La sintaxi `~usuari` s'expandeix automàticament al directori personal d'aquell usuari *(`/home/estudiant2`)*.|

### 14. Escriviu una ordre que llisti tots els fitxers que comencin per “a” i tinguin extensió txt del directori actual.

```bash
ls a*.txt
```

### 15. Quin paràmetre de l’ordre cp de Linux permet copiar l’estructura completa d’un directori?

El paràmetre **`-r`** o **`-R`** *(`--recursive`)*, així com **`-a`** *(`--archive`)* per conservar-ne també tots els atributs i permisos.

### 16. Marqueu si són vertaderes (V) o falses (F) les opcions següents:

|Núm|Pregunta|V|F|
|:-:|:-|:-:|:-:|
|1|L’ordre utilitzada a Linux per canviar el nom a un fitxer és `mv`.|[x]||
|2|L’ordre `rmdir` es pot utilitzar per esborrar qualsevol directori||[x]|

>[!NOTE]
>L'ordre `rmdir` només permet eliminar directoris **buits**. Si un directori conté fitxers o subdirectoris, cal utilitzar `rm -r`.

---

## Operacions bàsiques a Windows

### 17. Llisteu els fitxers que compleixin les condicions indicades:

- **Fitxers de tipus `jpg`:** `dir *.jpg`
- **Fitxers que comencin per `win`:** `dir win*`
- **Fitxers que continguin una `z` en el seu nom:** `dir *z*`
- **Fitxers amb noms de 5 posicions o menys:** `dir ?????.*`

<!-- CAPTURA 10: Símbol del sistema (CMD) de Windows executant aquestes 4 ordres dir -->
<img src="assets/image-10.png" width="720"/>

### 18. Elimineu tots els arxius de tipus *.txt del directori actual.

```cmd
del *.txt
```

### 19. Escriu les ordres Windows que es necessiten per realitzar les següents accions:

|Núm|Acció|Ordre Windows (CMD)|
|:---:|:---|:---|
|1|Desplaçar-se pel sistema|`cd` *(o `chdir`)*|
|2|Llistar el contingut d’un directori|`dir`|
|3|Crear directoris|`mkdir` *(o `md`)*|
|4|Canviar el nom a un fitxer|`ren` *(o `rename`)*|
|5|Copiar fitxers i directoris|`copy` *(fitxers)* / `xcopy` o `robocopy` *(directoris)*|
|6|Moure fitxers i directoris|`move`|
|7|Eliminar fitxers|`del` *(o `erase`)*|
|8|Eliminar directoris|`rmdir` *(o `rd`, amb `/s` si no és buit)*|

---

## Enllaços i redireccionaments Linux

### 21. Crear el directori PROVA.

```bash
mkdir PROVA
```

### 22. Crear el fitxer fitx1 en el directori PROVA.

```bash
echo -e "Primera línia de prova\nSegona línia de prova" > PROVA/fitx1
```

### 23. Crear els directoris dir1 i dir2 en el directori PROVA.

```bash
mkdir PROVA/dir1 PROVA/dir2
```

### 24. Crear un enllaç simbòlic al directori dir1 dintre del directori dir2 anomenat enllasdir1.

```bash
ln -s ../dir1 PROVA/dir2/enllasdir1
```

>[!TIP]
>Quan creem un enllaç simbòlic amb ruta relativa, aquesta s'ha d'indicar respecte a la ubicació on es desa l'enllaç *(`PROVA/dir2`)*, per això fem servir `../dir1`.

### 25. Posicionar-se en dir2 i, emprant l'enllaç creat en l'exercici anterior, crear el directori nou1 dintre de dir1.

```bash
cd PROVA/dir2
mkdir enllasdir1/nou1
```

### 26. Utilitzant l'enllaç creat copiar els arxius que comencin per u del directori /bin en el directori nou1.

```bash
cp /bin/u* enllasdir1/nou1/
```

<!-- CAPTURA 12: Terminal executant els exercicis 21 al 26 i verificant el contingut de dir1/nou1 -->
<img src="assets/image-12.png" width="720"/>

### 27. Crear un enllaç dur del fitxer fitx1, anomenar-lo enllas, en el directori dir1.

Estant encara dins de `PROVA/dir2` *(o des de `PROVA` amb `ln fitx1 dir1/enllas`)*:

```bash
ln ../fitx1 ../dir1/enllas
```

### 28. Posicionar-se en dir1 i, mitjançant l'enllaç creat, copiar l'arxiu fitx dintre de dir2.

```bash
cd ../dir1
cp enllas ../dir2/fitx1
```

### 29. Seguir en dir1 i, mitjançant l'enllaç creat, treure per pantalla les línies que té l'arxiu fitx1.

```bash
cat enllas
wc -l enllas
```

*(L'ordre `cat enllas` mostra el contingut de les línies per pantalla i `wc -l enllas` en compta el nombre total).*

<!-- CAPTURA 13: Terminal executant els exercicis 27 al 29 i mostrant "ls -li" (mateix inode) -->
<img src="assets/image-13.png" width="720"/>

### 30. Redireccionar la sortida estandar de l'ordre ls –al a l'arxiu llistat.txt.

```bash
ls -al > llistat.txt
```

### 31. Veure el contingut de l'arxiu amb l'ordre cat i explicar què s'hi veu.

```bash
cat llistat.txt
```

**Explicació:** S'hi visualitza exactament la mateixa informació que hauria aparegut per pantalla en executar `ls -al`: el total de blocs ocupats i el llistat detallat de tots els fitxers i directoris *(inclosos els ocults `.` i `..`)* amb permisos, enllaços, propietari, grup, mida en bytes, data de modificació i nom, incloent-hi el mateix fitxer `llistat.txt` acabat de crear pel redireccionament.

<!-- CAPTURA 13: Terminal executant els exercicis 30 i 31 -->
<img src="assets/image-13.png" width="720"/>

### 32. Utilitzar l'ordre find per trobar en el directori /etc i en els seus subdirectoris aquells arxius que comencin per “sa”, que tinguin una mida inferior als 2 kbytes i redirigir l'error estandar a un arxiu anomenat errors.txt. Explicar què s'hi veu en aquest arxiu.

```bash
find /etc -type f -name "sa*" -size -2k 2> errors.txt
```

**Explicació:** En obrir `errors.txt` amb `cat errors.txt`, s'hi observen múltiples missatges de tipus `find: '/etc/ssl/private': Permission denied` *(i altres carpetes restringides com `/etc/polkit-1/localauthority` o `/etc/cups/ssl`)*. Això passa perquè en executar la cerca com a usuari sense privilegis de `root`, el sistema denega l'accés a certs subdirectoris protegits i el descriptor `2>` redirigeix tota aquesta sortida d'error estàndard *(`stderr`)* al fitxer `errors.txt`.

### 33. Tornar a fer la cerca anterior limitant-la només al directori /etc redirigint aquest cop l'error estandar a un arxiu anomenat errors2.txt. Explicar en què es diferencien els resultats entre l'exercici anterior i aquest.

```bash
find /etc -maxdepth 1 -type f -name "sa*" -size -2k 2> errors2.txt
```

**Explicació de les diferències:** En afegir el paràmetre `-maxdepth 1`, l'ordre `find` limita la cerca únicament al primer nivell de `/etc` sense entrar de manera recursiva als seus subdirectoris. Com que qualsevol usuari té permisos de lectura i pas *(`r-x`)* sobre el directori arrel `/etc`, **no es produeix cap error de permís denegat** i el fitxer `errors2.txt` queda **completament buit *(0 bytes)***, a diferència d'`errors.txt`.

<!-- CAPTURA 14: Terminal executant els exercicis 32 i 33, mostrant cat errors.txt i ls -lh errors*.txt -->
<img src="assets/image-14.png" width="720"/>

---

## El sistema d'arxius en Linux

### 34. Visualitzeu l'ajuda sobre les ordres cat i find en una única ordre.

```bash
man cat find
```

*(Obre primer la pàgina de manual de `cat` i, en prémer la tecla <kbd>q</kbd>, mostra automàticament la de `find`)*.

### 35. Comprova a quin punt de la ruta de directoris estàs.

```bash
pwd
```

### 36. Mitjançant la interfície gràfica, crea dos arxius anomentats llista.txt i error.txt.

Des del gestor de fitxers gràfic *(Nautilus / Dolphin)* o l'editor de text de l'escriptori, creem els dos fitxers buits `llista.txt` i `error.txt` dins del nostre directori de treball.

<!-- CAPTURA 15: Gestor de fitxers gràfic mostrant llista.txt i error.txt creats -->
<img src="assets/image-15.png" width="720"/>

### 37. Crear un nou directori anomenat M01a.

```bash
mkdir M01a
```

### 38. Fer una còpia de l'arxiu llista.txt al directori M01a.

```bash
cp llista.txt M01a/
```

### 39. Moure l'arxiu errors.txt al directori M01a.

*(Nota: seguint la coherència amb els exercicis 36 i 41, l'arxiu creat s'anomena `error.txt`)*.

```bash
mv error.txt M01a/
```

### 40. Esborrar l'arxiu inexistent no_existeix.txt (com és lògic aquesta ordre donarà un error).

```bash
rm no_existeix.txt
```

L'ordre retorna l'error esperat: `rm: cannot remove 'no_existeix.txt': No such file or directory`.

### 41. Reanomenar l'arxiu error.txt en M01a com errors.txt

```bash
mv M01a/error.txt M01a/errors.txt
```

### 42. Mitjançant la interfície gràfica, crea un directori anomenat M01b.

Des de l'explorador de fitxers gràfic fem clic dret -> *Crea una carpeta nova* i l'anomenem `M01b`.

<!-- CAPTURA 16: Terminal amb els exercicis 37-41 i gestor de fitxers mostrant M01a i M01b -->
<img src="assets/image-16.png" width="720"/>

### 43. Fes una còpia del contingut del directori M01a a M01b. (Has d'indicar tot el directori com a origen).

```bash
cp -r M01a/. M01b/
```

*(Si executéssim `cp -r M01a M01b/`, es copiaria la carpeta `M01a` sencera com a subdirectori `M01b/M01a`. Fent servir `M01a/.` copiem tot el contingut del directori `M01a` directament dins de `M01b`)*.

### 44. Entra en el directori M01b, edita el fitxer errors.txt i afegeix-ne una línia.

```bash
cd M01b
echo "Aquesta és una nova línia afegida a errors.txt" >> errors.txt
```

### 45. Fes una còpia de seguretat de M01b a M01a utilitzant l'opció -u. Quins fitxers creus que es copiaran realment. Perquè?

Estant dins de `M01b`:

```bash
cp -ru . ../M01a/
```

**Explicació:** Només es copiarà realment el fitxer **`errors.txt`**. L'opció `-u` *(`--update`)* indica a `cp` que copiï únicament els fitxers l'origen dels quals tingui una **data de modificació més recent** que el fitxer de destí *(o que no existeixin al destí)*. Com que `llista.txt` no ha estat modificat i conserva la mateixa marca de temps a tots dos directoris, s'omet; en canvi, `errors.txt` sí que s'ha actualitzat a l'exercici anterior i sobreescriu la versió antiga de `M01a`.

### 46. Copia el directori M01b en el directori arrel del sistema amb el nom M01c.

Com que escriure al directori arrel `/` requereix permisos d'administració:

```bash
sudo cp -r ~/M01b /M01c
```

### 47. Elimina el directori M01c (fes-ho sense situar-te en el directori arrel).

```bash
sudo rm -rf /M01c
```

### 48. Copia tots els fitxer amb l'extensió txt del directori M01a al directori UF2. Fes que copiï sense preguntar si volem sobreescriure (còpia forçada).

Assegurant-nos primer que existeix el directori destí `UF2`:

```bash
mkdir -p ~/UF2
\cp -f ~/M01a/*.txt ~/UF2/
```

*(Fem servir `-f` per forçar la sobreescriptura sense confirmació, i la barra invertida `\cp` per evitar que un possible àlies `cp='cp -i'` anul·li l'opció `-f`)*.

### 49. Copia el fitxer errors.txt de UF2 a M01b canviant-li el nom a errors2.txt.

```bash
cp ~/UF2/errors.txt ~/M01b/errors2.txt
```

### 50. Llista el contingut del directori /home diferenciant entre arxius i directoris, i mostrant els subdirectoris.

```bash
ls -lFR /home
```

- **`-F`** *(`--classify`)*: Afegeix un indicador al final de cada entrada per diferenciar-ne el tipus (`/` per a directoris, `*` per a executables, `@` per a enllaços simbòlics i cap símbol per a fitxers regulars).
- **`-R`** *(`--recursive`)*: Mostra recursivament tots els subdirectoris.
- **`-l`**: Mostra els detalls, incloent-hi el tipus d'entrada a la primera columna (`d` directori, `-` fitxer regular).

<!-- CAPTURA 17: Terminal executant els exercicis 43 al 50 i mostrant la sortida final de ls -lFR /home -->
<img src="assets/image-17.png" width="720"/>

---

## Comparativa de sistemes d'arxius LINUX vs WINDOWS

---

<div class="nota">

*Ús de la IA (Gemini): En aquesta activitat he utilitzat la IA per corregir errors ortogràfics i estructurar el document Markdown, juntament amb el corrector de [Softcatalà](https://www.softcatala.org/corrector/).*

</div>