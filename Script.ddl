CREATE TABLE CARTA_PADRE 
    ( 
     id_carta     INTEGER  NOT NULL , 
     id_tramite   INTEGER  NOT NULL , 
     nombre_tutor VARCHAR2 (20 CHAR)  NOT NULL , 
     cui_tutor    VARCHAR2 (13 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CARTA_PADRE 
    ADD CONSTRAINT CARTA_PADRE_PK PRIMARY KEY ( id_carta ) ;

CREATE TABLE EVALUACION 
    ( 
     id_evaluacion      INTEGER  NOT NULL , 
     id_tramite         INTEGER  NOT NULL , 
     tipo_examen        VARCHAR2 (15 CHAR)  NOT NULL , 
     resultado          VARCHAR2 (10 CHAR)  NOT NULL , 
     fecha_evaluacion   DATE  NOT NULL , 
     TRAMITE_id_tramite INTEGER  NOT NULL 
    ) 
;

ALTER TABLE EVALUACION 
    ADD CONSTRAINT EVALUACION_PK PRIMARY KEY ( id_evaluacion ) ;

CREATE TABLE LICENCIA 
    ( 
     numero_licencia           VARCHAR2 (20 CHAR)  NOT NULL , 
     cui                       VARCHAR2 (13 CHAR)  NOT NULL , 
     codigo_tipo               CHAR (1 CHAR)  NOT NULL , 
     fecha_emision             DATE  NOT NULL , 
     fecha_vencimiento         DATE  NOT NULL , 
     estado                    VARCHAR2 (20 CHAR)  NOT NULL , 
     PERSONA_cui               VARCHAR2 (13 CHAR)  NOT NULL , 
     TIPO_LICENCIA_codigo_tipo CHAR (1 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE LICENCIA 
    ADD CONSTRAINT LICENCIA_PK PRIMARY KEY ( numero_licencia ) ;

CREATE TABLE PAGO_RENOVACION 
    ( 
     id_pago                  INTEGER  NOT NULL , 
     numero_licencia          VARCHAR2 (20 CHAR)  NOT NULL , 
     anios_pagados            NUMBER (1)  NOT NULL , 
     monto_pagado             NUMBER (8,2)  NOT NULL , 
     fecha_pago               DATE  NOT NULL , 
     LICENCIA_numero_licencia VARCHAR2 (20 CHAR)  NOT NULL , 
     TARIFA_anios             NUMBER (1)  NOT NULL 
    ) 
;

ALTER TABLE PAGO_RENOVACION 
    ADD CONSTRAINT PAGO_RENOVACION_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE PERSONA 
    ( 
     cui              VARCHAR2 (13 CHAR)  NOT NULL , 
     nombre           VARCHAR2 (20 CHAR)  NOT NULL , 
     apellido         VARCHAR2 (20 CHAR)  NOT NULL , 
     fecha_nacimiento DATE  NOT NULL , 
     telefono         VARCHAR2 (8 BYTE)  NOT NULL , 
     email            VARCHAR2 (100 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PERSONA 
    ADD CONSTRAINT PERSONA_PK PRIMARY KEY ( cui ) ;

CREATE TABLE TARIFA 
    ( 
     anios NUMBER (1)  NOT NULL , 
     monto NUMBER (8,2)  NOT NULL 
    ) 
;

ALTER TABLE TARIFA 
    ADD CONSTRAINT TARIFA_PK PRIMARY KEY ( anios ) ;

CREATE TABLE TIPO_LICENCIA 
    ( 
     codigo_tipo CHAR (1 CHAR)  NOT NULL , 
     descripcion VARCHAR2 (100 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_LICENCIA 
    ADD CONSTRAINT TIPO_LICENCIA_PK PRIMARY KEY ( codigo_tipo ) ;

CREATE TABLE TRAMITE 
    ( 
     id_tramite                INTEGER  NOT NULL , 
     cui                       VARCHAR2 (13 CHAR)  NOT NULL , 
     codigo_tipo               CHAR (1 CHAR)  NOT NULL , 
     tipo_trmite               VARCHAR2 (20 CHAR)  NOT NULL , 
     fecha_solicitud           DATE  NOT NULL , 
     PERSONA_cui               VARCHAR2 (13 CHAR)  NOT NULL , 
     TIPO_LICENCIA_codigo_tipo CHAR (1 CHAR)  NOT NULL , 
     CARTA_PADRE_id_carta      INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX TRAMITE__IDX ON TRAMITE 
    ( 
     CARTA_PADRE_id_carta ASC 
    ) 
;

ALTER TABLE TRAMITE 
    ADD CONSTRAINT TRAMITE_PK PRIMARY KEY ( id_tramite ) ;

ALTER TABLE EVALUACION 
    ADD CONSTRAINT EVALUACION_TRAMITE_FK FOREIGN KEY 
    ( 
     TRAMITE_id_tramite
    ) 
    REFERENCES TRAMITE 
    ( 
     id_tramite
    ) 
;

ALTER TABLE LICENCIA 
    ADD CONSTRAINT LICENCIA_PERSONA_FK FOREIGN KEY 
    ( 
     PERSONA_cui
    ) 
    REFERENCES PERSONA 
    ( 
     cui
    ) 
;

ALTER TABLE LICENCIA 
    ADD CONSTRAINT LICENCIA_TIPO_LICENCIA_FK FOREIGN KEY 
    ( 
     TIPO_LICENCIA_codigo_tipo
    ) 
    REFERENCES TIPO_LICENCIA 
    ( 
     codigo_tipo
    ) 
;

ALTER TABLE PAGO_RENOVACION 
    ADD CONSTRAINT PAGO_RENOVACION_LICENCIA_FK FOREIGN KEY 
    ( 
     LICENCIA_numero_licencia
    ) 
    REFERENCES LICENCIA 
    ( 
     numero_licencia
    ) 
;

ALTER TABLE PAGO_RENOVACION 
    ADD CONSTRAINT PAGO_RENOVACION_TARIFA_FK FOREIGN KEY 
    ( 
     TARIFA_anios
    ) 
    REFERENCES TARIFA 
    ( 
     anios
    ) 
;

ALTER TABLE TRAMITE 
    ADD CONSTRAINT TRAMITE_CARTA_PADRE_FK FOREIGN KEY 
    ( 
     CARTA_PADRE_id_carta
    ) 
    REFERENCES CARTA_PADRE 
    ( 
     id_carta
    ) 
;

ALTER TABLE TRAMITE 
    ADD CONSTRAINT TRAMITE_PERSONA_FK FOREIGN KEY 
    ( 
     PERSONA_cui
    ) 
    REFERENCES PERSONA 
    ( 
     cui
    ) 
;

ALTER TABLE TRAMITE 
    ADD CONSTRAINT TRAMITE_TIPO_LICENCIA_FK FOREIGN KEY 
    ( 
     TIPO_LICENCIA_codigo_tipo
    ) 
    REFERENCES TIPO_LICENCIA 
    ( 
     codigo_tipo
    ) 
;