write_log(S) :- open('error_logs.txt', append, Out), write(Out, S), write(Out, '\n'), close(Out).

/***************
* EJERCICIO 2. sum_pot_prod/4
*
*	ENTRADA:
*		X: Vector de entrada de numeros de valor real.
*		Y: Vector de entrada de numeros de valor real.
*		Potencia: Numero de valor entero, potencia.
*	SALIDA:
*		Resultado: Numero de valor real resultado de la operacion sum_pot_prod. 
*
****************/

/*Función potencia auxiliar para ejercicio 2*/
potencia(_, 0, 1). /* Caso base, cualquier base elevada a exponente 0 es 1 */ 

potencia(Base, Exponente, Resultado):- /*Caso recursivo*/
    Siguiente_exponente is Exponente -1, /*Reducimos Exponente hasta llegar a caso base (Exponente = 0)*/
    potencia(Base, Siguiente_exponente, Resultado_parcial), /*Llamada recursiva*/
    Resultado is Resultado_parcial*Base. /*Operamos con el retorno de la llamada recursiva*/



/*Función "multiplicación = base de la función potencia" auxiliar para ejercicio 2*/
multiplicacion_potencia(X, Y, Exponente, Resultado):-
    Multipicacion is X * Y, /*Aplicamos multiplicación*/
    potencia(Multipicacion, Exponente, Resultado). /*Al resultado le aplicamos la potencia*/


sum_pot_prod([], [], _, 0). /* Caso base, llegamos a última operación del sumatorio*/

sum_pot_prod([X|TailX], [Y|TailY], Potencia, Resultado) :- 
    Potencia < 0,                 /*Checkeo de posibles errores*/
    write_log('ERROR 2.1 Potencia.'),/*Potencia negativa*/
    !, 
    fail;
    length(TailX, L1),
    length(TailY, L2),
    L1 =\= L2,
    write_log('ERROR 2.2 Longitud.'), /*Sumatorio de listas de diferentes longitudes*/
    !, 
    fail;

    multiplicacion_potencia(X, Y, Potencia, Resultado_head),/*Aplicamos operación en la iteración del sumatorio que nos encontramos*/
    sum_pot_prod(TailX, TailY, Potencia, Resultado_tail),  /*LLamada recursiva*/
    Resultado is Resultado_head + Resultado_tail, /*Operamos con resultado llamada recursiva y operación de la actual iteración*/
    !. 

/***************
* EJERCICIO 3. segundo_penultimo/3
*
*       ENTRADA:
*               L: Lista de entrada de numeros de valor real.
*       SALIDA:
*               X : Numero de valor real. Segundo elemento.
*		        Y : Numero de valor real. Penultimo elemento.
*
****************/



					
/*segundo_penultimo(L, X, Y) :- write_log('Error. Este ejercicio no esta implementado todavia.'), !, fail.*/
segundo([C1, C2|R], C2).

segundo([_|[]], _):-write_log('ERROR  3.1 Longitud'),
    false.

segundo([], _):-write_log('ERROR  3.1 Longitud'),
    false.

penultimo(L, Y):- 
    reverse(L, Reverse_L),
    segundo(Reverse_L, Y).

segundo_penultimo(L, X, Y) :-
    segundo(L, X), 
    penultimo(L, Y),
    !.


        

/***************
* EJERCICIO 4. sublista/5
*
*       ENTRADA:
*		L: Lista de entrada de cadenas de texto.
*		Menor: Numero de valor entero, indice inferior.
*		Mayor: Numero de valor entero, indice superior.
*		E: Elemento, cadena de texto.
*       SALIDA:
*		Sublista: Sublista de salida de cadenas de texto.
*
****************/
/*length([],0).

length([L|TailL], Longitud):- 
    length(TailL, LongitudTail),
    Longitud is Longitud_Tail + 1.*/

construccion_lista_aux(L, 0, Sublista, Sublista):-!.

construccion_lista_aux([Cabeza |Cola], Mayor, Lista_accum, Res):-
    Mayor_nuevo is Mayor-1,
    append(Lista_accum, [Cabeza], Lista_accum_nueva),
    construccion_lista_aux(Cola, Mayor_nuevo, Lista_accum_nueva, Res).

construccion_sublista(L, 1, Mayor, Sublista):-
    write_log('hola'),
    construccion_lista_aux(L, Mayor, [], Sublista).

contruccion_sublista([Cabeza|Cola], Menor, Mayor, Sublista):-
    Mayor =< Menor, 
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    length(L,Longitud),
    Mayor > Longitud, 
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    Menor < 1,
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    Menor_nuevo is Menor-1,
    Mayor_nuevo is Mayor-1,
    construccion_sublista(Cola, Menor_nuevo, Mayor_nuevo, Sublista),
    !.

   
sublista(L, Menor, Mayor, E, Sublista):-
    Menor < 1,
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    Mayor =< Menor, 
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    length(L,Longitud),
    Mayor > Longitud, 
    write_log('ERROR 4.2 Indices.'),
    !, 
    fail;
    construccion_sublista(L, Menor, Mayor, Sublista),
    member(E, Sublista),
    !;
    write_log('ERROR 4.1 Elemento.'),
    !, 
    fail;
    !.
/***************
* EJERCICIO 5. espacio_lineal/4
*
*       ENTRADA:
*               Menor: Numero de valor entero, valor inferior del intervalo.
*               Mayor: Numero de valor entero, valor superior del intervalo.
*               Numero_elementos: Numero de valor entero, numero de valores de la rejilla.
*       SALIDA:
*               Rejilla: Vector de numeros de valor real resultante con la rejilla.
*
****************/
% truncar numeros positivos
truncar(Numero, Decimales, Resultado):- Numero >= 0, Resultado is floor(10^Decimales*Numero)/10^Decimales, !.
% truncar numeros negativos
truncar(Numero, Decimales, Resultado):- Numero <0, Resultado is ceil(10^Decimales*Numero)/10^Decimales, !.

% caso base cuando el menor es mas grande que el mayor, la lista es vacía
range(Menor, Mayor, Incremento, []):-
    Menor > Mayor, 
    !.

range(Menor, Mayor, Incremento, [Resultado|Lista]):-
    Menor =< Mayor,
    truncar(Menor, 8, Resultado),
    Menor_nuevo is Menor + Incremento, % incremento el menor
    range(Menor_nuevo, Mayor, Incremento, Lista).

espacio_lineal(Menor, Mayor, Numero_elementos, Rejilla) :- 
    Numero_elementos < 2, % si el numero de elementos es menor que 0 no se puede calcular
    write_log('ERROR 5.2 Numero de elementos.'),
    !,
    fail;
    write_log('ERROR 5.1 Indices.'), % si el menor es mayor que el mayor no se puede calcular
    !,
    fail;
    Menor =< Mayor,
    Numero_elementos > 0,
    Diferencia is Mayor - Menor,
    Incremento is Diferencia / (Numero_elementos - 1), % calculamos el incremento 
    range(Menor, Mayor, Incremento , Rejilla),
    !.

/***************
* EJERCICIO 6. normalizar/2
*
*       ENTRADA:
*		Distribucion_sin_normalizar: Vector de numeros reales de entrada. Distribucion sin normalizar.
*       SALIDA:
*		Distribucion: Vector de numeros reales de salida. Distribucion normalizada.
*
****************/
 normalizada([],Sum,[]). % caso base cuando la lista es vacía
 normalizada([Head1|Rest1], Sum, [Head2|Rest2]):-
    Head1 < 0,  % si el valor es negativo no se puede normalizar
    write_log('ERROR 6.1 Negativos.'),
    !,
    fail;
    Head2 is Head1/Sum,
    normalizada(Rest1, Sum, Rest2).
 
 normalizar(Distribucion_sin_normalizar, Distribucion) :- 
    sum_list(Distribucion_sin_normalizar, Suma), % calculamos la suma de los valores de la lista
    normalizada(Distribucion_sin_normalizar, Suma, Distribucion),
    !.

/***************
* EJERCICIO 7. divergencia_kl/3
*
*       ENTRADA:
*		D1: Vector de numeros de valor real. Distribucion.
*		D2: Vector de numeros de valor real. Distribucion.
*       SALIDA:
*		KL: Numero de valor real. Divergencia KL.
*
****************/
divergencia_kl_aux([],[],0). % caso base cuando las listas son vacías

divergencia_kl_aux([Head1|Rest1], [Head2|Rest2], KL):-
    Head3 is Head1 * log(Head1/Head2), % calculamos el valor de la divergencia
    divergencia_kl_aux(Rest1, Rest2, KL_nuevo),
    KL is KL_nuevo + Head3. % sumamos el valor de la divergencia


divergencia_kl(D1, D2, KL) :- 
    sum_list(D1, Suma1), % calculamos la suma de los valores de la lista
    Suma1 =\= 1, % si la suma de los valores de la lista no es 1 no se puede calcular
    write_log('ERROR 7.2. Divergencia KL definida solo para distribuciones.'),
    !,
    fail;
    sum_list(D2, Suma2), % calculamos la suma de los valores de la lista
    Suma2 =\= 1, % si la suma de los valores de la lista no es 1 no se puede calcular
    write_log('ERROR 7.2. Divergencia KL definida solo para distribuciones.'),
    !,
    fail;
    member(0.0, D1), % si hay algun valor 0 en la lista no se puede calcular
    write_log('ERROR 7.1. Divergencia KL no definida.'),
    !,
    fail;
    member(0.0, D2), % si hay algun valor 0 en la lista no se puede calcular
    write_log('ERROR 7.1. Divergencia KL no definida.'),
    !,
    fail;
    divergencia_kl_aux(D1, D2, KL),
    KL =:= 0,
    print('Las distribuciones son iguales, la divergencia KL es 0.'),!; % si la divergencia es 0 las distribuciones son iguales
    divergencia_kl_aux(D1, D2, KL),
    KL > 1.0,
    print('Distribuciones muy diferentes tienen alta divergencia KL.'), !;
    divergencia_kl_aux(D1, D2, KL),
    !.

/***************
* EJERCICIO 8. producto_kronecker/3
*
*       ENTRADA:
*		Matriz_A: Matriz de numeros de valor real.
*		Matriz_B: Matriz de numeros de valor real.
*       SALIDA:
*		Matriz_bloques: Matriz de bloques (matriz de matrices) de numeros reales.
*
****************/
obtener_fila(_, [], Fila_resultado_aux, Fila_resultado_aux).
obtener_fila(Elemento, [Fila_head | Fila_tail], Fila_resultado_aux, Fila_resultado):-
    Elemento_resultado is Fila_head * Elemento,
    append(Fila_resultado_aux, [Elemento_resultado], Fila_nueva_resultado_aux),
    obtener_fila(Elemento, Fila_tail, Fila_nueva_resultado_aux, Fila_resultado),
    !.


elemento_por_matriz(_, [], Matriz_resultado_aux, Matriz_resultado_aux).

elemento_por_matriz(Elemento, [Matriz_B_head | Matriz_B_tail], Matriz_resultado_aux, Matriz_resultado):-
    Elemento < 0,
    write_log('ERROR 8.1. Elemento menor que cero.'),
    !, 
    fail;
    obtener_fila(Elemento, Matriz_B_head, [], Fila_resultado),
    append(Matriz_resultado_aux, [Fila_resultado], Matriz_nueva_resultado_aux),
    elemento_por_matriz(Elemento, Matriz_B_tail, Matriz_nueva_resultado_aux, Matriz_resultado),
    !.

fila_por_matriz([], _, Matrices_resultado_aux, Matrices_resultado_aux).
fila_por_matriz([Fila_head | Fila_tail], Matriz_B, Matrices_resultado_aux, Matrices_resultado):-
    elemento_por_matriz(Fila_head, Matriz_B, [], Matriz_resultado),
    append(Matrices_resultado_aux, [Matriz_resultado], Matrices_resultado_nueva_aux),
    fila_por_matriz(Fila_tail, Matriz_B, Matrices_resultado_nueva_aux, Matrices_resultado),
    !.

matriz_por_matriz([], _, Matrices_resultado_aux, Matrices_resultado_aux).
matriz_por_matriz([Matriz_head | Matriz_tail], Matriz_B, Matrices_resultado_aux, Matrices_resultado):-
    fila_por_matriz(Matriz_head, Matriz_B, [], Matriz_resultado),
    append(Matrices_resultado_aux, [Matriz_resultado], Matrices_resultado_nueva_aux),
    matriz_por_matriz(Matriz_tail, Matriz_B, Matrices_resultado_nueva_aux, Matrices_resultado),
    !.

producto_kronecker(Matriz_A, Matriz_B, Matriz_bloques) :- 
    matriz_por_matriz(Matriz_A, Matriz_B, [], Matriz_bloques).

/***************
* EJERCICIO 9a. distancia_euclidea/3
*
*       ENTRADA:
*               X1: Vector de numeros de valor real. 
*               X2: Vector de numeros de valor real.
*       SALIDA:
*               D: Numero de valor real. Distancia euclidea.
*
****************/
cuadrado_resta(X,Y,Resultado) :- /*Función que sirve para aplicar la operación (X - Y)^2*/
    Resta is X - Y,
    potencia(Resta, 2, Resultado). 

distancia_euclidea_recursiva([], [], 0). /*Caso base llamada recursiva, hemos llegado al última operación del sumatorio*/

distancia_euclidea_recursiva([X1Head|X1Tail], [X2Head|X2Tail], D) :-
    length(X1Tail, L1),
    length(X2Tail, L2),
    L1 =\= L2,
    write_log('ERROR 9.1 Longitud.'), /*Checkeo mismas longitudes*/
    !, 
    fail; 
    distancia_euclidea_recursiva(X1Tail, X2Tail, ResultadoTail), /*Llamada recursiva*/
    cuadrado_resta(X1Head, X2Head, ResultadoHead),/*(Xi - Yi)^2*/
    D is ResultadoHead + ResultadoTail,/*Operamos con retorno llamada recursiva*/
    !.


distancia_euclidea(X1, X2, D) :- 
    distancia_euclidea_recursiva(X1, X2, Sumatorio), /*Utilizamos función auxiliar de ayuda para hacerlo más sencillo*/
    D is sqrt(Sumatorio). /*Sobre el resultado de la función aux aplicamos raíz cuadrada, ya que nos retorna el sumatorio sin aplicar la raíz cuadrada*/


/***************
* EJERCICIO 9b. calcular_distancias/3
*
*       ENTRADA:
*               X_entrenamiento: Matriz de numeros de valor real donde cada fila es una instancia representada por un vector.
*               X_test: Matriz de numeros de valor real donde cada fila es una instancia representada por un vector. Instancias sin etiquetar.
*       SALIDA:
*               Matriz_resultados: Matriz de numeros de valor real donde cada fila es un vector con la distancia de un punto de test al conjunto de entrenamiento X_entrenamiento.
*
****************/
distancias_euclideas(_, [], Accum, Accum).
distancias_euclideas(Parametro, [Head|Tail], Accum, Resultado):- /*Aplicamos distancias entre un punto del conjunto X_entrenamiento y todos los puntos del test*/ 
    distancia_euclidea(Parametro, Head, Distancias),/*Aplicamos distancia entre un punto del conjunto X_entrenamiento y un punto del test*/
    append(Accum, [Distancias], Accum_nuevo), /*Lista auxiliar para ir metiendo los resultados recursivamente*/
    distancias_euclideas(Parametro, Tail, Accum_nuevo, Resultado). /*LLamada recursiva*/


calcular_distancias_aux(_, [], Accum, Accum). /*Caso base, ya hemos evaluado todos los puntos del conjunto X_entrenamiento*/
calcular_distancias_aux(Entrenamiento, [Head_test | Tail_test], Accum, Matriz_resultados):- /*Función auxiliar recursiva para calcular distancia entre cada punto del conjunto X_entrenamiento y todos los puntos del test*/ 
    distancias_euclideas(Head_test, Entrenamiento, [], Lista_Resultados),
    append(Accum, [Lista_Resultados], Accum_nuevo), /*Matriz auxiliar para meter resultados de forma recursiva*/
    calcular_distancias_aux(Entrenamiento, Tail_test, Accum_nuevo, Matriz_resultados),/*LLamada recursiva*/
    !.

calcular_distancias(X_entrenamiento, X_test, Matriz_resultados) :- calcular_distancias_aux(X_entrenamiento, X_test, [], Matriz_resultados).

/***************
* EJERCICIO 9c. predecir_etiquetas/4
*
*       ENTRADA:
*               Y_entrenamiento: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_entrenamiento.
*               K: Numero de valor entero.
*               Matriz_resultados: Matriz de numeros de valor real donde cada fila es un vector con la distancia de un punto de test al conjunto de entrenamiento X_entrenamiento.
*       SALIDA:
*               Y_test: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_test.
*
****************/
predecir_etiquetas_aux(_, _, [], Accum,  Accum). /*Caso base, ya hemos evaluado todos los vec_distancias, las etiquetas acumuladas hasta el momento es el resultado*/
predecir_etiquetas_aux(Y_entrenamiento, K, [Matriz_head| Matriz_Tail], Accum, Y_test):-
    predecir_etiqueta(Y_entrenamiento, K, Matriz_head, Etiqueta),/*Obtenemos la etiqueta más relevante para el vec_distancias que estamos evaluando*/
    append(Accum, [Etiqueta], Accum_nuevo),/*Añadimos a la matriz auxiliar, la etiqueta más relevante del vec_distancias evaluado*/
    predecir_etiquetas_aux(Y_entrenamiento, K, Matriz_Tail, Accum_nuevo, Y_test),/*LLamada recursiva*/
    !.


predecir_etiquetas(Y_entrenamiento, K, Matriz_resultados, Y_test) :- predecir_etiquetas_aux(Y_entrenamiento, K, Matriz_resultados, [], Y_test).

/***************
* EJERCICIO 9d. predecir_etiqueta/4
*
*       ENTRADA:
*               Y_entrenamiento: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_entrenamiento.
*               K: Numero de valor entero.
*               Vec_distancias: Vector de valores reales correspondiente a una fila de Matriz_resultados.
*       SALIDA:
*               Etiqueta: Elemento de valor alfanumerico.
*
****************/
predecir_etiqueta(Y_entrenamiento, K, Vec_distancias, Etiqueta) :- 
    calcular_K_etiquetas_mas_relevantes(Y_entrenamiento, K, Vec_distancias, K_etiquetas), /*Calculamos las k etiquetas con menor distancia*/
    calcular_etiqueta_mas_relevante(K_etiquetas, Etiqueta). /*De aquellas K_etiquetas vemos cual se repite más veces*/

/***************
* EJERCICIO 9e. calcular_K_etiquetas_mas_relevantes/4
*
*       ENTRADA:
*               Y_entrenamiento: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_entrenamiento.
*               K: Numero de valor entero.
*               Vec_distancias: Vector de valores reales correspondiente a una fila de Matriz_resultados.
*       SALIDA:
*		K_etiquetas: Vector de valores alfanumericos de una distribucion categorica.
*
****************/
remover( _, [], []).    /*Predicado para remover elemento de una lista*/
remover( R, [R|T], T2) :- remover( R, T, T2). 
remover( R, [H|T], [H|T2]) :- H \= R, remover( R, T, T2). /*Si es el elemento a borrar, quitamos la cabeza de la lista*/

pushFront(Item, List, [Item|List]). /*Para meter elemento al principio de una lista, no nos vale con append*/

combinar_dos_listas([], [], Resultado, Resultado). /*Caso base, ya hemos metido todas las posibles tuplas*/

combinar_dos_listas([Head_entrenamiento|Tail_entrenamiento], [Head_distancias|Tail_distancias], Accum, Resultado):- /*Predicado para convertir el vec_distancias con sus etiquetas correspondientes*/
    append(Accum, [[Head_distancias, Head_entrenamiento]], Accum_nuevo),                                           /*en un nueva lista de tuplas con cada etiqueta con su correspondiente distancia*/
    combinar_dos_listas(Tail_entrenamiento, Tail_distancias, Accum_nuevo, Resultado). /*Llamada recursiva*/


obtener_valor_minimo([], Etiqueta_minima, Etiqueta_minima, Distancia_minima, Distancia_minima).
obtener_valor_minimo([[Distancia, Etiqueta]|Tail], Etiqueta_minima, Etiqueta_resultado, Distancia_minima, Distancia_resultado):-
    Distancia_minima > Distancia,
    obtener_valor_minimo(Tail, Etiqueta, Etiqueta_resultado, Distancia, Distancia_resultado),
    !;
    obtener_valor_minimo(Tail, Etiqueta_minima, Etiqueta_resultado, Distancia_minima, Distancia_resultado).


k_etiquetas_mas_relevantes(Lista_combinada, 0, K_etiquetas, K_etiquetas, _ ).
k_etiquetas_mas_relevantes(Lista_combinada, K, Accum, K_etiquetas, Distancia):-
    K_nuevo is K -1,
    Distancia_minima is Distancia + 1,
    obtener_valor_minimo(Lista_combinada, '', Etiqueta_minima, Distancia_minima, Nueva_distancia_minima),
    remover([Nueva_distancia_minima, Etiqueta_minima], Lista_combinada, Nueva_lista_combinada),
    pushFront(Etiqueta_minima, Accum, Accum_nuevo),
    k_etiquetas_mas_relevantes(Nueva_lista_combinada, K_nuevo, Accum_nuevo, K_etiquetas, Distancia_minima),
    !.



calcular_K_etiquetas_mas_relevantes(Y_entrenamiento, 0, Vec_distancias, []).
calcular_K_etiquetas_mas_relevantes(Y_entrenamiento, K, Vec_distancias, K_etiquetas) :-
    combinar_dos_listas(Y_entrenamiento, Vec_distancias, [], Lista_combinada),
    obtener_etiqueta_mas_relevante(Lista_combinada, '', Etiqueta_maxima, 0, Distancia_maxima),
    k_etiquetas_mas_relevantes(Lista_combinada, K, [], K_etiquetas, Distancia_maxima).
    


/***************
* EJERCICIO 9f. calcular_etiqueta_mas_relevante/2
*
*       ENTRADA:
*               K_etiquetas: Vector de valores alfanumericos de una distribucion categorica.
*       SALIDA:
*               Etiqueta: Elemento de valor alfanumerico.
*
****************/
incrementar_etiqueta(_, [], Incrementado, Incrementado, Acumulado, Acumulado). /*Caso base, hemos vsistado ya toda la lista*/




incrementar_etiqueta(Etiqueta1, [[Veces, Etiqueta2]|Tail], Incrementado, Incrementado_resultado, Acumulado, Resultado):- /*función que incrementa contador de una etiqueta en caso de que esté en la lista*/
    Etiqueta1 \= Etiqueta2,
    incrementar_etiqueta(Etiqueta1, Tail, Incrementado, Incrementado_resultado, [[Veces, Etiqueta2]| Acumulado], Resultado), 
    !;
    Veces_incrementado is Veces + 1,
    Nuevo_incrementado is 1, /*booleano para indicar que es incrementada*/
    incrementar_etiqueta(Etiqueta1, Tail, Nuevo_incrementado, Incrementado_resultado,[[Veces_incrementado, Etiqueta1]| Acumulado], Resultado).


calcular_contadores_aux([], Resultado, Resultado).
calcular_contadores_aux([Etiqueta|Tail], Accum, Resultado):- /*Evaluamos 2 posibles casos:*/
    incrementar_etiqueta(Etiqueta, Accum, 0, Incrementado, [], Accum_nuevo), /*Etiqueta ya vista antes, en este caso llamamos al predicado incrementar para que incrementar el contador de la tupla en la lista*/
    Incrementado =:= 1, /*Variable para evaluar si ha sido incrementado, es decir, si ya ha sido antes vista la etiqueta, si valor = '1' es que sí, si valor = '0' es que no*/
    calcular_contadores_aux(Tail, Accum_nuevo, Resultado),
    !;
    append(Accum, [[1, Etiqueta]], Accum_nuevo), /*Etiqueta no vista antes, metemos nueva tupla con contador = 1, en la nueva lista auxiliar*/
    calcular_contadores_aux(Tail, Accum_nuevo, Resultado).





calcular_contadores(Etiquetas, Contadores_etiquetas):- /*Función para convertir una lista de Etiquetas a otra de lista de tuplas con cada etiqueta distinta y veces que aparece en la lista original*/
    calcular_contadores_aux(Etiquetas, [], Contadores_etiquetas), /*Llamamos a función aux*/
    !.

obtener_etiqueta_mas_relevante([], Etiqueta_maxima, Etiqueta_maxima, Valor_maximo, Valor_maximo).
obtener_etiqueta_mas_relevante([[Contador, Etiqueta]|Tail], Etiqueta_maxima, Etiqueta_resultado, Valor_maximo, Valor_resultado):-
    Valor_maximo < Contador, /*Contador mas alto hasta el momento*/
    obtener_etiqueta_mas_relevante(Tail, Etiqueta, Etiqueta_resultado, Contador, Valor_resultado),/*Actualizamos el valor maximo recursivamente*/
    !;
    obtener_etiqueta_mas_relevante(Tail, Etiqueta_maxima, Etiqueta_resultado, Valor_maximo, Valor_resultado). /*else dejamos el Valor maximo como estaba*/



calcular_etiqueta_mas_relevante(K_etiquetas, Etiqueta) :- 
    calcular_contadores(K_etiquetas,Contadores_etiquetas), % Calculamos 1º la lista de contadores para que sea mas fácil de evaluar*/
    obtener_etiqueta_mas_relevante(Contadores_etiquetas, '', Etiqueta, 0, Valor_resultado). /* A partir de esa lista, obtenemos la etiqueta que mas alto tenga el contador*/



/***************
* EJERCICIO 9g. k_vecinos_proximos/5
*
*       ENTRADA:
*		X_entrenamiento: Matriz de numeros de valor real donde cada fila es una instancia representada por un vector.
*		Y_entrenamiento: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_entrenamiento.
*		K: Numero de valor entero.
*		X_test: Matriz de numeros de valor real donde cada fila es una instancia representada por un vector. Instancias sin etiquetar.
*       SALIDA:
*		Y_test: Vector de valores alfanumericos de una distribucion categorica. Cada etiqueta corresponde a una instancia de X_test.
*
****************/
k_vecinos_proximos(X_entrenamiento, Y_entrenamiento, K, X_test, Y_test) :- 
    calcular_distancias(X_entrenamiento, X_test, Matriz_resultados),
    predecir_etiquetas(Y_entrenamiento, K, Matriz_resultados, Y_test).

/***************
* EJERCICIO 9h. clasifica_patrones/4
*
*       ENTRADA:
*		F: Fichero con los patrones a clasificar, disponible en Moodle (iris_patrones.csv).
*		G: Fichero con las etiquetas de los patrones a clasificar, disponible en Moodle (iris_etiquetas.csv).
*		K: Numero de vecinos a considerar (valor entero).
*       SALIDA:
*		tasa_aciertos: Tasa de acierto promediada sobre las iteraciones leave-one-out
*
****************/

llenar_matriz([],_):-!.
llenar_matriz([M|N],[S|O]):-
	M=..L,
        L = [_|S],
        llenar_matriz(N,O).

leer_datos(F,G,M_Instancias,L_Etiquetas) :-
    /**Empiezo leyendo instancias y se convierte en una matriz compatible para KNN**/
    csv_read_file(F, Instancias),
    maplist(assertz,Instancias),
    llenar_matriz(Instancias, M_Instancias),
    /**Luego leo etiquetas que las tengo en una sola fila en un CSV y las pongo como lista para KNN**/
    csv_read_file(G,Etiquetas),
    maplist(assertz,Etiquetas),
    Etiquetas=[Sub1|_],
    Sub1=..Sub2,
    Sub2 = [_|L_Etiquetas],
    !.

incr(X, X1) :-
    X1 is X+1.

% caso base cuando ya no quedan instancias, 150 en total
clasificar_patrones_aux(M_Instancias, L_Etiquetas, K, 150, Num_aciertos_accum, Num_aciertos):-
    Num_aciertos is Num_aciertos_accum, !.

% caso recursivo, ir sumando Num_aciertos_accum y llamando a la funcion con la siguiente instancia
clasificar_patrones_aux(M_Instancias, L_Etiquetas, K, Index, Num_aciertos_accum, Num_aciertos):-
    length(L_Etiquetas, Longitud),
    Index < Longitud, /*Si el indice es menor que el numero de instancias, seguimos*/
    nth0(Index, M_Instancias, Instancia_actual, Resto_instancias),
    nth0(Index, L_Etiquetas, Etiqueta_actual, Resto_etiquetas),
    k_vecinos_proximos(Resto_instancias, Resto_etiquetas,  K, [Instancia_actual], [Prediccion]),
    incr(Index, Index_nuevo),
    (Etiqueta_actual = Prediccion -> 
        Num_aciertos_actual is Num_aciertos_accum + 1,
        clasificar_patrones_aux(M_Instancias, L_Etiquetas, K, Index_nuevo, Num_aciertos_actual, Num_aciertos);
        clasificar_patrones_aux(M_Instancias, L_Etiquetas, K, Index_nuevo, Num_aciertos_accum, Num_aciertos)
    ).



clasifica_patrones(F,G,K,Tasa_aciertos) :- 
    leer_datos(F, G, M_Instancias, L_Etiquetas),
    Index = 0,
    Num_aciertos_accum = 0,
    length(L_Etiquetas, Longitud),
    clasificar_patrones_aux(M_Instancias, L_Etiquetas, K, Index, Num_aciertos_accum, Num_aciertos),
    Tasa_aciertos is Num_aciertos*100/Longitud.

% vemos que según el cambio de K, el tasa aciertos va a cambiando
clasifica_iris(K, Tasa_aciertos) :- clasifica_patrones('iris_patrones.csv','iris_etiquetas.csv',K,Tasa_aciertos).


    

% Ejercicio 10

% line grafic
line :-
    new(D, window('Fractal')),
    send(D, size, size(800, 600)),
    drawLine(D, 400, 500, 0, 9),
    send(D, open).
drawLine(_D, _X, _Y, _Angle, 0).
drawLine(D, X1, Y1, Angle, Depth) :-
    X2 is X1 + cos(Angle * pi / 180.0) * Depth * 10.0,
    Y2 is Y1 + sin(Angle * pi / 180.0) * Depth * 10.0,
    new(Line, line(X1, Y1, X2, Y2, none)),
    send(D, display, Line),
    A1 is Angle,
    A2 is Angle,
    De is Depth - 1,
    drawLine(D, X2, Y2, A1, De),
    drawLine(D, X2, Y2, A2, De).



% triangulo grafic
triangle(Length, 0):-forward(Length).
triangle(Length, Level) :-
    NewLength is Length / 1.414,
    NewLevel is Level - 1, right(60),
    trigangle(NewLength, NewLevel), left(120),
    trigangle(NewLength, NewLevel), right(60).




% estrella grafic
star(Length, Level):-
    drawStar(Length, Level), left(120),
    drawStar(Length, Level).

drawStar(Length, 0):-forward(Length).
drawStar(Length, Level) :-
    NewLength is Length / 1.414,
    NewLevel is Level - 1, right(60),
    drawStar(NewLength, NewLevel), left(120),
    drawStar(NewLength, NewLevel), right(60).


% snowflake guarda en koch_snowflake.svg
main:-
    write_koch_snowflake('koch_snowflake.svg').

write_koch_snowflake(File):-
    open(File, write, Stream),
    koch_snowflake(Stream, 600, 5),
    close(Stream).

koch_snowflake(Stream, Size, N):-
    format(Stream, "<svg xmlns='http://www.w3.org/2000/svg' width='~d' height='~d'>\n",
           [Size, Size]),
    write(Stream, "<rect width='100%' height='100%' fill='black'/>\n"),
    write(Stream, "<path stroke-width='1' stroke='white' fill='none' d='"),
    Sqrt3_2 = 0.86602540378444,
    Length is Size * Sqrt3_2 * 0.95,
    X0 is (Size - Length)/2,
    Y0 is Size/2 - Length * Sqrt3_2/3,
    X1 is X0 + Length/2,
    Y1 is Y0 + Length * Sqrt3_2,
    X2 is X0 + Length,
    format(Stream, 'M ~g,~g ', [X0, Y0]),
    koch_curve(Stream, X0, Y0, X1, Y1, N),

    write(Stream, "z'/>\n</svg>\n").

koch_curve(Stream, _, _, X1, Y1, 0):-
    !,
    format(Stream, 'L ~g,~g\n', [X1, Y1]).
koch_curve(Stream, X0, Y0, X1, Y1, N):-
    N > 0,
    Sqrt3_2 = 0.86602540378444,
    N1 is N - 1,
    Dx is X1 - X0,
    Dy is Y1 - Y0,
    X2 is X0 + Dx/3,
    Y2 is Y0 + Dy/3,
    X3 is X0 + Dx/2 - Dy * Sqrt3_2/3,
    Y3 is Y0 + Dy/2 + Dx * Sqrt3_2/3,
    X4 is X0 + 2 * Dx/3,
    Y4 is Y0 + 2 * Dy/3,
    koch_curve(Stream, X0, Y0, X2, Y2, N1),
    koch_curve(Stream, X2, Y2, X3, Y3, N1),
    koch_curve(Stream, X3, Y3, X4, Y4, N1),
    koch_curve(Stream, X4, Y4, X1, Y1, N1).
