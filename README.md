# antlr_calculadora-juanlozano

Se implementa una calculadora funcional capaz de manejar variables, operaciones aritméticas básicas y paréntesis, utilizando **ANTLR4** como generador de parsers y **Java** como lenguaje objetivo.

## Características

* **Operaciones:** Suma, resta, multiplicación y división.
* **Variables:** Asignación y almacenamiento en memoria (ej. `a = 5`).
* **Prioridad:** Manejo correcto de precedencia de operadores y uso de paréntesis.
* **Comentarios:** Soporte para comentarios de una sola línea usando `#`.
* **Patrón de Diseño:** Implementado mediante el uso de un **Visitor** para recorrer el árbol de sintaxis abstracta (AST).

---

## Requisitos

1. **Java JDK** (8 o superior).
2. **ANTLR 4.13.1** (archivo `.jar` incluido en el directorio raíz).

---

## Estructura del Proyecto

* `LabeledExpr.g4`: Gramática que define el léxico y la sintaxis.
* `EvalVisitor.java`: Lógica personalizada para evaluar las expresiones.
* `Calc.java`: Clase principal (entry point) que coordina el flujo.
* `prueba.txt`: Archivo de prueba con operaciones de ejemplo.

---

## Instrucciones de Ejecución

Sigue estos pasos en tu terminal para compilar y ejecutar el proyecto:

### 1. Generar los archivos de ANTLR

Primero, generamos el lexer, el parser y el visitor a partir de la gramática:

```bash
java -jar antlr-4.13.1-complete.jar -no-listener -visitor LabeledExpr.g4

```

### 2. Compilar el código Java

Compilamos todas las clases, incluyendo las generadas por ANTLR:

```bash
javac -cp ".:antlr-4.13.1-complete.jar" *.java

```

> *Nota: Es normal ver advertencias de "deprecated API" en `Calc.java` debido al uso de `ANTLRInputStream` en versiones recientes.*

### 3. Ejecutar la calculadora

Puedes ejecutarla pasando un archivo de texto como entrada:

```bash
java -cp ".:antlr-4.13.1-complete.jar" Calc prueba.txt

```

---

## Ejemplo de Entrada (`prueba.txt`)

```python
# Asignaciones
a = 5
b = 10
c = a + b * 2
c

# Paréntesis (Resultado esperado: 30)
(a + b) * 2

# Variables no definidas (devuelven 0)
z + 10

```

---

## Detalles de Implementación

* **Gramática Etiquetada:** Se utilizaron etiquetas como `#MulDiv` y `#AddSub` en el archivo `.g4` para que ANTLR genere métodos específicos en el Visitor, facilitando la lectura del código.
* **Manejo de Memoria:** `EvalVisitor` utiliza un `HashMap<String, Integer>` para persistir los valores de las variables durante la ejecución del programa.

---

**Autor:** Juan Camilo Lozano Cortes

**Materia:** LP_2026_1_G1

**Fecha:** 25 de febrero de 2026

---

