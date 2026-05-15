/*CREATE DATABASE aluno_1254;*/
USE aluno_1254;

/*tbl_alunoCREATE TABLE tbl_aluno(
id_aluno INT AUTO_INCREMENT PRIMARY KEY,
nome_aluno VARCHAR (100),
tel_aluno VARCHAR (20),
dt_nas_aluno DATE,
endereco_aluno VARCHAR (100)
);*/

/*INSERT INTO tbl_aluno
(nome_aluno, tel_aluno, dt_nas_aluno, endereco_aluno)
VALUES
('Luiz', '11968755411', '2006-12-12', 'jardim maria rosa'),
('Gustavo', '11987754211', '2007-07-18', 'Intercap'),
('caio', '11968755233', '2005-09-20', 'pitangueiras');

ALTER TABLE tbl_aluno ADD cpf_aluno VARCHAR (100);
ALTER TABLE tbl_aluno DROP cpf_aluno;

UPDATE tbl_aluno SET dt_nas_aluno = '2006-12-12' WHERE id_aluno = 9;
DELETE FROM tbl_aluno WHERE id_aluno = ;
DELETE FROM tbl_aluno WHERE id_aluno = 9;
ALTER TABLE tbl_aluno CHANGE tel_aluno tel_aluno VARCHAR (25);*/
UPDATE tbl_aluno SET dt_nas_aluno = NULL WHERE id_aluno = 2;



DESCRIBE tbl_aluno;
SELECT * FROM tbl_aluno;


