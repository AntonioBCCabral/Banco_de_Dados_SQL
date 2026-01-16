CREATE DATABASE faculdade;
USE faculdade;

CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    curso VARCHAR(100)
);
CREATE TABLE professores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    departamento VARCHAR(100)
);
CREATE TABLE disciplinas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    professor_id INT,
    FOREIGN KEY (professor_id) REFERENCES professores(id)
);
CREATE TABLE matriculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT,
    disciplina_id INT,
    FOREIGN KEY (aluno_id) REFERENCES alunos(id),
    FOREIGN KEY (disciplina_id) REFERENCES disciplinas(id)
);
INSERT INTO alunos (nome, idade, curso) VALUES
('Ana Silva', 20, 'Engenharia'),
('Bruno Souza', 22, 'Medicina'),
('Carla Pereira', 19, 'Direito');
INSERT INTO professores (nome, departamento) VALUES
('Dr. João Costa', 'Engenharia'),
('Dra. Maria Lima', 'Medicina');
INSERT INTO disciplinas (nome, professor_id) VALUES
('Cálculo I', 1),
('Anatomia', 2);
INSERT INTO matriculas (aluno_id, disciplina_id) VALUES
(1, 1),
(2, 2),
(3, 1);
-- Consulta para verificar os dados inseridos
SELECT * FROM alunos;
SELECT * FROM professores;
SELECT * FROM disciplinas;
SELECT * FROM matriculas;
-- Fim do arquivo aula_Exercicio_4.sql
-- criar um damp do banco de dados
mysqldump -u root -p faculdade > faculdade_dump.sql;
-- restaurar o banco de dados a partir do dump
-- mysql -u root -p faculdade < faculdade_dump.sql
