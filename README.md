# Prolog-ML-Utilities (KNN + utilidades)

Colección de predicados en **Prolog (SWI-Prolog)** que implementan ejercicios de programación lógica centrados en:
- Operaciones sobre listas y vectores (sumatorios, slicing/sublistas, normalización).
- Métricas y divergencias (distancia euclídea, divergencia KL).
- Álgebra matricial (producto de Kronecker).
- **Clasificación k-NN** sobre Iris (lectura de CSV, leave-one-out).
- Generación de gráficos/fractales (XPCE/SVG: Koch snowflake).

Incluye un sistema simple de **logging** a fichero para reportar errores.

> Nota: en la memoria se discute cómo afecta **K** al rendimiento en Iris (mejor alrededor de **K≈7** en las pruebas). fileciteturn1file0

---

## Archivo principal

- `proyecto.pl` (o el nombre que tenga tu `.pl`): contiene todos los predicados.

---

## Requisitos

- **SWI-Prolog** (recomendado).
- Para `clasifica_patrones/4` y lectura de CSV:
  - `library(csv)` (incluida en SWI-Prolog).
- Para los predicados gráficos con ventanas (`line/0`) o turtle:
  - **XPCE** (en SWI-Prolog suele venir incluido, pero puede requerir instalación).
- Para `main/0` y el copo de Koch:
  - No requiere librerías extra: genera un `.svg`.

---

## Cómo ejecutar

Abrir SWI-Prolog en la carpeta del proyecto:

```prolog
?- [proyecto].
```

### Logging
Los errores se escriben en `error_logs.txt`:

```prolog
?- write_log('Mensaje de prueba').
```

---

## Predicados principales

Esta sección explica **qué hace cada ejercicio**, qué entradas espera y qué devuelve, con notas de implementación.

### Ej. 2 — `sum_pot_prod/4` (sumatorio de productos elevados)
**Firma:** `sum_pot_prod(X, Y, Potencia, Resultado)`

- **Qué hace:** recorre dos listas `X` e `Y` en paralelo y calcula:
  \[ Resultado = \sum_i (X_i \cdot Y_i)^{Potencia} \]
- **Cómo lo hace:**
  - `multiplicacion_potencia/4` calcula `X_i*Y_i` y le aplica `potencia/3`.
  - `sum_pot_prod/4` acumula recursivamente `Resultado_head + Resultado_tail`.
- **Validaciones / errores:**
  - Si `Potencia < 0`, escribe `ERROR 2.1 Potencia.` en `error_logs.txt` y falla.
  - Si las listas no tienen la misma longitud, escribe `ERROR 2.2 Longitud.` y falla.

Ejemplo:
```prolog
?- sum_pot_prod([1,2],[3,4],2,R).
R = 289.
```

### Ej. 3 — `segundo_penultimo/3` (acceso posicional seguro)
**Firma:** `segundo_penultimo(L, X, Y)`

- **Qué hace:** obtiene:
  - `X`: el **segundo** elemento de `L`
  - `Y`: el **penúltimo** elemento de `L`
- **Cómo lo hace:**
  - `segundo/2` hace pattern matching sobre `[_, Segundo | _]`.
  - `penultimo/2` invierte la lista y reutiliza `segundo/2`.
- **Validaciones / errores:**
  - Si `L` tiene menos de 2 elementos, escribe `ERROR 3.1 Longitud` y falla.

Ejemplo:
```prolog
?- segundo_penultimo([a,b,c,d], X, Y).
X = b,
Y = c.
```

### Ej. 4 — `sublista/5` (slice por índices + comprobación de pertenencia)
**Firma:** `sublista(L, Menor, Mayor, E, Sublista)`

- **Qué hace:**
  1) Extrae la sublista `Sublista` de `L` desde el índice `Menor` hasta `Mayor` (índices **1..N**).  
  2) Comprueba además que el elemento `E` pertenece a esa sublista (`member(E, Sublista)`).

- **Por qué hay 5 argumentos:** este ejercicio mezcla **corte de lista** con un **filtro/condición** sobre el resultado.

- **Validaciones / errores:**
  - `Menor < 1`, `Mayor =< Menor`, o `Mayor > length(L)` → `ERROR 4.2 Indices.`
  - Si `E` no está en `Sublista` → `ERROR 4.1 Elemento.`

Ejemplo:
```prolog
?- sublista([a,b,c,d,e], 2, 4, c, S).
S = [b,c,d].
```

### Ej. 5 — `espacio_lineal/4` (rejilla tipo linspace)
**Firma:** `espacio_lineal(Menor, Mayor, Numero_elementos, Rejilla)`

- **Qué hace:** genera una lista `Rejilla` de `Numero_elementos` valores igualmente espaciados desde `Menor` hasta `Mayor` (incluidos).
- **Cómo lo hace:**
  - Calcula `Incremento = (Mayor - Menor) / (Numero_elementos - 1)`.
  - Usa `range/4` para ir sumando el incremento y `truncar/3` para truncar a 8 decimales (evita acumulación fea de flotantes).

- **Validaciones / errores:**
  - Si `Numero_elementos < 2` → `ERROR 5.2 Numero de elementos.`
  - Si `Menor > Mayor` → `ERROR 5.1 Indices.`

Ejemplo:
```prolog
?- espacio_lineal(0, 1, 5, R).
R = [0.0, 0.25, 0.5, 0.75, 1.0].
```

### Ej. 6 — `normalizar/2` (convertir a distribución)
**Firma:** `normalizar(Distribucion_sin_normalizar, Distribucion)`

- **Qué hace:** convierte una lista de reales en una distribución que suma 1:
  \[ Distribucion_i = \frac{Distribucion\_sin\_normalizar_i}{\sum_j Distribucion\_sin\_normalizar_j} \]
- **Cómo lo hace:** calcula la suma con `sum_list/2` y divide elemento a elemento con `normalizada/3`.
- **Validaciones / errores:**
  - Si algún elemento es negativo, escribe `ERROR 6.1 Negativos.` y falla.

Ejemplo:
```prolog
?- normalizar([2,3,5], D).
D = [0.2, 0.3, 0.5].
```

### Ej. 7 — `divergencia_kl/3` (KL divergence)
**Firma:** `divergencia_kl(D1, D2, KL)`

- **Qué hace:** calcula la divergencia de Kullback–Leibler:
  \[ KL(D1||D2) = \sum_i D1_i \cdot \log\left(\frac{D1_i}{D2_i}\right) \]
- **Condiciones típicas:** se define para distribuciones (suman 1) y requiere evitar ceros en el denominador (y, en tu implementación, también ceros en `D1`).

- **Validaciones / errores:**
  - Si `sum(D1) \= 1` o `sum(D2) \= 1` → `ERROR 7.2... solo para distribuciones.`
  - Si aparece `0.0` en `D1` o `D2` → `ERROR 7.1... no definida.`

- **Nota de salida:** el predicado también imprime mensajes orientativos según el valor de `KL` (por ejemplo, si es 0).

Ejemplo:
```prolog
?- divergencia_kl([0.5,0.5], [0.4,0.6], KL).
KL = 0.020410997260127586.
```

### Ej. 8 — `producto_kronecker/3` (matriz de bloques)
**Firma:** `producto_kronecker(Matriz_A, Matriz_B, Matriz_bloques)`

- **Qué hace:** construye el producto de Kronecker como **matriz de bloques**:
  - Por cada elemento `a_ij` de `Matriz_A`, genera un bloque `a_ij * Matriz_B`.
  - El resultado es una lista de bloques (cada bloque es una matriz).

- **Cómo lo hace:** descompone en tres niveles:
  - `obtener_fila/4`: multiplica una fila de `Matriz_B` por un escalar.
  - `elemento_por_matriz/4`: escalar × matriz completa.
  - `fila_por_matriz/4` y `matriz_por_matriz/4`: aplican esto por filas y por matriz completa.

Ejemplo (conceptual):
```prolog
?- producto_kronecker([[1,2],[3,4]], [[1,0],[0,1]], R).
R = [[[ [1,0],[0,1] ], [ [2,0],[0,2] ]],
     [[ [3,0],[0,3] ], [ [4,0],[0,4] ]]].
```

### Ej. 9 — Clasificador k-NN (Iris)
Este bloque implementa un pipeline completo:

1) **Distancia euclídea**
- `distancia_euclidea(X1, X2, D)` calcula:
  \[ D = \sqrt{\sum_i (X1_i - X2_i)^2} \]
  Usando `cuadrado_resta/3` y una recursión que acumula el sumatorio.

2) **Matriz de distancias**
- `calcular_distancias(X_entrenamiento, X_test, Matriz_resultados)`
  - Para cada instancia de test genera un vector con distancias a todas las instancias de entrenamiento.

3) **Predicción**
- `predecir_etiquetas/4` aplica `predecir_etiqueta/4` fila a fila.
- `predecir_etiqueta/4`:
  - selecciona las **K etiquetas asociadas a las K distancias más pequeñas** (`calcular_K_etiquetas_mas_relevantes/4`)
  - y elige la etiqueta más frecuente (`calcular_etiqueta_mas_relevante/2`).

4) **Evaluación leave-one-out**
- `clasifica_patrones/4` realiza leave-one-out:
  - saca una instancia/etiqueta como test,
  - entrena con el resto,
  - predice y cuenta aciertos,
  - devuelve la tasa de acierto en %.

Ejemplo:
```prolog
?- clasifica_iris(7, Tasa).
Tasa = 96.0.
```

### Ej. 10 — Gráficos / fractales
- `line/0` abre una ventana (XPCE) y dibuja un fractal sencillo recursivo.
- `main/0` genera un SVG `koch_snowflake.svg` con el copo de Koch:
  - `write_koch_snowflake/1` abre el stream y escribe el SVG.
  - `koch_curve/6` implementa el reemplazo recursivo de cada segmento.

Ejemplo:
```prolog
?- main.
true.
```

---

## Archivos de datos (Iris)

Para ejecutar `clasifica_iris/2` necesitas en el mismo directorio:
- `iris_patrones.csv`
- `iris_etiquetas.csv`

---

## Problemas conocidos / detalles a revisar

Algunas cosas que conviene corregir si lo vas a publicar:

- **Typos/nombres**:
  - `contruccion_sublista/4` vs `construccion_sublista/4` (inconsistencia).
  - En `triangle/2` llamas a `trigangle/2` (typo) — debería ser `triangle/2`.
- `espacio_lineal/4`: el bloque de errores tiene un `write_log('ERROR 5.1 Indices.')` que se ejecuta siempre en el `;` si no está bien estructurado (ojo con el uso de `;`).
- `divergencia_kl/3`: se llama varias veces a `divergencia_kl_aux/3` en ramas distintas; puede simplificarse calculando una sola vez y luego clasificando el valor.
- En general, varios predicados usan `append/3` repetidamente dentro de recursión (O(n²)); para rendimiento, mejor **acumuladores** y `reverse/2` al final.

---

## Licencia

Añade la licencia que quieras (MIT suele ser suficiente para proyectos académicos).

---

## Autor

Santiago de Prada Lorenzo
