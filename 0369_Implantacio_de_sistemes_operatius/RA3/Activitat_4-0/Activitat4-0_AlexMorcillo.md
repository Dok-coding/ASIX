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
  <h1>RA3:  Activitat 4.0:  Administració de discos amb LVM</h1>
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

- [Introducció](#introducció)
  - [Objectius](#objectius)
  - [Situació plantejada](#situació-plantejada)
  - [Preparació de la màquina virtual](#preparació-de-la-màquina-virtual)
- [FASE 1. Identificar els discos](#fase-1-identificar-els-discos)
- [FASE 2. Crear les particions](#fase-2-crear-les-particions)
- [FASE 3. Crear els volums físics (PV)](#fase-3-crear-els-volums-físics-pv)
- [FASE 4. Crear el grup de volums (VG)](#fase-4-crear-el-grup-de-volums-vg)
- [FASE 5. Crear el volum lògic (LV)](#fase-5-crear-el-volum-lògic-lv)
- [FASE 6. Crear el sistema de fitxers i muntar el volum](#fase-6-crear-el-sistema-de-fitxers-i-muntar-el-volum)
- [FASE 7. Ampliar l'emmagatzematge amb un segon disc](#fase-7-ampliar-lemmagatzematge-amb-un-segon-disc)
  - [1. Inicialitzar el segon disc com a volum físic](#1-inicialitzar-el-segon-disc-com-a-volum-físic)
  - [Pas 2. Afegir el segon volum físic al grup de volums](#pas-2-afegir-el-segon-volum-físic-al-grup-de-volums)
  - [Pas 3. Ampliar el volum lògic](#pas-3-ampliar-el-volum-lògic)
  - [Pas 4. Ampliar el sistema de fitxers](#pas-4-ampliar-el-sistema-de-fitxers)
  - [Pas 5. Comprovar el resultat](#pas-5-comprovar-el-resultat)
- [FASE 8. Preguntes de comprensió](#fase-8-preguntes-de-comprensió)
- [FASE 9. Conclusió](#fase-9-conclusió)

</div>

<div style="page-break-after: always;"></div>

<!-- Aquí comença l'activitat -->

## Introducció

### Objectius
En aquesta pràctica aprendràs a gestionar l'emmagatzematge d'un sistema Linux mitjançant LVM (Logical Volume Manager).

**En acabar, hauràs de saber:**
- Identificar els discos connectats a Linux.
- Crear particions destinades a LVM.
- Crear volums físics (PV).
- Agrupar volums físics en un grup de volums (VG).
- Crear volums lògics (LV).
- Crear un sistema de fitxers ext4.
- Muntar un volum lògic.
- Ampliar la capacitat d'un volum lògic afegint un segon disc.

### Situació plantejada

Imagina que administres un servidor Linux que necessita espai per guardar els projectes dels usuaris.
Inicialment, disposes d'un disc de 5 GB per emmagatzemar les dades. Crearem un volum lògic de 3 GB.
Al cap d'un temps, el servidor necessita més espai. En lloc de substituir el disc original, afegirem un segon disc de 5 GB i ampliarem el volum lògic existent.
**Aquest és un dels principals avantatges de LVM.**

### Preparació de la màquina virtual
Abans de començar, cal afegir dos discos virtuals a la màquina Ubuntu.
**Configuració necessària:**
|Dispositiu|Capacitat|Funció|
|:--|:--:|--|
|Disc principal	|30 GB|	Sistema Ubuntu|
|Disc addicional 1	|5 GB|	Primer disc per a LVM|
|Disc addicional 2	|5 GB|	Ampliació de LVM|

![como hacerlo](assets/image.png)
![los dos discos](assets/image-1.png)

Els dos discos addicionals han de ser discos nous, buits i independents del disc on està instal·lat Ubuntu.

>[!IMPORTANT]
>Afegeix els discos amb la màquina virtual apagada. No modifiquis el disc principal del sistema operatiu.

---

## FASE 1. Identificar els discos

Obre un terminal d'Ubuntu i executa: `lsblk`

*Aquesta ordre mostra els discos i les particions detectades.*

Hauries de trobar una estructura semblant a aquesta:

```bash
NAME   SIZE TYPE MOUNTPOINTS
sda     30G disk
├─sda1   1G part /boot
└─sda2  29G part /
sdb      5G disk
sdc      5G disk
```


En aquest exemple:
- /dev/sda és el disc principal d'Ubuntu.
- /dev/sdb és el primer disc addicional.
- /dev/sdc és el segon disc addicional.

>[!WARNING] 
> Els noms poden ser diferents a la teva màquina. No copiïs les ordres sense comprovar abans quins són els dos discos addicionals.

Executa també: `lsblk -f`

![lsblk](assets/image-3.png)
![menos efe](assets/image-4.png)

---

## FASE 2. Crear les particions
Crearem una partició a cadascun dels dos discos addicionals.

Instal·la parted si no està disponible:

`sudo apt update`

![aptupdate](assets/image-5.png)

`sudo apt install parted -y`

![parted](assets/image-6.png)

Ara crea una taula **GPT** i una partició a cada disc.

**Primer disc:**

```bash
sudo parted /dev/sdb --script mklabel gpt
sudo parted /dev/sdb --script mkpart primary 1MiB 100%
sudo parted /dev/sdb --script set 1 lvm on
```

**Segon disc:**

```bash
sudo parted /dev/sdc --script mklabel gpt
sudo parted /dev/sdc --script mkpart primary 1MiB 100%
sudo parted /dev/sdc --script set 1 lvm on
```

![sdb i sdc](assets/image-7.png)

>[!TIP]
> Cambiem `sdX` per els teus discs, ja siguin `sdb` i `sdc` o un altre nom.

Aquestes ordres creen una partició que ocupa pràcticament tot cada disc i n'indiquen l'ús previst per a LVM.

Comprova el resultat: `lsblk`

Ara haurien d'aparèixer:
- /dev/sdb1
- /dev/sdc1

![dues_particions](assets/image-8.png)

---

## FASE 3. Crear els volums físics (PV)

El primer pas de LVM és inicialitzar les particions perquè puguin ser utilitzades com a volums físics.

1. Executa: `sudo apt install lvm2 -y`

2. Inicialitza la primera partició: `sudo pvcreate /dev/sdb1`

3. Comprova el resultat: `sudo pvs`

Hauries de veure `/dev/sdb1` com a volum físic.

**Què acabem de fer?**  
Hem preparat la partició `/dev/sdb1` perquè LVM en pugui gestionar l'espai.

![sudopvs](assets/image-9.png)

---

## FASE 4. Crear el grup de volums (VG)

Ara agruparem el volum físic dins d'un grup de volums que anomenarem `vg_dades`.

1. Executa: `sudo vgcreate vg_dades /dev/sdb1`

2. Comprova el resultat: `sudo vgs`

3. Hauries de trobar el grup:

```bash
VG       #PV #LV #SN Attr   VSize  VFree 
vg_dades   1   0   0 wz--n- <5,00g <5,00g
```

**Què acabem de fer?**  
Hem creat un grup de volums anomenat vg_dades, que conté l'espai del primer disc.

Aquest grup serà el contenidor des del qual crearem els volums lògics.

![vsg](assets/image-10.png)

---

## FASE 5. Crear el volum lògic (LV)

Ara crearem un volum lògic de 3 GB dins del grup vg_dades.

1. Executa: `sudo lvcreate -L 3G -n lv_projectes vg_dades`

2. Comprova el resultat: `sudo lvs`

3. Hauries de trobar:
``` bash
  LV           VG       Attr       LSize Pool Origin Data%  Meta%  Move Log Cpy%Sync Convert
  lv_projectes vg_dades -wi-a----- 3,00g
```

**Què acabem de fer?**  
Hem reservat 3 GB del grup de volums per crear un volum lògic anomenat lv_projectes.

>[!NOTE]
>Aquest volum es podrà utilitzar com si fos un dispositiu de disc.

![lvsresult](assets/image-11.png)

---

## FASE 6. Crear el sistema de fitxers i muntar el volum

El volum lògic encara no té cap sistema de fitxers. Crearem un sistema ext4.

1. Executa: `sudo mkfs.ext4 /dev/vg_dades/lv_projectes`

2. Ara crearem un directori que utilitzarem com a punt de muntatge: `sudo mkdir -p /srv/projectes`

3. Muntem el volum: `sudo mount /dev/vg_dades/lv_projectes /srv/projectes`

4. Comprova que està muntat: `df -hT /srv/projectes`

5. Hauries de veure un sistema de fitxers ext4 d'aproximadament 3 GB muntat a `/srv/projectes`.

![ext4](assets/image-12.png)

**Per comprovar que funciona, crea un fitxer:** `sudo touch /srv/projectes/prova.txt`

**I comprova que existeix:** `ls -l /srv/projectes`

![projectes](assets/image-13.png)

---

## FASE 7. Ampliar l'emmagatzematge amb un segon disc

**Ara ens situem en el problema inicial:** el servidor necessita **més espai**.

Afegirem el segon disc de 5 GB al grup de volums existent.

### 1. Inicialitzar el segon disc com a volum físic

1. Per inicialitzar-ho fem: `sudo pvcreate /dev/sdc1`
2. Comprova: `sudo pvs`

Ara haurien d'aparèixer dos volums físics:
- /dev/sdb1
- /dev/sdc1

### Pas 2. Afegir el segon volum físic al grup de volums

1. Executem: `sudo vgextend vg_dades /dev/sdc1`
2. Comprova: `sudo vgs`
3. El grup `vg_dades` ara disposa de l'espai dels dos discos.

### Pas 3. Ampliar el volum lògic

Afegirem 2 GB al volum existent: `sudo lvextend -L +2G /dev/vg_dades/lv_projectes`

### Pas 4. Ampliar el sistema de fitxers
El volum lògic ja té més capacitat, però també hem d'ampliar el sistema de fitxers ext4.
Executa: `sudo resize2fs /dev/vg_dades/lv_projectes`

### Pas 5. Comprovar el resultat
Executa: `df -hT /srv/projectes`

*El volum hauria de tenir ara aproximadament 5 GB.*

![nou_espai](assets/image-14.png)

---

## FASE 8. Preguntes de comprensió

Respon les preguntes següents amb les teves paraules:

**1. Què significa LVM?**
- **LVM** (*Logical Volume Manager*) és una capa d'abstracció a Linux que permet gestionar i redimensionar l'espai d'emmagatzematge de manera dinàmica, sense les rigideses de les particions tradicionals.

**2. Quina diferència hi ha entre un PV, un VG i un LV?**
- **`PV` (*Physical Volume*):** El disc o partició física base inicialitzada per a LVM (`/dev/sdb1` i `/dev/sdc1`).
- **`VG` (*Volume Group*):** El contenidor lògic que agrupa un o més `PV` sumant la seva capacitat (`vg_dades`).
- **`LV` (*Logical Volume*):** La partició virtual creada dins d'un `VG` (`lv_projectes`) on formategem el sistema de fitxers (`ext4`).

**3. Quin dispositiu hem utilitzat per crear el primer volum físic?**
- La partició **`/dev/sdb1`**, creada al primer disc addicional de 5 GB.

**4. Quin nom hem donat al grup de volums?**
- **`vg_dades`**.

**5. Quina capacitat inicial tenia el volum lògic?**
- **3 GB** (`3,00g`).

**6. Què hem fet per ampliar la capacitat del grup de volums?**
- Hem creat la partició `/dev/sdc1` al segon disc de 5 GB, l'hem inicialitzat amb `sudo pvcreate /dev/sdc1` i l'hem afegit al grup existent amb `sudo vgextend vg_dades /dev/sdc1`.

**7. Per què hem executat `resize2fs` després de `lvextend`?**
- Perquè `lvextend` només amplia la mida del volum lògic (`lv_projectes`), mentre que `resize2fs` ajusta el sistema de fitxers `ext4` interior perquè aprofiti el nou espai disponible.

**8. Quina capacitat final té el volum lògic?**
- **5 GB** (els 3 GB inicials més els 2 GB afegits).

**9. Quin avantatge té LVM respecte a utilitzar particions tradicionals?**
- Permet combinar diversos discos físics en un mateix grup i ampliar o reduir volums en calent de forma flexible, sense haver de reparticionar ni moure dades manualment.

---

## FASE 9. Conclusió

En aquesta pràctica he après a gestionar l'emmagatzematge a Linux amb **LVM** seguint la seva jerarquia: inicialitzar particions com a **volums físics (`PV`)**, unir-les en un **grup de volums (`VG`)** (`vg_dades`) i crear un **volum lògic (`LV`)** (`lv_projectes`) amb sistema `ext4` muntat a `/srv/projectes`.

A més, he comprovat el seu principal avantatge enfront de les particions tradicionals: poder incorporar un segon disc (`/dev/sdc1`) i ampliar el volum de **3 GB a 5 GB** en calent (`vgextend`, `lvextend` i `resize2fs`) sense perdre dades ni interrompre el servei.

---

<div class="nota">

*Ús de la IA (Gemini): En aquesta activitat s'ha utilitzat la IA per corregir errors ortogràfics i d'estructura al document Markdown, juntament amb el corrector de [Softcatalà](https://www.softcatala.org/corrector/).*

</div>
