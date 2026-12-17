CREATE TABLE proyek(
id SERIAL PRIMARY KEY,
nama TEXT UNIQUE NOT NULL
);

CREATE TABLE developer(
id SERIAL PRIMARY KEY,
nama TEXT NOT NULL
CHECK (trim (nama)<>''),
id_proyek INT NOT NULL
REFERENCES proyek(id),
status_kontrak TEXT NOT NULL
CHECK (trim (status_kontrak)<>'')
);

INSERT INTO proyek (nama)
VALUES
('Web Company Profile'),
('Sistem Parkir QR'),
('IOT Agriculture App'),
(' E-Commerce Startup'),
(' AI Fraud Detection');

INSERT INTO developer (nama, id_proyek, status_kontrak)
VALUES
('Nabila, 12, selesai'),
('Dinda, 56, belum'),
('Andi,78, selesai'),
('Boy, 98,selesai'),
('Dimas, 88, belum');

SELECT * FROM proyek;
SELECT * FROM developer;

