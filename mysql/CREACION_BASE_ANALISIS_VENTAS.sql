CREATE TABLE categorias (
  id_categoria INT PRIMARY KEY,
  categoria VARCHAR(100),
  descripcion VARCHAR(100)
); 

CREATE TABLE productos (
  id_producto INT PRIMARY KEY,
  nombre_producto VARCHAR(100),
  id_categoria INT,
  precio_unitario DECIMAL(10,2),
  stock INT,
  FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);


CREATE TABLE clientes (
  id_cliente INT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  email VARCHAR(100),
  fecha_registro DATE,
  region VARCHAR(100)
);

CREATE TABLE metodos_pago (
 id_metodo INT PRIMARY KEY,
  metodo VARCHAR(50),
  descripcion VARCHAR(100)
);


CREATE TABLE ventas (
  id_venta INT PRIMARY KEY,
  fecha DATE,
  id_cliente INT,
  id_producto INT,
  cantidad INT,
  id_metodo INT,
  estado VARCHAR(50),
  FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
  FOREIGN KEY (id_metodo) REFERENCES metodos_pago(id_metodo)
);


ALTER TABLE metodos_pago
MODIFY descripcion VARCHAR(255);

