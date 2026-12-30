// V2: 

program parcialProductosXRubro;

type
    producto = record
        cod: integer;
        rubro: string;
        stock: integer;
    end;

    rubro = record
        nombre: string;
        cant: integer;
        stockTotal: integer;
    end;

    lista = ^nodo;

    nodo = record
        dato: rubro;
        sig: lista;
    end;

procedure leerProducto(var p: producto);
begin
    readln(p.cod);
    if(p.cod<>-1)then begin
        readln(p.rubro);
        readln(p.stock);
    end;
end;

procedure agregarAdelante(var l: lista; r: rubro);
var
    nue: lista;
begin
    new(nue);
    nue^.dato:= r;
    nue^.sig:= l;
    l:= nue;
end;

procedure procesar(var l: lista);
var
    r:rubro;
    p:producto;
    rubroAct: string;
begin
    leerProducto(p);
    while(p.cod<>-1)then
    begin
        rubroAct:= p.rubro;
        r.cant:= 0;
        r.stockTotal:= 0;
        while((p.cod<>-1) and (p.rubro = rubroAct))do begin
            if(p.stock<>0)then begin
                r.cant:= r.cant+1;
                r.stockTotal= r.stockTotal + p.stock;
            end;
            leerProducto(p); // SIEMPRE LEER DENTRO DEL CORTE DE CONTROL
        end;
        r.nombre:= rubroAct;
        agregarAdelante(l,r);
    end;
end;
var
    l: lista;
begin
    l:= nil;
    procesar(l);
end.
