// La consigna pide explicitamente "retornar" la cantidad de productos por codigo de fabricante por lo que debo:
// hacer una lista nueva, un registro nuevo (cod de prod y cant), agregar Adelante
// en este codigo solo imprimo al salir del corte de control
program final_9;
type

producto = record
	codProd: integer;
	precio: real;
	cantidad: integer;
	codFabricante: integer;
end;

listaS = ^nodoS;
listaC = ^nodoC;

nodoS = record
	dato: producto;
	sig: listaS;
end;

nodoC = record
	dato: producto;
	sig: listaC;
end;

procedure cargarlistastock (var lS: listaS); // se dispone
procedure recibirlistacompra (var lC: listaC); // se dispone

procedure actualizo (lS: listaS, d: producto; var aumento: integer);
var
begin
	while (lS <> nil) and (lS^.dato.codProd <> d.codProd) do begin
		lS:= lS^.sig;
	end;
	if (lS^.dato.precio < d.precio) then
		aumento:= aumento + 1;
	lS^.dato.cantidad:= lS^.dato.cantidad + d.cantidad;
	lS^.dato.precio:= d.precio;
end;

procedure actualizarLista (lS: listaS; lC: listaC; var x: real);
var
cont: integer;
act: integer;
total: integer;
aumento: integer;
begin
total:= 0;
aumento:= 0;
	while (lC <> nil) do begin
		cont:= 0;
		act:= lC^.dato.codFabricante;
		while (lC <> nil) and (lC^.dato.codFabricante = act) do begin
			cont:= cont + 1;
			total:= total + 1;
			actualizo(lS,lC^.dato,aumento);
			lC:= lC^.sig;
		end;
		writeln('Este fabricante tiene esta cantidad de productos: ',act, ' - ' ,cont);
	end;
x:= (aumento/total) * 100;
end;

// PP
var
lS: listaS;
lC: listaC;
x: real;
BEGIN
cargarlistastock(lS); //se dispone
recibirlistacompra(lC); //se dispone	
actualizarLista(lS,lC,x);
writeln('El porcentaje de productos que aumentaron fue de: ', x);
END.

