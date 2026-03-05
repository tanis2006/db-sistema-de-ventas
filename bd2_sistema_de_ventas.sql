/*scrip DDL sistema de ventas*/

create database Sistema_ventas;

use Sistema_ventas;

create table Provedor(
id_provedor int primary key auto_increment,
nombre varchar(50),
direccion varchar(50),
telefono varchar(50),
pagina_web varchar(50)
);

create table Categoria(
id_categoria int primary key auto_increment,
nombre varchar(40),
descripcion varchar(100)
);

create table Clientes(
id_cliente int primary key auto_increment,
nombre varchar(40),
direccion varchar(60),
telefono varchar (10)
);

create table Ventas(
id_ventas int primary key auto_increment,
fecha datetime,
descuento tinyint,
monto_final double,
id_cliente_fk int,
foreign key(id_cliente_fk) references Clientes(id_cliente)
);

create table Producto(
id_producto int primary key auto_increment,
nombre varchar(40),
precio_actual float,
stock smallint,

id_provedor_fk int,
foreign key(id_provedor_fk) references Provedor(id_provedor),

id_categoria_fk int,
foreign key(id_categoria_fk) references Categoria(id_categoria),

id_ventas_fk int,
foreign key(id_ventas_fk) references Ventas(id_ventas)
);

show tables;
