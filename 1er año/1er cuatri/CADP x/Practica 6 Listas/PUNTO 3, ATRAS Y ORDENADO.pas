 3. Utilizando el programa del ejercicio 1, realizar los siguientes cambios:

 a. Modificar el módulo armarNodo para que los elementos se guarden en la lista en el orden en que fueron
 ingresados (agregar atrás).
 b. Modificar el módulo armarNodo para que los elementos se guarden en la lista en el orden en que fueron
 ingresados, manteniendo un puntero al último ingresado.


 procedure agregarAlFinal(var L:lista; num:integer);  //TODO agregar recibe la lista donde agregarlo y lo que agrega
 var  

 	nue,act:lista;


 begin 

 	new(aux);   //en 'aux' guardo el nodo a crear
 	aux^.num:=num;
 	aux^.sig:=NIL;

 	if (L = NIL) THEN //si no habia ningun nodo en la lista (L = nil) entonces

 	L:=aux;     //agrego a L (primer nodo) lo que acabo de leer

 	else 

 	act:=L;    //act es una copia de L en la cual voy recorriendo para encontrar el final y poder agregar atras (y para no modificar L)

 		while (act^.sig <> NIL) do begin //MIENTRAS NO LLEGUE AL FINAL DE LA LISTA

 			act:=act^.sig; //AVANZO EN LOS NODOS

 		end;

 		act^.sig:=nue; //ASIGNO EL NODO QUE CREAMOS A LA ULTIMA POSICION DE MI LISTA.

end;





procedure insertarOrdenado(var L:lista; num:integer);
var  

	nue,act,ant:lista;

begin

	new(nue);
	nue^.num:=num;
	nue^.sig:=NIL;

	act:=L; 
	ant:=L;

	while (act <> NIL) AND (act^.num < nue^.num) do begin

		ant:=act;

		act:=act^.sig;

	end;

	if (act = ant) then 

		L:=nue; //EL NODO CREADO IRA INSERTADO AL PRINCIPIO DE LA LISTA.

	else 

		ant^.sig:=nue; //EL NODO CREADO VA A IR INSERTADO EN UNA POSICION QUE NO ES LA PRIMERA.


	nue^.sig:=act; //PARA NO PERDER LA INFORMACION DE LA LISTA Y MANTENERLA ACTUALIZADA LE ASIGNAMOS AL NODO CREADO EL PUNTERO ACT.

end;



