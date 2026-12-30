// FINAL MAYO 2025

program final2;
type

productoComprado = record
	codigoProductoComprado: integer;
	precio: real;
	cantidad: integer;
	codigoFabricante: integer;
end;

lista2 = ^nodo2;
nodo2 = record
	dato: productoComprado;
	sig: lista2;
end;

productoQueVendo = record		    // se dispone
	codigoProductoVendo: integer;
	precioVenta: real;
	stock: integer;
	codigoFabricante: integer;
end;

lista1 = ^nodo1;              	    // se dispone
nodo1 = record
	dato: productoQueVendo;
	sig: lista1;
end;

procedure modificarPrecioyStock (l: lista1; d: productoComprado; var aumento: integer);
begin
	while (l <> nil) do begin
		if (l^.dato.codigoProductoVendo = d.codigoProductoComprado) then begin
			l^.dato.stock:= l^.dato.stock + d.cantidad;
			if (l^.dato.precioVenta < d.precio) then
				aumento:= aumento + 1;
			l^.dato.precioVenta:= d.precio; 
		end;
		l:= l^.sig;
	end;
end;

procedure cargarL1 (var l1: lista1); // se dispone
begin
end;

procedure procesoL2 (var l1: lista1; l2: lista2);
var
actual, cont, aumento, total: integer;
begin
total:= 0;
aumento:= 0;
	while (l2 <> nil) do begin
	actual:= l2^.dato.codigoFabricante;
	cont:= 0;
		while (l2 <> nil) and (l2^.dato.codigoFabricante = actual) do begin
			modificarPrecioyStock(l1,l2^.dato,aumento);
			cont:= cont + 1;
			total:= total + 1;
			l2:= l2^.sig;
		end;
	writeln('La cantidad de productos comprados a este fabricante es de: ', cont);
	end;
writeln('El porcentaje de productos que aumentaron de precio es de: ', ((aumento * 100) / total))
end;

// PP
var
l1: lista1;
l2: lista2;
BEGIN
l1:= nil;
cargarL1(l1);  					    // se dispone
l2:= nil;  // ordenada por codigo de fabricante, la recibo del vendedor
procesoL2(l1,l2)
END.

