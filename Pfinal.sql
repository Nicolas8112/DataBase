-- Tabla Evento
CREATE TABLE Evento (
    idevento SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    fecha DATE NOT NULL,
    lugar TEXT,
    descripcion TEXT
);

-- Tabla Tipo_Evento
CREATE TABLE Tipo_Evento (
    idtipo_evento SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL
);

-- Tabla Evento_Tipo_Evento
CREATE TABLE Evento_Tipo_Evento (
    idevento_tipo_evento SERIAL PRIMARY KEY,
    idevento INTEGER,    
    idtipo_evento INTEGER,
    FOREIGN KEY (idevento) REFERENCES Evento (idevento),    
    FOREIGN KEY (idtipo_evento) REFERENCES Tipo_Evento (idtipo_evento)    
);

-- Tabla Lugar
CREATE TABLE Lugar (
    idlugar SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,    
    direccion TEXT NOT NULL,
    capacidad INT NOT NULL    
);

-- Tabla Evento_Lugar
CREATE TABLE Evento_Lugar (
    idevento_lugar SERIAL PRIMARY KEY,
    idevento INTEGER,    
    idlugar INTEGER,    
    FOREIGN KEY (idevento) REFERENCES Evento (idevento),    
    FOREIGN KEY (idlugar) REFERENCES Lugar (idlugar)    
);

-- Tabla Genero
CREATE TABLE Genero (
    idgenero INT PRIMARY KEY,
    nombre TEXT NOT NULL    
);

-- Tabla Artista
CREATE TABLE Artista (
    idartista INT PRIMARY KEY,
    idgenero INT,        
    nombre TEXT NOT NULL,
    correo TEXT NOT NULL,
    FOREIGN KEY (idgenero) REFERENCES Genero (idgenero)    
);

-- Tabla Evento_Artista
CREATE TABLE Evento_Artista (
    idevento_artista SERIAL PRIMARY KEY,
    idevento INTEGER,        
    idartista INTEGER,
    FOREIGN KEY (idartista) REFERENCES Artista (idartista),
    FOREIGN KEY (idevento) REFERENCES Evento (idevento)    
);

-- Tabla Patrocinador
CREATE TABLE Patrocinador (
    idpatrocinador SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    descripcion TEXT NOT NULL    
);

-- Tabla Evento_Patrocinador
CREATE TABLE Evento_Patrocinador (
    idevento_patrocinador SERIAL PRIMARY KEY,
    idevento INTEGER,
    idpatrocinador INTEGER,
    FOREIGN KEY (idpatrocinador) REFERENCES Patrocinador (idpatrocinador),
    FOREIGN KEY (idevento) REFERENCES Evento (idevento)    
);

-- Tabla Rol
CREATE TABLE Rol (
    idrol SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    tipo TEXT NOT NULL
);

-- Tabla Personal_Evento
CREATE TABLE Personal_Evento (
    idpersonal_evento SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    horario DATE NOT NULL,    
    idrol INTEGER,
    FOREIGN KEY (idrol) REFERENCES Rol (idrol)
);

-- Tabla Evento_Personal_Evento
CREATE TABLE Evento_Personal_Evento (
    idevento_personal_evento SERIAL PRIMARY KEY,
    idpersonal_evento INTEGER,
    idevento INTEGER,
    FOREIGN KEY (idpersonal_evento) REFERENCES Personal_Evento (idpersonal_evento),
    FOREIGN KEY (idevento) REFERENCES Evento (idevento)
);

-- Tabla Boleteria
CREATE TABLE Boleteria (
    idboleteria SERIAL PRIMARY KEY,
    web TEXT,
    idevento INTEGER,
    FOREIGN KEY (idevento) REFERENCES Evento (idevento)
);

-- Tabla Tipo_Boleto
CREATE TABLE Tipo_Boleto (
    idtipo_boleto SERIAL PRIMARY KEY,
    nombre_tipo_boleto TEXT NOT NULL,
    precio DECIMAL(10, 3) NOT NULL,
    estado TEXT NOT NULL
);

-- Tabla Venta_Boleto
CREATE TABLE Venta_Boleto (
    idventa_boleto SERIAL PRIMARY KEY,
    comprador_nombre TEXT NOT NULL,
    comprador_correo TEXT NOT NULL,
    idboleteria INTEGER,
    idtipo_boleto INTEGER,
    FOREIGN KEY (idboleteria) REFERENCES Boleteria (idboleteria),
    FOREIGN KEY (idtipo_boleto) REFERENCES Tipo_Boleto (idtipo_boleto)
);

-- Tabla Pago
CREATE TABLE Pago (
    idpago SERIAL PRIMARY KEY,
    metodo_pago TEXT NOT NULL,
    monto_total DECIMAL(10, 3) NOT NULL,
    boletos_adquiridos VARCHAR(1),
    fecha_pago DATE NOT NULL,
    idventa_boleto INTEGER,
    FOREIGN KEY (idventa_boleto) REFERENCES Venta_Boleto (idventa_boleto)
);


-- Insertar datos en la tabla Evento
INSERT INTO Evento (nombre, fecha, lugar, descripcion) VALUES
('Festival de Rock', '2024-06-20', 'Movistar Arena', 'Evento de música rock en vivo en el Movistar Arena de Bogotá'),
('Concierto de Pop', '2024-07-15', 'Estadio El Campín', 'Concierto de Pop en el Estadio El Campín de Bogotá'),
('Festival de Jazz', '2024-08-10', 'Parque Simón Bolívar', 'Conciertos de jazz en vivo en el Parque Simón Bolívar de Bogotá'),
('Concierto de Música Clásica', '2024-09-05', 'Teatro Metropolitano', 'Concierto de Música Clásica en el Teatro Metropolitano de Medellín'),
('Festival de Electrónica', '2024-10-12', 'Plaza de Toros La Macarena', 'DJs y música electrónica en vivo en la Plaza de Toros La Macarena de Medellín'),
('Concierto de Indie', '2024-11-20', 'Centro de Eventos Autopista Norte', 'Concierto de Indie rock en el Centro de Eventos Autopista Norte de Bogotá'),
('Festival de Reggae', '2024-12-01', 'Centro de Convenciones Cartagena de Indias', 'Música reggae en vivo en el Centro de Convenciones Cartagena de Indias de Cartagena'),
('Concierto de reggueton', '2024-12-15', 'Parque Metropolitano Simón Bolívar', 'Reggueton y a bailar en el Parque Metropolitano Simón Bolívar de Bogotá'),
('Festival de Hip Hop', '2025-01-10', 'Estadio Atanasio Girardot', 'Raperos y artistas de hip hop en vivo en el Estadio Atanasio Girardot de Medellín'),
('Concierto de Blues', '2025-02-18', 'Centro de Eventos Valle del Pacífico', 'Noche de blues en directo en el Centro de Eventos Valle del Pacífico de Cali');

-- Insertar datos en la tabla Tipo_Evento
INSERT INTO Tipo_Evento (nombre) VALUES
('Concierto'),
('Festival'),
('Entretenimiento');

-- Insertar datos en la tabla Evento_Tipo_Evento
INSERT INTO Evento_Tipo_Evento (idevento, idtipo_evento) VALUES
(1, 2), -- Festival de Rock Tipo:Festival...
(2, 1),
(3, 2),
(4, 1),
(5, 2),
(6, 1),
(7, 2),
(8, 1),
(9, 2),
(10, 1);

-- Insertar datos en la tabla Lugar
INSERT INTO Lugar (nombre, direccion, capacidad) VALUES
('Movistar Arena', 'Diagonal. 61c #26-36, Bogotá', 14000),
('Estadio El Campín', 'Calle 57 # 28-15, Bogotá', 36000),
('Parque Simón Bolívar', 'Av. Calle 63 y Av. Carrera 48, Bogotá', 100000),
('Teatro Metropolitano', 'Calle 41 #57-30, Medellín', 1634),
('Plaza de Toros La Macarena', 'Calle 44 #48-28, Medellín', 14000),
('Centro de Eventos Autopista Norte', 'Autopista Norte #224-60, Bogotá', 15000),
('Centro de Convenciones Cartagena de Indias', 'Calle 24 #8A-344, Cartagena', 4000),
('Parque Metropolitano Simón Bolívar', 'Calle 63 y Carrera 48, Bogotá', 100000),
('Estadio Atanasio Girardot', 'Cra. 74 #48010, Medellín', 45000),
('Centro de Eventos Valle del Pacífico', 'Autopista Cali - Yumbo, Cali', 20000);

-- Insertar datos en la tabla Evento_Lugar
INSERT INTO Evento_Lugar (idevento, idlugar) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 1),
(9, 2),
(10, 3);

-- Insertar datos en la tabla Genero
INSERT INTO Genero (idgenero, nombre) VALUES
(1, 'Rock'),
(2, 'Pop'),
(3, 'Jazz'),
(4, 'Música Clásica'),
(5, 'Electrónica'),
(6, 'Indie'),
(7, 'Reggae'),
(8, 'Reguetón'),
(9, 'Hip Hop'),
(10, 'Blues');

-- Insertar datos en la tabla Artista
INSERT INTO Artista (idartista, nombre, correo, idgenero) VALUES
(1, 'Guns N'' Roses', 'gnr@gmail.com', 1),
(2, 'Led Zeppelin', 'ledzep@gmail.com', 1), 
(3, 'Ñengo Flow', 'ñengof@gmail.com', 8), 
(4, 'Bob Marley', 'bobmarley@gmail.com', 7), 
(5, 'Daft Punk', 'daftpunk@gmail.com', 5), 
(6, 'The Beatles', 'beatles@gmail.com', 1), 
(7, 'Elvis Presley', 'elvis@gmail.com', 2), 
(8, 'Miles Davis', 'milesdavis@gmail.com', 3), 
(9, 'Freddie Mercury', 'freddiemercury@gmail.com', 2),
(10, 'Arcangel', 'arca@gmail.com', 8); 

-- Insertar datos en la tabla Evento_Artista
INSERT INTO Evento_Artista (idevento, idartista) VALUES
(1, 1),
(1, 2),
(2, 7),
(3, 8),
(10, 7),
(5, 5),
(6, 6),
(7, 4),
(8, 3),
(9, 9),
(8, 10);

-- Insertar datos en la tabla Patrocinador
INSERT INTO Patrocinador (nombre, descripcion) VALUES
('Coca Cola', 'Bebidas refrescantes'),
('Pepsi', 'Bebidas gaseosas'),
('Samsung', 'Electrónica de consumo'),
('Apple', 'Tecnología y dispositivos'),
('Nike', 'Ropa y calzado deportivo');

-- Insertar datos en la tabla Evento_Patrocinador
INSERT INTO Evento_Patrocinador (idevento, idpatrocinador) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 1),
(7, 2),
(8, 3),
(9, 4),
(10, 5);

-- Insertar datos en la tabla Rol
INSERT INTO Rol (nombre, tipo) VALUES
('Organizador', 'Administrativo'),
('Seguridad', 'Operativo'),
('Técnico de Sonido', 'Operativo'),
('Artista', 'Artístico'),
('Mantenimiento', 'Operativo');

-- Insertar datos en la tabla Personal_Evento
INSERT INTO Personal_Evento (nombre, horario, idrol) VALUES
('Juan Pérez', '2024-06-20', 1), -- Organizador
('María López', '2024-06-20', 2), -- Seguridad
('Carlos Gómez', '2024-06-20', 3), -- Técnico de Sonido
('Laura Sánchez', '2024-06-20', 4), -- Artista
('Pedro Martínez', '2024-06-20', 5); -- Mantenimiento

-- Insertar datos en la tabla Evento_Personal_Evento
INSERT INTO Evento_Personal_Evento (idevento, idpersonal_evento) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(3, 5),
(4, 1),
(4, 2),
(4, 3),
(4, 4),
(4, 5);

-- Insertar datos en la tabla Boleteria
INSERT INTO Boleteria (web, idevento) VALUES
('www.ticketmaster.com', 1),
('www.eventbrite.com', 2),
('www.tickethoy.com', 3),
('www.ticketexpress.com', 4),
('www.entradas.com', 5),
('www.ticketmaster.com', 6),
('www.eventbrite.com', 7),
('www.tickethoy.com', 8),
('www.ticketexpress.com', 9),
('www.entradas.com', 10);

-- Insertar datos en la tabla Tipo_Boleto
INSERT INTO Tipo_Boleto (nombre_tipo_boleto, precio, estado) VALUES
('General', 50.000, 'Disponible'),
('VIP', 100.000, 'Disponible'),
('Platino', 150.000, 'Disponible'),
('Oro', 200.000, 'Disponible'),
('Plata', 75.000, 'Disponible');

-- Insertar datos en la tabla Venta_Boleto
INSERT INTO Venta_Boleto (comprador_nombre, comprador_correo, idboleteria, idtipo_boleto) VALUES
('Juan García', 'juangarcia@gmail.com', 1, 1),
('María Rodríguez', 'mariarodriguez@gmail.com', 2, 2),
('Camilo Martínez', 'camilomartinez@gmail.com', 3, 3),
('Luisa González', 'luisagonzalez@gmail.com', 4, 4),
('Andrés López', 'andreslopez@gmail.com', 5, 5),
('Laura Ramírez', 'lauraramirez@gmail.com', 6, 1),
('Diego Pérez', 'diegoperez@gmail.com', 7, 2),
('Valentina Gómez', 'valentinagomez@gmail.com', 8, 3),
('Santiago Vargas', 'santiagovargas@gmail.com', 9, 4),
('Isabella Díaz', 'isabelladiaz@gmail.com', 10, 5);

-- Insertar datos en la tabla Pago
INSERT INTO Pago (metodo_pago, monto_total, boletos_adquiridos, fecha_pago, idventa_boleto) VALUES
('Tarjeta de Crédito', 50.000, '1', '2024-06-01', 1),
('Tarjeta de Débito', 100.000, '1', '2024-06-02', 2),
('PayPal', 150.000, '1', '2024-06-03', 3),
('Daviplata', 200.000, '1', '2024-06-04', 4),
('Transferencia Bancaria', 75.000, '1', '2024-06-05', 5),
('Tarjeta de Crédito', 50.000, '1', '2024-06-06', 6),
('Tarjeta de Débito', 100.000, '1', '2024-06-07', 7),
('PayPal', 150.000, '1', '2024-06-08', 8),
('Nequi', 200.000, '1', '2024-06-09', 9),
('Transferencia Bancaria', 75.000, '1', '2024-06-10', 10);







