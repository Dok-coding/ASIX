## Scripting, tots els nous scripts començen per `#!/bin/bash`
[PDF Clase Referencia](https://moodle.iescarlesvallbona.cat/pluginfile.php/151317/mod_resource/content/7/Presentaci%C3%B3%20Scripting.pdf)
### Redirecionament

- Redireccionament a fitxer 

```Bash
 #!/bin/bash
 ls -l > redirect.txt
```
- Redireccionament a null
```Bash
 #!/bin/bash
 ls wkh* 2> /dev/null
```
- Redireccionament d’errors a fitxer
```Bash
#!/bin/bash
ls wkh* 2> errors.txt
```
### Variables

Com en qualsevol llenguatge de programació, les variables s'utilitzen per poder guardar informació i a partir d'ella poder prendre decisions o realitzar operacions.

```Bash
#!/bin/bash
numero=5
echo "el valor de la variable es "$numero
```

![ALO](assets/image-1.png)

IF com a python
CASE if encadenat
FOR bucle controlat, mentre es mantingui X condició fa bucle
WHILE bucle mentre X condició sigui TRUE, es fa bucle, al fer-se FALSE para el bucle, cuidao con crear bucles infinitos on mai es fa FALSE la condició inicial.

FUNCTIONS, una funció a la queli donem un valor i després la cridem, serveix per guardar codi en co


![01](assets/image-2.png)
![02](assets/image-3.png)
![03](assets/image-4.png)
![03.1](assets/image-5.png)
![04](assets/image-7.png)