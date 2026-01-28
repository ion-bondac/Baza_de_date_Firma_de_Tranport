--  Afisarea tuturor curselor cu informatii despre rute, vehicule si soferi
SELECT 
    lp.Oras AS Oras_Plecare,
    ls.Oras AS Oras_Sosire,
    TO_CHAR(c.Data_Plecare, 'DD-MM-YYYY HH24:MI') AS Data_Si_Ora,
    ROUND(c.Durata_minute/60, 1) || ' ore' AS Durata,
    t.Tip AS Tip_Vehicul,
    st.Nr_Locuri AS Capacitate,
    s.Nume || ' ' || s.Prenume AS Sofer,
    s.Experienta || ' ani experienta' AS Experienta
FROM Curse c
JOIN Locatii lp ON c.Id_Locatie_plecare = lp.Id_Locatie
JOIN Locatii ls ON c.Id_Locatie_sosire = ls.Id_Locatie
JOIN Transport t ON c.Id_Transport = t.Id_Transport
JOIN Specificatii_Transport st ON c.Id_Transport = st.Id_Transport
JOIN Soferi s ON c.Id_Sofer = s.Id_Sofer
ORDER BY c.Data_Plecare;

--  Analiza vanzarilor si ocuparii pentru fiecare cursa
SELECT 
    lp.Oras || ' -> ' || ls.Oras AS Ruta,
    TO_CHAR(c.Data_Plecare, 'DD-MM-YYYY') AS Data_Plecare,
    COUNT(b.Id_Bilet) AS Bilete_Vandute,
    st.Nr_Locuri AS Locuri_Total,
    st.Nr_Locuri - COUNT(b.Id_Bilet) AS Locuri_Libere,
    ROUND(COUNT(b.Id_Bilet) * 100.0 / st.Nr_Locuri, 1) || '%' AS Procent_Ocupare,
    SUM(CASE WHEN b.Status = 'cumparat' THEN b.Pret ELSE 0 END) AS Venit_Total_Fara_Reducere,
    SUM(CASE 
        WHEN b.Status = 'cumparat' AND cl.Categorie IN ('student', 'pensionar')
        THEN ROUND(b.Pret * 0.05, 2)
        ELSE 0 
    END) AS Reduceri_Aplicate_Total,
        SUM(CASE 
        WHEN b.Status = 'cumparat' AND cl.Categorie IN ('student', 'pensionar')
        THEN ROUND(b.Pret * 0.95, 2)
        WHEN b.Status = 'cumparat'
        THEN b.Pret
        ELSE 0 
    END) AS Venit_Total_Dupa_Reducere
FROM Curse c
JOIN Locatii lp ON c.Id_Locatie_plecare = lp.Id_Locatie
JOIN Locatii ls ON c.Id_Locatie_sosire = ls.Id_Locatie
JOIN Specificatii_Transport st ON c.Id_Transport = st.Id_Transport
LEFT JOIN Bilete b ON c.Id_Cursa = b.Id_Cursa
LEFT JOIN Clienti cl ON b.Id_client = cl.Id_client 
GROUP BY c.Id_Cursa, lp.Oras, ls.Oras, c.Data_Plecare, st.Nr_Locuri
ORDER BY c.Data_Plecare;

-- Identificarea clientilor si respectiv platilor lor
SELECT 
    cl.Nume_Client || ' ' || cl.Prenume_Client AS Nume_Client,
    cl.Categorie,
    COUNT(b.Id_Bilet) AS Numar_Bilete,
    SUM(CASE 
        WHEN cl.Categorie IN ('student', 'pensionar') 
        THEN ROUND(b.Pret * 0.95, 2)
        ELSE b.Pret 
    END) AS Total_Cheltuit_Dupa_Reducere,
    SUM(CASE 
        WHEN cl.Categorie IN ('student', 'pensionar') 
        THEN ROUND(b.Pret * 0.05, 2)
        ELSE 0 
    END) AS Reduceri_Aplicate,
    ROUND(AVG(CASE 
        WHEN cl.Categorie IN ('student', 'pensionar') 
        THEN ROUND(b.Pret * 0.95, 2)
        ELSE b.Pret 
    END), 2) AS Pret_Mediu_Dupa_Reducere
FROM Clienti cl
JOIN Bilete b ON cl.Id_client = b.Id_client
WHERE b.Status = 'cumparat'
GROUP BY cl.Id_client, cl.Nume_Client, cl.Prenume_Client, cl.Categorie
ORDER BY Numar_Bilete DESC, Total_Cheltuit_Dupa_Reducere DESC;


-- Afisarea locurilor libere pentru cursele din 10 ian pe 20 ian
SELECT 
    lp.Oras || ' -> ' || ls.Oras AS Ruta,
    TO_CHAR(c.Data_Plecare, 'DD-MM-YYYY HH24:MI') AS Plecare,
    st.Nr_Locuri - COUNT(b.Id_Bilet) AS Locuri_Libere,
    'De la ' || MIN(b.Pret) || ' RON' AS Pret_Bilet
FROM Curse c
JOIN Locatii lp ON c.Id_Locatie_plecare = lp.Id_Locatie
JOIN Locatii ls ON c.Id_Locatie_sosire = ls.Id_Locatie
JOIN Specificatii_Transport st ON c.Id_Transport = st.Id_Transport
LEFT JOIN Bilete b ON c.Id_Cursa = b.Id_Cursa AND b.Status IN ('cumparat', 'rezervat')
WHERE c.Data_Plecare BETWEEN '10-jan-2025' AND '20-jan-2025'
GROUP BY c.Id_Cursa, lp.Oras, ls.Oras, c.Data_Plecare, st.Nr_Locuri
HAVING st.Nr_Locuri - COUNT(b.Id_Bilet) > 0
ORDER BY c.Data_Plecare;

-- Identificarea rezervarilor care nu au fost inca platite
SELECT 
    b.Id_Bilet,
    cl.Nume_Client || ' ' || cl.Prenume_Client AS Client,
    cl.Adresa_Electronica AS Email,
    b.Loc,
    lp.Oras || ' -> ' || ls.Oras AS Ruta,
    TO_CHAR(c.Data_Plecare, 'DD-MM-YYYY HH24:MI') AS Data_Plecare,
    b.Pret AS Pret_Bilet
FROM Bilete b
JOIN Clienti cl ON b.Id_client = cl.Id_client
JOIN Curse c ON b.Id_Cursa = c.Id_Cursa
JOIN Locatii lp ON c.Id_Locatie_plecare = lp.Id_Locatie
JOIN Locatii ls ON c.Id_Locatie_sosire = ls.Id_Locatie
WHERE b.Status = 'rezervat'
  AND NOT EXISTS (SELECT 1 FROM Plati p WHERE p.Id_Bilet = b.Id_Bilet)
  AND c.Data_Plecare > '10-jan-2025'
ORDER BY c.Data_Plecare;

-- Analiza metodelor de plata preferate si a fluxului de venituri
SELECT 
    p.Tip_Plata AS Metoda_Plata,
    COUNT(*) AS Numar_Tranzactii,
    SUM(b.Pret) AS Suma_Totala,
    ROUND(AVG(b.Pret), 2) AS Valoare_Medie_Tranzactie,
    TO_CHAR(MIN(p.Data_Plata), 'DD-MM-YYYY') AS Prima_Tranzactie,
    TO_CHAR(MAX(p.Data_Plata), 'DD-MM-YYYY') AS Ultima_Tranzactie
FROM Plati p
JOIN Bilete b ON p.Id_Bilet = b.Id_Bilet
GROUP BY p.Tip_Plata
ORDER BY Suma_Totala DESC;

-- Analiza performantei soferilor si a vehiculelor utilizate
SELECT 
    s.Nume || ' ' || s.Prenume AS Sofer,
    s.Experienta || ' ani' AS Experienta,
    COUNT(DISTINCT c.Id_Cursa) AS Numar_Curse,
    COUNT(DISTINCT b.Id_Bilet) AS Pasageri_Transportati,
    t.Tip AS Tip_Vehicul,
    st.Nr_Inmatriculare
FROM Soferi s
JOIN Curse c ON s.Id_Sofer = c.Id_Sofer
JOIN Transport t ON c.Id_Transport = t.Id_Transport
JOIN Specificatii_Transport st ON t.Id_Transport = st.Id_Transport
LEFT JOIN Bilete b ON c.Id_Cursa = b.Id_Cursa
GROUP BY s.Id_Sofer, s.Nume, s.Prenume, s.Experienta, t.Tip, st.Nr_Inmatriculare
ORDER BY Numar_Curse DESC;



--Validarea 
-- 1. PK VIOLATION - Id_Bilet duplicat
INSERT INTO Bilete (Id_Bilet, Pret, Loc, Status, Id_client, Id_Cursa) VALUES (1, 100, '10A', 'cumparat', 1, 1);
--ORA-00001: unique constraint (RO_A285_SQL_S54.BILETE_PK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 2. NN VIOLATION - Pret lipsa
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (NULL, '10A', 'cumparat', 1, 1);
--ORA-01400: cannot insert NULL into ("RO_A285_SQL_S54"."BILETE"."PRET")
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 3. UK VIOLATION - Loc duplicat in aceeasi cursa
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '1A', 'cumparat', 2, 1);
--ORA-00001: unique constraint (RO_A285_SQL_S54.BILETE_LOC_UQ) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 4. UK VIOLATION - Email duplicat
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie) VALUES ('Alt', 'Client', 'maria.dinu@email.com', 'normal');
--ORA-00001: unique constraint (RO_A285_SQL_S54.CLIENTI_ADRESA_ELECTRONICA_UK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 5. CK VIOLATION - Email format invalid
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie) VALUES ('Alt', 'Client', 'maria.dinu.email.com', 'normal');
--ORA-02290: check constraint (RO_A285_SQL_S54.CLIENTI_ADRESA_ELECTRONICA_CK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 6. CK VIOLATION - Pret negativ
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (-50, '10A', 'cumparat', 1, 1);
--ORA-02290: check constraint (RO_A285_SQL_S54.BILETE_PRET_CK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 7. CK VIOLATION - Status invalid
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (100, '10A', 'procurat', 1, 1);
--ORA-02290: check constraint (RO_A285_SQL_S54.BILETE_STATUS_CK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 8. CK VIOLATION - Categorie invalida
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie) VALUES ('Test', 'Test', 'test@test.com', 'rich milliionaire');
--ORA-02290: check constraint (RO_A285_SQL_S54.CLIENTI_CATEGORIE_CK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 9. FK VIOLATION - Client inexistent
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (100, '10A', 'cumparat', 999, 1);
--ORA-02291: integrity constraint (RO_A285_SQL_S54.BILETE_CLIENTI_FK) violated - parent key not found
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 10. FK VIOLATION - Cursa inexistenta
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (100, '10A', 'cumparat', 1, 999);
--ORA-02291: integrity constraint (RO_A285_SQL_S54.BILETE_CURSA_FK) violated - parent key not found
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 11. FK VIOLATION - Bilet inexistent pentru plata
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (999, 'card', SYSDATE);
--ORA-02291: integrity constraint (RO_A285_SQL_S54.BILET_PLATA_FK) violated - parent key not found
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 14. CK VIOLATION - Tip plata invalid
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (2, 'cripto', SYSDATE);
--ORA-02290: check constraint (RO_A285_SQL_S54.PLATI_TIP_PLATA_CK) violated
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 15. NN VIOLATION - Nume sofer lipsa
INSERT INTO Soferi (Nume, Prenume, Experienta) VALUES (NULL, 'Test', 5);
--ORA-01400: cannot insert NULL into ("RO_A285_SQL_S54"."SOFERI"."NUME")
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 16. NN VIOLATION - Prenume client lipsa
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie) VALUES ('Test', NULL, 'test@test.com', 'normal');
--ORA-01400: cannot insert NULL into ("RO_A285_SQL_S54"."CLIENTI"."PRENUME_CLIENT")
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 17. TRG VIOLATION - Data platii incorecta
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) 
VALUES (2, 'card', DATE '2026-01-01');
--ORA-20001: Data Invalida: 01.01.2026 00:00:00trebuie sa fie mai mica decat data curenta
--ORA-06512: at "RO_A285_SQL_S54.TRG_PLATI_BRIU", line 4
--ORA-04088: error during execution of trigger 'RO_A285_SQL_S54.TRG_PLATI_BRIU'
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 18. TRG VIOLATION - Data cursei incorecta
INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (1, 1, 1, 2, 180, DATE '2020-01-01');
--ORA-20001: Data Invalida: 01.01.2020 00:00:00 trebuie sa fie mai mare decat data curenta.
--ORA-06512: at "RO_A285_SQL_S54.TRG_CURSE_BRIU", line 4
--ORA-04088: error during execution of trigger 'RO_A285_SQL_S54.TRG_CURSE_BRIU'
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 19. TRG VIOLATION - Data inregistrarii incorecta
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Test', 'Future', 'future@test.com', 'normal', DATE '2026-01-01');
--ORA-20001: Data invalida: 01.01.2026 00:00:00 trebuie sa fie mai mica decat data curenta.
--ORA-06512: at "RO_A285_SQL_S54.TRG_CLIENTI_BRIU", line 4
--ORA-04088: error during execution of trigger 'RO_A285_SQL_S54.TRG_CLIENTI_BRIU'
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 20. DELETE RESTRICT - Client cu bilete
DELETE FROM Clienti WHERE Id_client = 1;
--ORA-02292: integrity constraint (RO_A285_SQL_S54.BILETE_CLIENTI_FK) violated - child record found
--ORA-06512: at "SYS.DBMS_SQL", line 1721

-- 21. DELETE RESTRICT - Cursa cu bilete
DELETE FROM Curse WHERE Id_Cursa = 1;
