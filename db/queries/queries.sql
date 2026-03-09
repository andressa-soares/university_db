-- Queries de demonstração para o Sistema Acadêmico
-- Estas consultas demonstram como o modelo responde perguntas do domínio acadêmico

-- 1. Quantidade de alunos matriculados por curso
SELECT 
    c.nome AS curso,
    COUNT(a.id) AS quantidade_alunos
FROM curso c
LEFT JOIN aluno a ON a.curso_id = c.id
GROUP BY c.id, c.nome
ORDER BY quantidade_alunos DESC;


-- 2. Histórico acadêmico de um aluno
SELECT
    a.nome AS aluno,
    d.codigo AS codigo_disciplina,
    d.nome AS disciplina,
    t.codigo AS turma,
    pl.ano,
    pl.semestre,
    m.nota_1,
    m.nota_2,
    m.nota_3,
    m.frequencia,
    m.status
FROM matricula m
JOIN aluno a ON a.id = m.aluno_id
JOIN turma t ON t.id = m.turma_id
JOIN disciplina d ON d.id = t.disciplina_id
JOIN periodo_letivo pl ON pl.id = t.periodo_letivo_id
WHERE a.id = 1
ORDER BY pl.ano, pl.semestre, d.nome;


-- 3. Média de desempenho por disciplina
SELECT
    d.codigo AS codigo_disciplina,
    d.nome AS disciplina,
    ROUND(AVG((m.nota_1 + m.nota_2 + m.nota_3) / 3.0), 2) AS media_geral
FROM matricula m
JOIN turma t ON t.id = m.turma_id
JOIN disciplina d ON d.id = t.disciplina_id
WHERE m.nota_1 IS NOT NULL
  AND m.nota_2 IS NOT NULL
  AND m.nota_3 IS NOT NULL
GROUP BY d.codigo, d.nome
ORDER BY media_geral DESC;


-- 4. Professor com maior quantidade de alunos em turmas
SELECT
    p.nome AS professor,
    COUNT(m.aluno_id) AS total_alunos
FROM professor p
JOIN turma t ON t.professor_id = p.id
LEFT JOIN matricula m ON m.turma_id = t.id
GROUP BY p.id, p.nome
ORDER BY total_alunos DESC;


-- 5. Alunos com baixa frequência
SELECT
    a.nome AS aluno,
    d.nome AS disciplina,
    t.codigo AS turma,
    m.frequencia,
    m.status
FROM matricula m
JOIN aluno a ON a.id = m.aluno_id
JOIN turma t ON t.id = m.turma_id
JOIN disciplina d ON d.id = t.disciplina_id
WHERE m.frequencia < 75
ORDER BY m.frequencia ASC, a.nome;


-- 6. Alunos que concluíram todas as disciplinas do curso
SELECT
    a.id,
    a.nome,
    c.nome AS curso
FROM aluno a
JOIN curso c ON c.id = a.curso_id
WHERE NOT EXISTS (
    SELECT 1
    FROM grade_curricular gc
    WHERE gc.curso_id = a.curso_id
      AND NOT EXISTS (
          SELECT 1
          FROM matricula m
          JOIN turma t ON t.id = m.turma_id
          WHERE m.aluno_id = a.id
            AND t.disciplina_id = gc.disciplina_id
            AND m.status = 'aprovado'
      )
);
