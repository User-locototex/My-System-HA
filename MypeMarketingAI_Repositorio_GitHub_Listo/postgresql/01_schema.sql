\set ON_ERROR_STOP on
-- Usar conectado a mype_marketing_ai; esquema vacio. No elimina datos existentes.
SET search_path TO mype, public;
BEGIN;
CREATE TABLE rol (
 id_rol integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nombre_rol varchar(30) NOT NULL UNIQUE,
 descripcion varchar(200) NOT NULL);
CREATE TABLE negocio_pyme (
 id_negocio integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nombre_comercial varchar(150) NOT NULL, razon_social varchar(150) NOT NULL,
 ruc varchar(11) NOT NULL UNIQUE CHECK (length(ruc)=11), rubro varchar(100) NOT NULL,
 correo varchar(150) NOT NULL, fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
 estado varchar(10) DEFAULT 'ACTIVO' NOT NULL CHECK (estado IN ('ACTIVO','INACTIVO')));
CREATE TABLE usuario (
 id_usuario integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_negocio integer NOT NULL REFERENCES negocio_pyme(id_negocio),
 id_rol integer NOT NULL REFERENCES rol(id_rol),
 nombres varchar(100) NOT NULL, apellidos varchar(100) NOT NULL,
 correo varchar(150) NOT NULL UNIQUE, password_hash varchar(255),
 estado varchar(10) DEFAULT 'INACTIVO' NOT NULL CHECK (estado IN ('ACTIVO','INACTIVO')),
 fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT ck_usuario_hash CHECK (estado='INACTIVO' OR password_hash IS NOT NULL));
CREATE TABLE campana_publicitaria (
 id_campana integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_negocio integer NOT NULL REFERENCES negocio_pyme(id_negocio), id_integrante integer NOT NULL CHECK (id_integrante BETWEEN 1 AND 5), nombre varchar(150) NOT NULL,
 objetivo varchar(250) NOT NULL, presupuesto numeric(12,2) DEFAULT 0 NOT NULL CHECK (presupuesto>=0),
 moneda varchar(3) DEFAULT 'PEN' NOT NULL CHECK (moneda='PEN'),
 fecha_inicio date NOT NULL, fecha_fin date NOT NULL,
 estado varchar(15) DEFAULT 'BORRADOR' NOT NULL CHECK (estado IN ('BORRADOR','ACTIVA','FINALIZADA','CANCELADA')),
 CONSTRAINT ck_campana_fechas CHECK (fecha_fin>=fecha_inicio));
CREATE TABLE publico_objetivo (
 id_publico integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana integer NOT NULL REFERENCES campana_publicitaria(id_campana),
 edad_minima integer NOT NULL, edad_maxima integer NOT NULL,
 genero varchar(20) DEFAULT 'TODOS' NOT NULL CHECK (genero IN ('TODOS','MUJERES','HOMBRES','OTRO')),
 ubicacion varchar(150) NOT NULL, intereses varchar(500) NOT NULL,
 CONSTRAINT ck_publico_edades CHECK (edad_minima>=18 AND edad_maxima<=120 AND edad_maxima>=edad_minima));
CREATE TABLE copy_text_ia (
 id_copy integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana integer NOT NULL REFERENCES campana_publicitaria(id_campana),
 prompt text, texto_generado text NOT NULL,
 modelo_ia varchar(100) DEFAULT 'SIMULADO' NOT NULL,
 origen varchar(10) DEFAULT 'SIMULADO' NOT NULL CHECK (origen IN ('SIMULADO','MANUAL')),
 fecha_generacion timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT uq_copy_campana UNIQUE(id_campana,id_copy));
CREATE TABLE grafico_generado (
 id_grafico integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana integer NOT NULL REFERENCES campana_publicitaria(id_campana),
 descripcion varchar(500) NOT NULL, url_imagen varchar(500) NOT NULL,
 origen varchar(10) DEFAULT 'SIMULADO' NOT NULL CHECK (origen IN ('SIMULADO','MANUAL')),
 fecha_generacion timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
 CONSTRAINT uq_grafico_campana UNIQUE(id_campana,id_grafico));
CREATE TABLE publicacion (
 id_publicacion integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana integer NOT NULL REFERENCES campana_publicitaria(id_campana),
 id_copy integer NOT NULL, id_grafico integer,
 plataforma varchar(15) NOT NULL CHECK (plataforma IN ('FACEBOOK','INSTAGRAM','WHATSAPP')),
 fecha_programada timestamp NOT NULL, fecha_publicacion timestamp,
 url_publicacion varchar(500),
 estado varchar(15) DEFAULT 'BORRADOR' NOT NULL CHECK (estado IN ('BORRADOR','PROGRAMADA','PUBLICADA','CANCELADA')),
 CONSTRAINT fk_pub_copy FOREIGN KEY(id_campana,id_copy) REFERENCES copy_text_ia(id_campana,id_copy),
 CONSTRAINT fk_pub_grafico FOREIGN KEY(id_campana,id_grafico) REFERENCES grafico_generado(id_campana,id_grafico),
 CONSTRAINT ck_pub_fecha CHECK (estado<>'PUBLICADA' OR fecha_publicacion IS NOT NULL));
CREATE TABLE resultado_ventas (
 id_resultado integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 id_campana integer NOT NULL REFERENCES campana_publicitaria(id_campana),
 fecha_resultado date NOT NULL, impresiones integer DEFAULT 0 NOT NULL CHECK (impresiones>=0),
 alcance integer DEFAULT 0 NOT NULL CHECK (alcance>=0),
 clics integer DEFAULT 0 NOT NULL CHECK (clics>=0),
 mensajes integer DEFAULT 0 NOT NULL CHECK (mensajes>=0),
 leads integer DEFAULT 0 NOT NULL CHECK (leads>=0),
 ventas integer DEFAULT 0 NOT NULL CHECK (ventas>=0),
 monto_ventas numeric(12,2) DEFAULT 0 NOT NULL CHECK (monto_ventas>=0),
 gasto_real numeric(12,2) DEFAULT 0 NOT NULL CHECK (gasto_real>=0),
 CONSTRAINT uq_resultado_dia UNIQUE(id_campana,fecha_resultado),
 CONSTRAINT ck_resultado_alcance CHECK (alcance<=impresiones));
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
