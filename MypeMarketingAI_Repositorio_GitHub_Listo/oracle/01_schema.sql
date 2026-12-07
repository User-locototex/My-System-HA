WHENEVER OSERROR EXIT FAILURE
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET DEFINE OFF
-- Ejecutar conectado como MYPE_OWNER en PDB dedicada con esquema vacio.
CREATE TABLE rol (id_rol NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nombre_rol VARCHAR2(30) NOT NULL UNIQUE,descripcion VARCHAR2(200) NOT NULL);
CREATE TABLE negocio_pyme (id_negocio NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nombre_comercial VARCHAR2(150) NOT NULL, razon_social VARCHAR2(150) NOT NULL,
 ruc VARCHAR2(11) NOT NULL UNIQUE, rubro VARCHAR2(100) NOT NULL,
 correo VARCHAR2(150) NOT NULL, fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
 estado VARCHAR2(10) DEFAULT 'ACTIVO' NOT NULL CHECK(estado IN ('ACTIVO','INACTIVO')),
 CONSTRAINT ck_ruc_len CHECK(LENGTH(ruc)=11));
CREATE TABLE usuario (id_usuario NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_negocio NUMBER(10) NOT NULL REFERENCES negocio_pyme(id_negocio),
 id_rol NUMBER(10) NOT NULL REFERENCES rol(id_rol),
 nombres VARCHAR2(100) NOT NULL, apellidos VARCHAR2(100) NOT NULL,
 correo VARCHAR2(150) NOT NULL UNIQUE,password_hash VARCHAR2(255),
 estado VARCHAR2(10) DEFAULT 'INACTIVO' NOT NULL CHECK (estado IN ('ACTIVO','INACTIVO')),
 fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT ck_usuario_hash CHECK (estado='INACTIVO' OR password_hash IS NOT NULL));
CREATE TABLE campana_publicitaria (id_campana NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_negocio NUMBER(10) NOT NULL REFERENCES negocio_pyme(id_negocio), id_integrante NUMBER(10) NOT NULL CHECK(id_integrante BETWEEN 1 AND 5),
 nombre VARCHAR2(150) NOT NULL, objetivo VARCHAR2(250) NOT NULL,
 presupuesto NUMBER(12,2) DEFAULT 0 NOT NULL CHECK(presupuesto>=0),
 moneda VARCHAR2(3) DEFAULT 'PEN' NOT NULL CHECK(moneda='PEN'),
 fecha_inicio DATE NOT NULL, fecha_fin DATE NOT NULL,
 estado VARCHAR2(15) DEFAULT 'BORRADOR' NOT NULL CHECK(estado IN('BORRADOR','ACTIVA','FINALIZADA','CANCELADA')),
 CONSTRAINT ck_campana_fechas CHECK(fecha_fin>=fecha_inicio));
CREATE TABLE publico_objetivo (id_publico NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana NUMBER(10) NOT NULL REFERENCES campana_publicitaria(id_campana),
 edad_minima NUMBER(10) NOT NULL,edad_maxima NUMBER(10) NOT NULL,
 genero VARCHAR2(20) DEFAULT 'TODOS' NOT NULL CHECK(genero IN('TODOS','MUJERES','HOMBRES','OTRO')),
 ubicacion VARCHAR2(150) NOT NULL,intereses VARCHAR2(500) NOT NULL,
 CONSTRAINT ck_publico_edades CHECK(edad_minima>=18 AND edad_maxima<=120 AND edad_maxima>=edad_minima));
CREATE TABLE copy_text_ia (id_copy NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana NUMBER(10) NOT NULL REFERENCES campana_publicitaria(id_campana),
 prompt CLOB, texto_generado CLOB NOT NULL,modelo_ia VARCHAR2(100) DEFAULT 'SIMULADO' NOT NULL,
 origen VARCHAR2(10) DEFAULT 'SIMULADO' NOT NULL CHECK(origen IN('SIMULADO','MANUAL')),
 fecha_generacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT uq_copy_campana UNIQUE(id_campana,id_copy));
CREATE TABLE grafico_generado (id_grafico NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana NUMBER(10) NOT NULL REFERENCES campana_publicitaria(id_campana),
 descripcion VARCHAR2(500) NOT NULL,url_imagen VARCHAR2(500) NOT NULL,
 origen VARCHAR2(10) DEFAULT 'SIMULADO' NOT NULL CHECK(origen IN('SIMULADO','MANUAL')),
 fecha_generacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT uq_grafico_campana UNIQUE(id_campana,id_grafico));
CREATE TABLE publicacion (id_publicacion NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana NUMBER(10) NOT NULL REFERENCES campana_publicitaria(id_campana),
 id_copy NUMBER(10) NOT NULL,id_grafico NUMBER(10),
 plataforma VARCHAR2(15) NOT NULL CHECK(plataforma IN('FACEBOOK','INSTAGRAM','WHATSAPP')),
 fecha_programada TIMESTAMP NOT NULL,fecha_publicacion TIMESTAMP,url_publicacion VARCHAR2(500),
 estado VARCHAR2(15) DEFAULT 'BORRADOR' NOT NULL CHECK(estado IN('BORRADOR','PROGRAMADA','PUBLICADA','CANCELADA')),
 CONSTRAINT fk_pub_copy FOREIGN KEY(id_campana,id_copy) REFERENCES copy_text_ia(id_campana,id_copy),
 CONSTRAINT fk_pub_grafico FOREIGN KEY(id_campana,id_grafico) REFERENCES grafico_generado(id_campana,id_grafico),
 CONSTRAINT ck_pub_fecha CHECK(estado<>'PUBLICADA' OR fecha_publicacion IS NOT NULL));
CREATE TABLE resultado_ventas (id_resultado NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana NUMBER(10) NOT NULL REFERENCES campana_publicitaria(id_campana),
 fecha_resultado DATE NOT NULL, impresiones NUMBER(10) DEFAULT 0 NOT NULL CHECK(impresiones>=0),
 alcance NUMBER(10) DEFAULT 0 NOT NULL CHECK(alcance>=0),
 clics NUMBER(10) DEFAULT 0 NOT NULL CHECK(clics>=0),
 mensajes NUMBER(10) DEFAULT 0 NOT NULL CHECK(mensajes>=0),
 leads NUMBER(10) DEFAULT 0 NOT NULL CHECK(leads>=0),
 ventas NUMBER(10) DEFAULT 0 NOT NULL CHECK(ventas>=0),
 monto_ventas NUMBER(12,2) DEFAULT 0 NOT NULL CHECK(monto_ventas>=0),
 gasto_real NUMBER(12,2) DEFAULT 0 NOT NULL CHECK(gasto_real>=0),
 CONSTRAINT uq_resultado_dia UNIQUE(id_campana,fecha_resultado),
 CONSTRAINT ck_resultado_alcance CHECK(alcance<=impresiones),
 CONSTRAINT ck_resultado_fecha_dia CHECK(fecha_resultado=TRUNC(fecha_resultado)));
CREATE INDEX idx_usuario_negocio ON usuario(id_negocio);
CREATE INDEX idx_usuario_rol ON usuario(id_rol);
CREATE INDEX idx_campana_negocio ON campana_publicitaria(id_negocio);
CREATE INDEX idx_campana_integrante ON campana_publicitaria(id_integrante);
CREATE INDEX idx_publico_campana ON publico_objetivo(id_campana);
CREATE INDEX idx_copy_campana ON copy_text_ia(id_campana);
CREATE INDEX idx_grafico_campana ON grafico_generado(id_campana);
CREATE INDEX idx_publicacion_campana ON publicacion(id_campana);
CREATE INDEX idx_publicacion_copy ON publicacion(id_copy);
CREATE INDEX idx_publicacion_grafico ON publicacion(id_grafico);
CREATE INDEX idx_resultado_campana ON resultado_ventas(id_campana);
CREATE VIEW v_resumen_campana AS
 SELECT c.id_campana,c.id_negocio,c.nombre,c.presupuesto,
 COALESCE(SUM(r.impresiones),0) AS impresiones,
 COALESCE(SUM(r.clics),0) AS clics,COALESCE(SUM(r.ventas),0) AS ventas,
 COALESCE(SUM(r.monto_ventas),0) AS ingresos,
 COALESCE(SUM(r.gasto_real),0) AS gasto_real,
 ROUND(100.0*SUM(r.clics)/NULLIF(SUM(r.impresiones),0),2) AS ctr_porcentaje,
 ROUND(SUM(r.monto_ventas)/NULLIF(SUM(r.gasto_real),0),2) AS roas
 FROM campana_publicitaria c LEFT JOIN resultado_ventas r ON r.id_campana=c.id_campana
 GROUP BY c.id_campana,c.id_negocio,c.nombre,c.presupuesto;
COMMIT;
