program Parcial1;
const
	fin = 0;
type
	rangoDia = 1..31;
	rangoMes = 1..12;
	
	fecha = record
		dia: rangoDia;
		mes: rangoMes;
		anio: integer;
    end;
    
    alquiler = record
		patente: integer;
		f: fecha;
		dni: integer;
	    dias: integer;
	end;
	
	unAlquiler = record
		patente: integer;
		f: fecha;
		dias: integer;
    end;
    
    lista = ^nodoLista;
    
    nodoLista = record
		elem: unAlquiler;
		sig: lista;
    end;
    
    cliente = record
		dni: integer;
		alquileres: lista;
    end;
    
    Arbol = ^nodoArbol;
    
    nodoArbol = record
		elem: cliente;
		hi: Arbol;
		hd: Arbol;
    end;
		
	{Lista punto B}
	
	AlquilerLista = record
		patente: integer;
		dias: integer;
    end;

	listaNueva = ^nodoListaNueva;
	
	nodoListaNueva = record
		elem: AlquilerLista;
		sig: listaNueva;
    end;



procedure generarArbol (var a: arbol);

	procedure leerFecha (var f: fecha);
	begin
		f.dia:= Random(30) + 1;
		f.mes:= Random(12) + 1;
		f.anio:= 2026;
	end;


	procedure leerAlquiler (var a: alquiler);
	begin
		a.dni:= Random(11);
		if (a.dni <> fin) then begin
			a.patente:= Random(101) + 100;
			leerFecha(a.f);
			a.dias:= Random(30) + 1;
		end;
	end;


	procedure agregarAlquiler (var l: lista; a: alquiler); {Agregamos alquiler a la lista del árbol}
	var
		nue: lista;
	begin
		new(nue);
		nue^.elem.patente:= a.patente;
    	nue^.elem.f:= a.f;
		nue^.elem.dias:= a.dias;
		nue^.sig:= l;
		l:= nue;
	end;

	procedure cargarArbol (var a: arbol; alq: alquiler);
	begin
		if (a = nil) then begin
			new(a);
			a^.elem.dni:= alq.dni;
			a^.elem.alquileres:= nil;
			agregarAlquiler(a^.elem.alquileres, alq);
			a^.hi:= nil;
			a^.hd:= nil;
		end
		else
			if (a^.elem.dni = alq.dni) then
				agregarAlquiler(a^.elem.alquileres, alq)
			else
				if (alq.dni < a^.elem.dni) then
			      cargarArbol(a^.hi, alq)
				else
					cargarArbol(a^.hd, alq);
	end;	

var
	alq: alquiler;
begin
	leerAlquiler(alq);
	while (alq.dni <> fin) do begin
		cargarArbol(a, alq);
		leerAlquiler(alq);
	end;
end;

procedure agregarAdelante2 (var l: listaNueva; pat, cant: integer);
var
	nue: listaNueva;
begin
	new(nue);
	nue^.elem.patente:= pat;
	nue^.elem.dias:= cant;
	nue^.sig:= l;
	l:= nue;
end;

procedure cargarLista2 (var l: listaNueva; p, cant: integer);
begin
	if (l = nil) then
		agregarAdelante2(l, p, cant)
	else
		if (l^.elem.patente = p) then
			l^.elem.dias:= l^.elem.dias + cant
		else
			cargarLista2(l^.sig, p, cant);
end;

procedure recorrerLista (l: lista; var ln: listaNueva);
begin
	while (l <> nil) do begin
		cargarLista2(ln, l^.elem.patente, l^.elem.dias);
		l:= l^.sig;
    end;
end;

procedure recorrerArbol (a: Arbol; var ln: listaNueva);
begin
	if (a <> nil) then begin
		recorrerArbol(a^.hi, ln);
		recorrerLista(a^.elem.alquileres, ln);
		recorrerArbol(a^.hd, ln);
	end;
end;

procedure patenteMax (l: listaNueva; var pat, max: integer);
begin
	if (l <> nil) then begin
		if (l^.elem.dias > max) then begin
			pat:= l^.elem.patente;
			max:= l^.elem.dias;
		end;
		patenteMax(l^.sig, pat, max);
	end;
end;

var
	a: Arbol;
	ln: listaNueva;
	max, patMax: integer;
begin
	Randomize;
	a:= nil;
	ln:= nil;
	
	generarArbol(a);
	
	recorrerArbol(a, ln);
	
	max:= -1;
	patenteMax(ln, patMax, max);
	
	writeln ('El vehiculo mas alquilado fue el de patente ', patMax , ' con ', max , ' dias alquilados');
end.

{LA ESTRUCTURA DEL INCISO B SERIA MEJOR COMO UN ARBOL}
