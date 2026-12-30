{Escribir un programa que:
a. Implementar un modulo que almacene informacion de socios de un club en un arbol binario de busqueda. De cada socio se debe almacenar numero de socio, 
nombre y edad (entre 12 y 100). La carga finaliza con el numero de socio 0 y el arbol debe quedar ordenado por numero de socio. La informacion de cada socio debe generarse
aleatoriamente.
b. Una vez generado el arbol, realice modulos independientes que reciban el arbol como parametro para:
    1. Informar los datos de los socios en orden creciente.
    2. Informar los datos de los socios en orden decreciente.
    3. Informar el número de socio con mayor edad. Debe invocar a un módulo recursivo que retorne dicho valor.
    
    
    iv. Aumentar en 1 la edad de los socios con edad impar e informar la cantidad de socios que se les aumento la edad.
    vi. Leer un nombre e informar si existe o no existe un socio con ese nombre. Debe invocar a un módulo recursivo que reciba el nombre leído y retorne 
		verdadero o falso.
    vii. Informar la cantidad de socios. Debe invocar a un módulo recursivo que retorne dicha cantidad.
    viii. Informar el promedio de edad de los socios. Debe invocar a un módulo recursivo que retorne el promedio de las edades de los socios.}

Program ImperativoClase3;

type 
rangoEdad = 12..100;
cadena15 = string [15];
socio = record
	numero: integer;
	nombre: cadena15;
	edad: rangoEdad;
end;

arbol = ^nodoArbol;
nodoArbol = record
	dato: socio;
	HI: arbol;
	HD: arbol;
end;
     
{ Implementar un modulo que almacene informacion de socios de un club en un arbol binario de busqueda. De cada socio se debe almacenar numero de socio, 
nombre y edad. La carga finaliza con el numero de socio 0 y el arbol debe quedar ordenado por numero de socio. La informacion de cada socio debe generarse
aleatoriamente. }

Procedure CargarSocio (var s: socio);									// A) 
var
vNombres:array [0..9] of string= ('Ana', 'Jose', 'Luis', 'Ema', 'Ariel', 'Pedro', 'Lena', 'Lisa', 'Martin', 'Lola'); 
begin
s.numero:= random (51) * 100;
	If (s.numero <> 0) then begin
		s.nombre:= vNombres[random(10)];
		s.edad:= 12 + random (79);
	end;
end;  

Procedure InsertarElemento (var a: arbol; s: socio);					// A) 
Begin
	if (a = nil) then begin
		new(a);
		a^.dato:= s; 
		a^.HI:= nil; 
		a^.HD:= nil;
	end
    else if (s.numero < a^.dato.numero) then 							//Este if ordena por valor, es decir, llama recursivamente a InsertarElem con la 
    //direccion al nodo correcta ya sea mayor o menor y cuando llega a un nodo vacio lo inserta ahi e inicializa sus hijos en nil
			InsertarElemento(a^.HI, s)
		else
			InsertarElemento(a^.HD, s); 								// Los iguales van a la derecha
end;

procedure GenerarArbol (var a: arbol); 									// A) Carga arbol de manera random
var
unSocio: socio;  
Begin
writeln ('----- Ingreso de socios y armado del arbol ----->');
a:= nil;
CargarSocio (unSocio);     												//leer el registro
while (unSocio.numero <> 0)do begin
   InsertarElemento (a, unSocio);										//insertar en el arbol recursivamente
   CargarSocio (unSocio);												//leer de nuevo el registro
end;
writeln ('//////////////////////////////////////////////////////////');
end;


  
procedure InformarDatosSociosOrdenCreciente (a: arbol);                 // Creciente B-1
begin
	if (a <> nil) then begin 																		// si no llego a un nodo vacio (caso base de la recursion)
		InformarDatosSociosOrdenCreciente (a^.HI);													// bajo al hijo izq y llamo
		writeln ('Numero: ', a^.dato.numero, ' Nombre: ', a^.dato.nombre, ' Edad: ', a^.dato.edad); // bajo hasta el ultimo de la izquierda e imprimo
		InformarDatosSociosOrdenCreciente (a^.HD);													// llamo a analizar el nodo de la derecha 
	end;		
end;  //en resumen este modulo siempre baja por la izquierda hasta que haya uno vacio, ahi imprime el que no tiene hijos, imprime el nodo principal y llama a
// la derecha, en ese llamado a la derecha busca bajar a la izquierda lo mas que pueda, si no hay otros a la izquierda imprime el mas de la izquierda que 
// haya llegado (el mas menor), imprime el nodo central y llama a la recursividad con el hijo de la derecha para seguir bajando o imprimir.

procedure InformarSociosOrdenCreciente (a: arbol);                      // cascara B-1
Begin
	writeln ('----- Socios en orden CRECIENTE por numero de socio ----->');
	InformarDatosSociosOrdenCreciente (a);
	writeln ('//////////////////////////////////////////////////////////');
end;



procedure InformarDatosSociosOrdenDecreciente (a: arbol);                 // Decreciente B-2
  begin
    if (a <> nil) then begin 
		InformarDatosSociosOrdenDecreciente (a^.HD);
		writeln ('Numero: ', a^.dato.numero, ' Nombre: ', a^.dato.nombre, ' Edad: ', a^.dato.edad);
		InformarDatosSociosOrdenDecreciente (a^.HI);
	end;		
  end;

procedure InformarSociosOrdenDecreciente (a: arbol);                      // cascara B-2 
Begin
	writeln ('----- Socios en orden DECRECIENTE por numero de socio ----->');
	InformarDatosSociosOrdenDecreciente (a);
	writeln ('//////////////////////////////////////////////////////////');
end;


 

procedure actualizarMaximo(var maxValor,maxElem : integer; nuevoValor, nuevoElem : integer);  // el modulo que actualiza los maximos esta aparte para 
begin																				  		  // mas legibilidad y practicidad
	if (nuevoValor >= maxValor) then begin
		maxValor := nuevoValor;
		maxElem := nuevoElem;
	end;
end;

procedure NumeroMasEdad (a: arbol; var maxEdad: integer; var maxNum: integer); // busco un maximo empezando desde la raiz y llamando a cada nodo porque 
begin																		   // el arbol esta ordenado por nro de socio, no por edad. Por lo qyue tengo que hacer una busqueda completa
	if (a <> nil) then begin
		actualizarMaximo(maxEdad,maxNum,a^.dato.edad,a^.dato.numero);
		numeroMasEdad(a^.hi, maxEdad,maxNum);
		numeroMasEdad(a^.hd, maxEdad,maxNum);
	end; 
end;
	
	
procedure InformarNumeroSocioConMasEdad (a: arbol);
var
maxEdad, maxNum: integer;
begin
writeln ('----- Informar Numero Socio Con Mas Edad ----->');
maxEdad := -1;
NumeroMasEdad (a, maxEdad, maxNum);										// RECURSIVIDAD en otro modulo, en este declaro las variables que retorna la recu
	if (maxEdad = -1) then 												// e invoco la recursividad, ademas imprimo
		writeln ('Arbol sin elementos')
	else begin
         writeln ('Numero de socio con mas edad: ', maxNum, ' con una edad de ',maxEdad, ' anios.');
		 end;
  writeln ('//////////////////////////////////////////////////////////');
end;


{
procedure AumentarEdadNumeroImpar (a: arbol);
/--- Aumentar en 1 la edad de los socios con edad impar e informar la cantidad de socios que se les aumento la edad.
  
  function AumentarEdad (a: arbol): integer;
  var resto: integer;
  begin
     if (a = nil) 
     then AumentarEdad:= 0
     else begin
            resto:= a^.dato.edad mod 2;
            if (resto = 1) then a^.dato.edad:= a^.dato.edad + 1;
            AumentarEdad:= resto + AumentarEdad (a^.HI) + AumentarEdad (a^.HD);
          end;  
  end;

begin
  writeln;
  writeln ('----- Cantidad de socios con edad aumentada ----->');
  writeln;
  writeln ('Cantidad: ', AumentarEdad (a));
  writeln;
  writeln;
  writeln ('//////////////////////////////////////////////////////////');
  writeln;
end;
}


var
a: arbol; 
Begin
  randomize;
  GenerarArbol (a);
  InformarSociosOrdenCreciente (a);
  InformarSociosOrdenDecreciente (a);
  InformarNumeroSocioConMasEdad (a);
  //AumentarEdadNumeroImpar (a);
  { InformarExistenciaNombreSocio (a); COMPLETAR
    InformarCantidadSocios (a); COMPLETAR
    InformarPromedioDeEdad (a); COMPLETAR
  }   
End.



