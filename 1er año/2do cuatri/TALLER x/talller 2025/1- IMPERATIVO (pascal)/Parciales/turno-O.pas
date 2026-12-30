
program repaso6;

type

	rango_mes=1..12;
	compra=record
		codigoP:integer;
		codigoC:integer;
		dia:integer;
		mes:integer;
		end;
	
	arbol=^nodo_arbol;
	nodo_arbol=record
		dato:compra;
		HI:arbol;
		HD:arbol;
		end;
		
	vector_compras=array[rango_mes]of arbol;

function buscarNodo(a:arbol;c:integer):arbol;
begin
	if(a=nil)then
		buscarNodo:=nil
	else begin
		if(a^.dato.codigoP=c)then
			buscarNodo:=a
		else begin
			if(c>a^.dato.codigoP)then
				buscarNodo:=buscarNodo(a^.HD,c)
			else
				buscarNodo:=buscarNodo(a^.HI,c);
		end;
	end;
end;
function fueComprado(V:vector_compras;m:integer;c:integer):boolean;
begin
	fueComprado:= (buscarNodo(v[m],c)<>nil);
end;	
	
function max(n1:integer;n2:integer):integer;
begin
	if(n1>n2)then
		max:=n1
	else
		max:=n2;
end;
function contarCompras(a:arbol):integer;
begin
	if(a=nil)then
		contarCompras:=0
	else
		contarCompras:=1+contarCompras(a^.HI)+contarCompras(a^.HD);
end;
function mesMayor(V:vector_compras;pos:integer):integer;
var
	cant:integer;
begin
	if(pos=0)then
		mesMayor:=-1
	else begin
		cant:=contarCompras(V[pos]);
		mesMayor:=max(cant,mesMayor(V,(pos-1)));
	end;
end;

procedure agregarCompra(var a:arbol;c:compra);
begin
	if(a=nil)then begin
		new(a);
		a^.dato:=c;
		a^.HI:=nil;
		a^.HD:=nil;
	end
	else begin
		if(c.codigoP<=a^.dato.codigoP)then
			agregarCompra(a^.HI,c)
		else
			agregarCompra(a^.HD,c);
	end;	
end;
procedure leerCompra(var c:compra);
begin
	c.codigoC:=random(200);
	if(c.codigoC<>0)then begin
		c.codigoP:=random(500);
		c.dia:=random(31)+1;
		c.mes:=random(12)+1;
	end;
end;
procedure cargarVector(var V:vector_compras);
var
	c:compra;
begin
	leerCompra(c);
	while(c.codigoC<>0)do begin
		agregarCompra(V[c.mes],c);
		leerCompra(c);
	end;
end;
procedure inicializarVector(var V:vector_compras);
var
	i:integer;
begin
	for i:=1 to 12 do 
		v[i]:=nil;
end;

var
	V:vector_compras;
	mayor:integer;
	comprado:boolean;
	mes:integer;
	codigoP:integer;
	pos:integer;
BEGIN
	inicializarVector(V);
	cargarVector(V); //a
	pos:=12;
	mayor:=mesMayor(V,pos); //b
	mes:=random(12)+1;
	codigoP:=random(200);
	comprado:=fueComprado(V,mes,codigoP); //c
END.

