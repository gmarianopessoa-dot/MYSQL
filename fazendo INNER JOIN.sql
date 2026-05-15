CREATE DATABASE joins;
USE joins;

CREATE TABLE tbl_alunos(
id_aluno INT AUTO_INCREMENT PRIMARY KEY,
nome_aluno VARCHAR (100) NOT NULL,
telefone_aluno VARCHAR (20),
curso_aluno INT);

CREATE TABLE tbl_cursos(
id_curso INT AUTO_INCREMENT PRIMARY KEY,
nome_curso VARCHAR (100) NOT NULL,
coord_curso INT); 

CREATE TABLE tbl_coordenadores(
id_coordenador INT AUTO_INCREMENT PRIMARY KEY,
nome_coordenador VARCHAR (100) NOT NULL);

ALTER TABLE tbl_cursos ADD CONSTRAINT FOREIGN KEY (coord_curso) 
REFERENCES tbl_coordenadores (id_coordenador);

ALTER TABLE tbl_alunos ADD CONSTRAINT FOREIGN KEY (curso_aluno)
REFERENCES tbl_cursos (id_curso);

INSERT INTO tbl_coordenadores (nome_coordenador) VALUES
('Osvaldo'), ('Paula'), ('Diogo'), ('Vania'), ('Esther');

INSERT INTO tbl_cursos (nome_curso, coord_curso) VALUES
('GTI',1), ('ADS', 1), ('EDF',5), ('PSI', 2), ('ADM',3),
('CDC',1), ('ENF', 4), ('ODO',4), ('RH', 5), ('ENG',2);
INSERT INTO tbl_alunos (nome_aluno, telefone_aluno, curso_aluno) VALUES
('Bruce Weyne', '(11) 93445-1800', 3),
('Sofia Pereira', '(11) 93545-1800', 5),
('Luiz Gustavo', '(11) 93235-1800', 9),
('Henry Mariano', '(11) 93145-1800', 8),
('Murilo Mariano', '(11) 93945-1800', 4),
('Bernado Mariano', '(11) 93045-1800', 3),
('Cristiano Pessoa', '(11) 93645-1800', 2),
('Bruna Mariano', '(11) 93745-1800', 1),
('Ester Pereira', '(11) 92445-1800', 1);

SELECT tbl_alunos.nome_aluno, tbl_cursos.nome_curso 
FROM tbl_alunos
INNER JOIN tbl_cursos ON tbl_alunos.curso_aluno = tbl_cursos.id_curso;

SELECT tbl_cursos.nome_curso, tbl_coordenadores.nome_coordenador, tbl_alunos.nome_aluno FROM tbl_cursos INNER JOIN tbl_coordenadores 
ON  tbl_cursos.coord_curso = tbl_coordenadores.id_coordenador INNER JOIN tbl_alunos ON tbl_alunos.curso_aluno = tbl_cursos.id_curso
WHERE nome_aluno NOT LIKE '@k@' ORDER BY nome_curso;

