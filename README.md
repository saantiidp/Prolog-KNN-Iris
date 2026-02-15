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

## Predicados principales (resumen)

### Ej. 2 — `sum_pot_prod/4`
`sum_pot_prod(X, Y, Potencia, Resultado)`  
Calcula el sumatorio: \( \sum_i (X_i * Y_i)^{Potencia} \)

- Incluye auxiliares:
  - `potencia/3`
  - `multiplicacion_potencia/4`
- Errores:
  - Potencia negativa
  - Listas de distinta longitud

Ejemplo:
```prolog
?- sum_pot_prod([1,2],[3,4],2,R).
R = 289.
```

### Ej. 3 — `segundo_penultimo/3`
`segundo_penultimo(L, X, Y)`  
Devuelve el segundo elemento `X` y el penúltimo `Y` de `L`.

### Ej. 4 — `sublista/5`
`sublista(L, Menor, Mayor, E, Sublista)`  
Extrae la sublista de `L` entre índices `[Menor..Mayor]` y además comprueba que `E` pertenece a la sublista.

### Ej. 5 — `espacio_lineal/4`
`espacio_lineal(Menor, Mayor, Numero_elementos, Rejilla)`  
Genera una rejilla lineal truncada a 8 decimales.

### Ej. 6 — `normalizar/2`
`normalizar(Distribucion_sin_normalizar, Distribucion)`  
Convierte una lista de reales a una distribución que suma 1.

### Ej. 7 — `divergencia_kl/3`
`divergencia_kl(D1, D2, KL)`  
Calcula la divergencia KL (con checks: distribuciones, ceros, etc.).

### Ej. 8 — `producto_kronecker/3`
`producto_kronecker(Matriz_A, Matriz_B, Matriz_bloques)`  
Devuelve una **matriz de bloques** (lista de matrices), producto de Kronecker.

### Ej. 9 — k-NN
Pipeline completo:

- `distancia_euclidea/3`
- `calcular_distancias/3`
- `predecir_etiquetas/4`
- `predecir_etiqueta/4`
- `calcular_K_etiquetas_mas_relevantes/4`
- `calcular_etiqueta_mas_relevante/2`
- `k_vecinos_proximos/5`
- `clasifica_patrones/4`
- `clasifica_iris/2`

Ejemplo (Iris):
```prolog
?- clasifica_iris(7, Tasa).
Tasa = 96.0.
```
*(el valor exacto depende de los CSV y del entorno)*

### Ej. 10 — Gráficos / fractales
- `line/0` abre una ventana y dibuja un fractal simple con XPCE.
- `main/0` genera `koch_snowflake.svg`.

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
