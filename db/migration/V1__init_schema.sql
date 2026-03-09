CREATE TYPE grau_academico AS ENUM (
    'bacharelado',
    'licenciatura',
    'tecnologo'
);

CREATE TYPE area_conhecimento AS ENUM (
    'exatas',
    'humanas',
    'biologicas',
    'tecnologicas'
);

CREATE TYPE turno_curso AS ENUM (
    'manha',
    'tarde',
    'noite',
    'integral'
);

CREATE TYPE status_aluno AS ENUM (
    'cursando',
    'trancado',
    'formado',
    'cancelado'
);

CREATE TYPE status_matricula AS ENUM (
    'matriculado',
    'aprovado',
    'reprovado',
    'trancado',
    'cancelado'
);

CREATE TYPE titulacao_professor AS ENUM (
    'graduacao',
    'especializacao',
    'mestrado',
    'doutorado',
    'pos_doutorado'
);

CREATE TABLE curso (
                       id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       nome VARCHAR(150) NOT NULL,
                       duracao INTEGER NOT NULL,
                       turno turno_curso NOT NULL,
                       grau_academico grau_academico NOT NULL,
                       area_conhecimento area_conhecimento NOT NULL
);

CREATE TABLE aluno (
                       id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       nome VARCHAR(150) NOT NULL,
                       cpf VARCHAR(14) NOT NULL UNIQUE,
                       email VARCHAR(150) NOT NULL UNIQUE,
                       telefone VARCHAR(20),
                       data_matricula DATE NOT NULL,
                       status status_aluno NOT NULL,
                       curso_id INTEGER NOT NULL,
                       CONSTRAINT fk_aluno_curso
                           FOREIGN KEY (curso_id) REFERENCES curso(id)
);

CREATE TABLE professor (
                           id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                           nome VARCHAR(150) NOT NULL,
                           cpf VARCHAR(14) NOT NULL UNIQUE,
                           email VARCHAR(150) NOT NULL UNIQUE,
                           telefone VARCHAR(20),
                           titulacao titulacao_professor NOT NULL,
                           area_atuacao VARCHAR(100) NOT NULL
);

CREATE TABLE disciplina (
                            id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            codigo VARCHAR(20) NOT NULL UNIQUE,
                            nome VARCHAR(150) NOT NULL,
                            carga_horaria INTEGER NOT NULL
);

CREATE TABLE periodo_letivo (
                                id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                ano INTEGER NOT NULL,
                                semestre INTEGER NOT NULL,
                                CONSTRAINT uq_periodo_letivo UNIQUE (ano, semestre),
                                CONSTRAINT chk_periodo_letivo_semestre CHECK (semestre IN (1, 2))
);

CREATE TABLE turma (
                       id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       codigo VARCHAR(20) NOT NULL UNIQUE,
                       professor_id INTEGER NOT NULL,
                       disciplina_id INTEGER NOT NULL,
                       periodo_letivo_id INTEGER NOT NULL,
                       CONSTRAINT fk_turma_professor
                           FOREIGN KEY (professor_id) REFERENCES professor(id),
                       CONSTRAINT fk_turma_disciplina
                           FOREIGN KEY (disciplina_id) REFERENCES disciplina(id),
                       CONSTRAINT fk_turma_periodo_letivo
                           FOREIGN KEY (periodo_letivo_id) REFERENCES periodo_letivo(id)
);

CREATE TABLE grade_curricular (
                                  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                  curso_id INTEGER NOT NULL,
                                  disciplina_id INTEGER NOT NULL,
                                  periodo INTEGER NOT NULL,
                                  CONSTRAINT fk_grade_curricular_curso
                                      FOREIGN KEY (curso_id) REFERENCES curso(id),
                                  CONSTRAINT fk_grade_curricular_disciplina
                                      FOREIGN KEY (disciplina_id) REFERENCES disciplina(id),
                                  CONSTRAINT uq_grade_curricular UNIQUE (curso_id, disciplina_id)
);

CREATE TABLE matricula (
                           id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                           aluno_id INTEGER NOT NULL,
                           turma_id INTEGER NOT NULL,
                           frequencia NUMERIC(5,2),
                           nota_1 NUMERIC(5,2),
                           nota_2 NUMERIC(5,2),
                           nota_3 NUMERIC(5,2),
                           status status_matricula NOT NULL,
                           CONSTRAINT fk_matricula_aluno
                               FOREIGN KEY (aluno_id) REFERENCES aluno(id),
                           CONSTRAINT fk_matricula_turma
                               FOREIGN KEY (turma_id) REFERENCES turma(id),
                           CONSTRAINT uq_matricula UNIQUE (aluno_id, turma_id),
                           CONSTRAINT chk_matricula_frequencia CHECK (frequencia IS NULL OR (frequencia >= 0 AND frequencia <= 100)),
                           CONSTRAINT chk_matricula_nota_1 CHECK (nota_1 IS NULL OR (nota_1 >= 0 AND nota_1 <= 10)),
                           CONSTRAINT chk_matricula_nota_2 CHECK (nota_2 IS NULL OR (nota_2 >= 0 AND nota_2 <= 10)),
                           CONSTRAINT chk_matricula_nota_3 CHECK (nota_3 IS NULL OR (nota_3 >= 0 AND nota_3 <= 10))
);

INSERT INTO curso (nome, duracao, turno, grau_academico, area_conhecimento)
VALUES
    ('Análise e Desenvolvimento de Sistemas', 6, 'noite', 'tecnologo', 'tecnologicas'),
    ('Engenharia Civil', 10, 'integral', 'bacharelado', 'exatas'),
    ('Pedagogia', 8, 'manha', 'licenciatura', 'humanas');

INSERT INTO professor (nome, cpf, email, telefone, titulacao, area_atuacao)
VALUES
    ('Carlos Silva', '11111111111', 'carlos.silva@faculdade.edu', '11999990001', 'mestrado', 'Banco de Dados'),
    ('Fernanda Souza', '22222222222', 'fernanda.souza@faculdade.edu', '11999990002', 'doutorado', 'Estruturas'),
    ('Ricardo Almeida', '33333333333', 'ricardo.almeida@faculdade.edu', '11999990003', 'especializacao', 'Programação');

INSERT INTO disciplina (codigo, nome, carga_horaria)
VALUES
    ('BD101', 'Banco de Dados', 80),
    ('ENG201', 'Estruturas de Concreto', 80),
    ('PRG101', 'Algoritmos e Programação', 60),
    ('CAL101', 'Cálculo I', 80);

INSERT INTO periodo_letivo (ano, semestre)
VALUES
    (2025, 1),
    (2025, 2),
    (2026, 1);

INSERT INTO aluno (nome, cpf, email, telefone, data_matricula, status, curso_id)
VALUES
    ('João Pereira', '44444444444', 'joao.pereira@email.com', '11999990004', '2025-02-10', 'cursando', 1),
    ('Maria Costa', '55555555555', 'maria.costa@email.com', '11999990005', '2025-02-10', 'cursando', 1),
    ('Pedro Santos', '66666666666', 'pedro.santos@email.com', '11999990006', '2024-02-10', 'cursando', 2);

INSERT INTO grade_curricular (curso_id, disciplina_id, periodo)
VALUES
    (1, 1, 3),
    (1, 3, 1),
    (2, 2, 6),
    (2, 4, 1);

INSERT INTO turma (codigo, professor_id, disciplina_id, periodo_letivo_id)
VALUES
    ('BD101-A', 1, 1, 1),
    ('PRG101-A', 3, 3, 1),
    ('CAL101-A', 2, 4, 1);

INSERT INTO matricula (aluno_id, turma_id, frequencia, nota_1, nota_2, nota_3, status)
VALUES
    (1, 1, 92.50, 8.50, 7.50, 9.00, 'aprovado'),
    (2, 1, 88.00, 7.00, 6.50, 8.00, 'aprovado'),
    (1, 2, 90.00, 8.00, 7.00, 8.50, 'matriculado'),
    (3, 3, 85.00, 6.00, 7.00, 6.50, 'matriculado');
