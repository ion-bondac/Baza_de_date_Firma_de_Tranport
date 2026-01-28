--Inserare in Transport
INSERT INTO Transport (Tip) VALUES ('Autobuz');
INSERT INTO Transport (Tip) VALUES ('Microbuz');
INSERT INTO Transport (Tip) VALUES ('Autocar');
INSERT INTO Transport (Tip) VALUES ('Mini-bus');
INSERT INTO Transport (Tip) VALUES ('Van');


--Inserare in Specificatii transport
INSERT INTO Specificatii_Transport (Id_Transport, Nr_Inmatriculare, An_Fabricare, Nr_Locuri, Stare, Descriere) 
VALUES (1, 'B101ABC', 2020, 50, 'operational', 'Autobuz Mercedes, aer conditionat, Wi-Fi');

INSERT INTO Specificatii_Transport (Id_Transport, Nr_Inmatriculare, An_Fabricare, Nr_Locuri, Stare, Descriere) 
VALUES (2, 'B202XYZ', 2022, 20, 'operational', 'Microbuz Ford Transit, navigatie GPS');

INSERT INTO Specificatii_Transport (Id_Transport, Nr_Inmatriculare, An_Fabricare, Nr_Locuri, Stare, Descriere) 
VALUES (3, 'B303DEF', 2019, 60, 'in service', 'Autocar Volvo - in revizie tehnica');

INSERT INTO Specificatii_Transport (Id_Transport, Nr_Inmatriculare, An_Fabricare, Nr_Locuri, Stare, Descriere) 
VALUES (4, 'B404GHI', 2023, 15, 'operational', 'Mini-bus Renault, sistem audio');

INSERT INTO Specificatii_Transport (Id_Transport, Nr_Inmatriculare, An_Fabricare, Nr_Locuri, Stare, Descriere) 
VALUES (5, 'B505JKL', 2021, 8, 'operational', 'Van pentru transport rapid');


--Inserare Locatii
INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Bucuresti', 'Gara de Nord - principal punct de plecare', 'Bulevardul Garii de Nord 2');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Constanta', 'Autogara Sud - langa port', 'Strada Aurel Vlaicu 150');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Brasov', 'Autogara 1 - centru oras', 'Calea Bucuresti 4');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Cluj-Napoca', 'Autogara Beta - zona industriala', 'Strada Bucegi 4-6');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Iasi', 'Autogara Centrala', 'Bulevardul Socola 42');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Timisoara', 'Autogara Normandia', 'Strada Gheorghe Doja 14');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Sibiu', 'Autogara Turnisor', 'Strada Turnisor 62');

INSERT INTO Locatii (Oras, Descriere, Adresa) 
VALUES ('Craiova', 'Autogara Pelendava', 'Strada 1 Decembrie 1918 31');

--Inserare in Soferi 
INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Popescu', 'Ion', 10);

INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Ionescu', 'Vasile', 5);

INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Georgescu', 'Mihai', 8);

INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Dumitrescu', 'Ana', 3);

INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Stanciu', 'Gabriel', 12);

INSERT INTO Soferi (Nume, Prenume, Experienta) 
VALUES ('Florea', 'Elena', 6);

--Inserare in Curse
INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (1, 1, 1, 2, 180, SYSDATE + 8);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (2, 2, 3, 4, 240, SYSDATE + 9);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (1, 3, 2, 3, 150, SYSDATE + 10);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (3, 4, 1, 5, 360, SYSDATE + 11);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (4, 5, 4, 6, 300, SYSDATE + 12);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (2, 6, 5, 7, 270, SYSDATE + 13);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (5, 1, 6, 8, 330, SYSDATE + 14);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (1, 2, 7, 1, 210, SYSDATE + 15);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (3, 3, 8, 3, 285, SYSDATE + 16);

INSERT INTO Curse (Id_Transport, Id_Sofer, Id_Locatie_plecare, Id_Locatie_sosire, Durata_minute, Data_Plecare) 
VALUES (4, 4, 2, 4, 195, SYSDATE + 17);

--Inserare in Clienti
INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Dinu', 'Maria', 'maria.dinu@email.com', 'student', DATE '2025-01-10');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Stanescu', 'Andrei', 'andrei.stanescu@email.com', 'normal', DATE '2025-01-11');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Florescu', 'Elena', 'elena.florescu@email.com', 'pensionar', DATE '2025-01-12');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Munteanu', 'Cristian', 'cristian.munteanu@email.com', 'student', DATE '2025-01-13');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Iorga', 'Ioana', 'ioana.iorga@email.com', 'normal', DATE '2025-01-14');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Badea', 'Mihai', 'mihai.badea@email.com', 'pensionar', DATE '2025-01-15');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Stancu', 'Ana-Maria', 'ana.stancu@email.com', 'student', DATE '2025-01-16');

INSERT INTO Clienti (Nume_Client, Prenume_Client, Adresa_Electronica, Categorie, Data_inregistrarii) 
VALUES ('Radu', 'Alexandru', 'alex.radu@email.com', 'normal', DATE '2025-01-17');

--Inserare in Bilete
-- Cursa Bucuresti - Constanta
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '1A', 'cumparat', 1, 1);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '2A', 'rezervat', 2, 1);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '3A', 'cumparat', 3, 1);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '4A', 'cumparat', 4, 1);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (80, '5A', 'rezervat', 5, 1);

--Cursa Brasov - Cluj
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (120, '1A', 'cumparat', 6, 2);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (120, '2A', 'cumparat', 7, 2);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (120, '1B', 'rezervat', 8, 2);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (120, '2B', 'cumparat', 1, 2);

--Cursa Bucuresti -Iasi
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (150, '1A', 'cumparat', 4, 4);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (150, '2A', 'rezervat', 5, 4);

--Cursa Cluj - Timisoara
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (110, '1A', 'cumparat', 6, 5);
INSERT INTO Bilete (Pret, Loc, Status, Id_client, Id_Cursa) VALUES (110, '2A', 'cumparat', 7, 5);


--Inserare in Plati
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (1, 'card', SYSDATE - 5);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (3, 'cash', SYSDATE - 4);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (4, 'transfer', SYSDATE - 3);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (6, 'card', SYSDATE - 3);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (7, 'card', SYSDATE - 2);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (9, 'cash', SYSDATE - 2);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (10, 'card', SYSDATE - 1);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (11, 'transfer', SYSDATE - 1);
INSERT INTO Plati (Id_Bilet, Tip_Plata, Data_Plata) VALUES (13, 'card', SYSDATE-2);
