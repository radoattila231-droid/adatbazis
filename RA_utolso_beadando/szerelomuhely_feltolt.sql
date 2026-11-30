CREATE TABLE ugyfel (
    ugyfel_id NUMBER PRIMARY KEY,
    nev VARCHAR2(80) NOT NULL,
    telefon VARCHAR2(20),
    varos VARCHAR2(60) NOT NULL,
    utca_hazszam VARCHAR2(100) NOT NULL
);

CREATE TABLE auto (
    alvazszam VARCHAR2(30) PRIMARY KEY,
    rendszam VARCHAR2(15) NOT NULL UNIQUE,
    tipus VARCHAR2(80) NOT NULL,
    evjarat NUMBER(4) NOT NULL CHECK (evjarat BETWEEN 1900 AND 2030),
    ugyfel_id NUMBER NOT NULL,
    CONSTRAINT fk_auto_ugyfel FOREIGN KEY (ugyfel_id) REFERENCES ugyfel(ugyfel_id)
);

CREATE TABLE muhely (
    muhely_id NUMBER PRIMARY KEY,
    nev VARCHAR2(60) NOT NULL UNIQUE,
    szerelo_nev VARCHAR2(80) NOT NULL
);

CREATE TABLE alkatresz (
    alkatresz_id NUMBER PRIMARY KEY,
    nev VARCHAR2(80) NOT NULL,
    egysegar NUMBER(10, 2) NOT NULL CHECK (egysegar > 0)
);

CREATE TABLE munkalap (
    munkalap_id NUMBER PRIMARY KEY,
    nyitas_datum DATE NOT NULL,
    allapot VARCHAR2(30) NOT NULL CHECK (allapot IN ('Folyamatban', 'Kesz', 'Szamlazva')),
    munkadij NUMBER(10, 2) NOT NULL CHECK (munkadij >= 0),
    alvazszam VARCHAR2(30) NOT NULL,
    muhely_id NUMBER NOT NULL,
    CONSTRAINT fk_munkalap_auto FOREIGN KEY (alvazszam) REFERENCES auto(alvazszam),
    CONSTRAINT fk_munkalap_muhely FOREIGN KEY (muhely_id) REFERENCES muhely(muhely_id)
);

CREATE TABLE felhasznal (
    munkalap_id NUMBER NOT NULL,
    alkatresz_id NUMBER NOT NULL,
    mennyiseg NUMBER(10) NOT NULL CHECK (mennyiseg > 0),
    CONSTRAINT pk_felhasznal PRIMARY KEY (munkalap_id, alkatresz_id),
    CONSTRAINT fk_felhasznal_munkalap FOREIGN KEY (munkalap_id) REFERENCES munkalap(munkalap_id),
    CONSTRAINT fk_felhasznal_alkatresz FOREIGN KEY (alkatresz_id) REFERENCES alkatresz(alkatresz_id)
);

INSERT INTO ugyfel (ugyfel_id, nev, telefon, varos, utca_hazszam) VALUES (1, 'Nagy Bela', '301234567', 'Miskolc', 'Szechenyi u. 15.');
INSERT INTO ugyfel (ugyfel_id, nev, telefon, varos, utca_hazszam) VALUES (2, 'Kiss Anna', NULL, 'Eger', 'Kossuth Lajos u. 9.');
INSERT INTO ugyfel (ugyfel_id, nev, telefon, varos, utca_hazszam) VALUES (3, 'Toth Peter', '709876543', 'Debrecen', 'Petofi ter 4.');

INSERT INTO auto (alvazszam, rendszam, tipus, evjarat, ugyfel_id) VALUES ('WDB2030061A001', 'ABC-123', 'Mercedes-Benz C220', 2012, 1);
INSERT INTO auto (alvazszam, rendszam, tipus, evjarat, ugyfel_id) VALUES ('WVWZZZ1KZ8W002', 'DEF-456', 'Volkswagen Golf 1.6 FSI', 2007, 2);
INSERT INTO auto (alvazszam, rendszam, tipus, evjarat, ugyfel_id) VALUES ('VF1RFA000000003', 'GHI-789', 'Renault Clio', 2018, 3);

INSERT INTO muhely (muhely_id, nev, szerelo_nev) VALUES (1, '2-es Akna', 'Kovacs Istvan');
INSERT INTO muhely (muhely_id, nev, szerelo_nev) VALUES (2, 'Diagnosztikai allas', 'Varga Zoltan');

INSERT INTO alkatresz (alkatresz_id, nev, egysegar) VALUES (10, 'Olajszuro', 4500);
INSERT INTO alkatresz (alkatresz_id, nev, egysegar) VALUES (11, 'Fekbetet keszlet', 18500);
INSERT INTO alkatresz (alkatresz_id, nev, egysegar) VALUES (12, 'Motorolaj 5W-30', 14000);

INSERT INTO munkalap (munkalap_id, nyitas_datum, allapot, munkadij, alvazszam, muhely_id) VALUES (5001, DATE '2026-11-05', 'Kesz', 25000, 'WDB2030061A001', 1);
INSERT INTO munkalap (munkalap_id, nyitas_datum, allapot, munkadij, alvazszam, muhely_id) VALUES (5002, DATE '2026-11-12', 'Folyamatban', 40000, 'WVWZZZ1KZ8W002', 1);
INSERT INTO munkalap (munkalap_id, nyitas_datum, allapot, munkadij, alvazszam, muhely_id) VALUES (5003, DATE '2026-11-18', 'Kesz', 15000, 'VF1RFA000000003', 2);

INSERT INTO felhasznal (munkalap_id, alkatresz_id, mennyiseg) VALUES (5001, 10, 1);
INSERT INTO felhasznal (munkalap_id, alkatresz_id, mennyiseg) VALUES (5001, 12, 5);
INSERT INTO felhasznal (munkalap_id, alkatresz_id, mennyiseg) VALUES (5002, 11, 1);

COMMIT;