DROP DATABASE IF exists taotenshin;
CREATE DATABASE IF NOT EXISTS taotenshin CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE taotenshin;

CREATE TABLE IF NOT EXISTS cargo (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  descricao VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS endereco (
  id INT NOT NULL AUTO_INCREMENT,
  cep VARCHAR(9) NOT NULL,
  logradouro VARCHAR(120) NOT NULL,
  bairro VARCHAR(80) NOT NULL,
  cidade VARCHAR(80) NOT NULL,
  uf VARCHAR(2) NOT NULL,
  numero VARCHAR(10) NOT NULL,
  complemento VARCHAR(60) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS usuario (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(120) NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  email VARCHAR(120) NOT NULL,
  senha VARCHAR(255) NOT NULL,
  data_nascimento DATE NOT NULL,
  ativo TINYINT(1) NOT NULL DEFAULT 1,
  fkEndereco INT NOT NULL,

  PRIMARY KEY (id),

  INDEX fk_usuario_endereco1_idx (fkEndereco ASC) VISIBLE,
  UNIQUE INDEX email_UNIQUE (email ASC) VISIBLE,

  CONSTRAINT fk_usuario_endereco1
    FOREIGN KEY (fkEndereco)
    REFERENCES endereco (id)
);

CREATE TABLE IF NOT EXISTS funcionario (
  id INT NOT NULL AUTO_INCREMENT,
  fkUsuario INT NOT NULL,
  fkCargo INT NOT NULL,

  PRIMARY KEY (id, fkUsuario),

  INDEX fkCargo (fkCargo ASC) VISIBLE,
  INDEX fk_funcionario_usuario1_idx (fkUsuario ASC) VISIBLE,

  CONSTRAINT funcionario_ibfk_1
    FOREIGN KEY (fkCargo)
    REFERENCES cargo (id),

  CONSTRAINT fk_funcionario_usuario1
    FOREIGN KEY (fkUsuario)
    REFERENCES usuario (id)
);

CREATE TABLE IF NOT EXISTS agenda_excecao (
  id INT NOT NULL AUTO_INCREMENT,
  fkFuncionario INT NOT NULL,
  data DATE NOT NULL,
  hora_inicio TIME NULL DEFAULT NULL,
  hora_fim TIME NULL DEFAULT NULL,
  disponivel TINYINT(1) NULL DEFAULT '1',

  PRIMARY KEY (id),

  INDEX fkFuncionario (fkFuncionario ASC) VISIBLE,

  CONSTRAINT agenda_excecao_ibfk_1
    FOREIGN KEY (fkFuncionario)
    REFERENCES funcionario (id)
);

CREATE TABLE IF NOT EXISTS agenda_funcionario (
  id INT NOT NULL AUTO_INCREMENT,
  fkFuncionario INT NOT NULL,
  dia_semana INT NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fim TIME NOT NULL,

  PRIMARY KEY (id),

  INDEX fkFuncionario (fkFuncionario ASC) VISIBLE,

  CONSTRAINT agenda_funcionario_ibfk_1
    FOREIGN KEY (fkFuncionario)
    REFERENCES funcionario (id)
);

CREATE TABLE IF NOT EXISTS cliente (
  id INT NOT NULL AUTO_INCREMENT,
  fkUsuario INT NOT NULL,
  observacao VARCHAR(255) NULL DEFAULT NULL,

  PRIMARY KEY (id, fkUsuario),

  INDEX fk_cliente_usuario1_idx (fkUsuario ASC) VISIBLE,

  CONSTRAINT fk_cliente_usuario1
    FOREIGN KEY (fkUsuario)
    REFERENCES usuario (id)
);

CREATE TABLE IF NOT EXISTS sala (
  id INT NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(255) NULL DEFAULT NULL,

  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS status (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,

  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS agendamento (
  id INT NOT NULL AUTO_INCREMENT,
  data_hora_inicio DATETIME NOT NULL,
  data_hora_fim DATETIME NOT NULL,
  observacao VARCHAR(255) NULL DEFAULT NULL,
  fkCliente INT NOT NULL,
  fkSala INT NOT NULL,
  fkStatus INT NOT NULL,

  PRIMARY KEY (id),

  INDEX fkCliente (fkCliente ASC) VISIBLE,
  INDEX fkSala (fkSala ASC) VISIBLE,
  INDEX fk_agendamento_status1_idx (fkStatus ASC) VISIBLE,

  CONSTRAINT agendamento_ibfk_1
    FOREIGN KEY (fkCliente)
    REFERENCES cliente (id),

  CONSTRAINT agendamento_ibfk_3
    FOREIGN KEY (fkSala)
    REFERENCES sala (id),

  CONSTRAINT fk_agendamento_status1
    FOREIGN KEY (fkStatus)
    REFERENCES status (id)
);

CREATE TABLE IF NOT EXISTS funcionario_agendamento (
  fkFuncionario INT NOT NULL,
  fkAgendamento INT NOT NULL,

  PRIMARY KEY (fkFuncionario, fkAgendamento),

  INDEX fk_funcionario_agendamento_funcionario_idx (fkFuncionario ASC) VISIBLE,
  INDEX fk_funcionario_agendamento_agendamento_idx (fkAgendamento ASC) VISIBLE,

  CONSTRAINT fk_funcionario_agendamento_funcionario
    FOREIGN KEY (fkFuncionario)
    REFERENCES funcionario (id),

  CONSTRAINT fk_funcionario_agendamento_agendamento
    FOREIGN KEY (fkAgendamento)
    REFERENCES agendamento (id)
);

CREATE TABLE IF NOT EXISTS servico (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  descricao VARCHAR(255) NOT NULL,
  tempoMedio INT NULL DEFAULT NULL,

  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS atendimento_servico (
  id INT NOT NULL AUTO_INCREMENT,
  valor_unitario DECIMAL(10,2) NOT NULL,
  fkServico INT NOT NULL,
  fkAgendamento INT NOT NULL,
  descricao VARCHAR(255) NULL DEFAULT NULL,
  observacoes VARCHAR(255) NULL DEFAULT NULL,

  PRIMARY KEY (id),

  INDEX fkServico (fkServico ASC) VISIBLE,
  INDEX fk_atendimento_servico_agendamento1_idx (fkAgendamento ASC) VISIBLE,

  CONSTRAINT atendimento_servico_ibfk_2
    FOREIGN KEY (fkServico)
    REFERENCES servico (id),

  CONSTRAINT fk_atendimento_servico_agendamento1
    FOREIGN KEY (fkAgendamento)
    REFERENCES agendamento (id)
);

CREATE TABLE IF NOT EXISTS especialidade (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(60) NOT NULL,

  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS especialidade_servico (
  fkEspecialidade INT NOT NULL,
  fkServico INT NOT NULL,

  PRIMARY KEY (fkEspecialidade, fkServico),

  INDEX fkServico (fkServico ASC) VISIBLE,

  CONSTRAINT especialidadeservico_ibfk_1
    FOREIGN KEY (fkEspecialidade)
    REFERENCES especialidade (id),

  CONSTRAINT especialidadeservico_ibfk_2
    FOREIGN KEY (fkServico)
    REFERENCES servico (id)
);

CREATE TABLE IF NOT EXISTS funcionario_especialidade (
  fkFuncionario INT NOT NULL,
  fkEspecialidade INT NOT NULL,

  PRIMARY KEY (fkFuncionario, fkEspecialidade),

  INDEX fkEspecialidade (fkEspecialidade ASC) VISIBLE,

  CONSTRAINT funcionario_especialidade_ibfk_1
    FOREIGN KEY (fkFuncionario)
    REFERENCES funcionario (id),

  CONSTRAINT funcionario_especialidade_ibfk_2
    FOREIGN KEY (fkEspecialidade)
    REFERENCES especialidade (id)
);

CREATE TABLE IF NOT EXISTS permissoes (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  descricao VARCHAR(255) NOT NULL,

  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS permissoes_cargo (
  fkPermissoes INT NOT NULL,
  fkCargo INT NOT NULL,

  PRIMARY KEY (fkPermissoes, fkCargo),

  INDEX fkCargo (fkCargo ASC) VISIBLE,

  CONSTRAINT permissoescargo_ibfk_1
    FOREIGN KEY (fkPermissoes)
    REFERENCES permissoes (id),

  CONSTRAINT permissoescargo_ibfk_2
    FOREIGN KEY (fkCargo)
    REFERENCES cargo (id)
);

CREATE TABLE IF NOT EXISTS sala_servico (
  fkSala INT NOT NULL,
  fkServico INT NOT NULL,

  PRIMARY KEY (fkSala, fkServico),

  INDEX fk_sala_has_servico_servico1_idx (fkServico ASC) VISIBLE,
  INDEX fk_sala_has_servico_sala1_idx (fkSala ASC) VISIBLE,

  CONSTRAINT fk_sala_has_servico_sala1
    FOREIGN KEY (fkSala)
    REFERENCES sala (id),

  CONSTRAINT fk_sala_has_servico_servico1
    FOREIGN KEY (fkServico)
    REFERENCES servico (id)
);

CREATE TABLE IF NOT EXISTS triagem_pergunta (
  id INT NOT NULL AUTO_INCREMENT,
  texto VARCHAR(500) NOT NULL,
  ordem INT DEFAULT 0,
  raiz TINYINT(1) DEFAULT 0,
  fk_especialidade INT NULL,

  PRIMARY KEY (id),
  INDEX idx_raiz (raiz),
  CONSTRAINT fk_triagem_pergunta_especialidade
    FOREIGN KEY (fk_especialidade)
    REFERENCES especialidade (id)
    ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS triagem_resposta (
  id INT NOT NULL AUTO_INCREMENT,
  fk_pergunta INT NOT NULL,
  resposta ENUM('SIM', 'NAO') NOT NULL,
  fk_proxima_pergunta INT NULL,
  fk_especialidade INT NULL,

  PRIMARY KEY (id),
  UNIQUE KEY uk_pergunta_resposta (fk_pergunta, resposta),
  INDEX idx_lookup (fk_pergunta, resposta),
  CONSTRAINT fk_triagem_resposta_pergunta
    FOREIGN KEY (fk_pergunta)
    REFERENCES triagem_pergunta (id)
    ON DELETE CASCADE,
  CONSTRAINT fk_triagem_resposta_proxima
    FOREIGN KEY (fk_proxima_pergunta)
    REFERENCES triagem_pergunta (id)
    ON DELETE SET NULL,
  CONSTRAINT fk_triagem_resposta_especialidade
    FOREIGN KEY (fk_especialidade)
    REFERENCES especialidade (id)
    ON DELETE SET NULL
);



-- ============================================================
-- 1. ENDEREÇO
-- ============================================================

INSERT INTO endereco
(id, cep, logradouro, bairro, cidade, uf, numero, complemento) VALUES

-- Funcionários
(1, '09510-000', 'Rua Amazonas', 'Centro', 'São Caetano do Sul', 'SP', '450', 'Sala 12'),
(2, '09520-100', 'Rua Alegre', 'Santa Paula', 'São Caetano do Sul', 'SP', '280', NULL),
(3, '09530-000', 'Rua Maranhão', 'Santa Paula', 'São Caetano do Sul', 'SP', '190', 'Casa 2'),
(4, '09540-200', 'Avenida Goiás', 'Barcelona', 'São Caetano do Sul', 'SP', '1200', 'Conjunto 4'),
(5, '09560-000', 'Rua Visconde de Inhaúma', 'Oswaldo Cruz', 'São Caetano do Sul', 'SP', '310', NULL),

-- Clientes
(6, '09570-200', 'Rua Boa Vista', 'Boa Vista', 'São Caetano do Sul', 'SP', '140', NULL),
(7, '09020-120', 'Rua das Figueiras', 'Jardim', 'Santo André', 'SP', '780', 'Apto 42'),
(8, '09750-100', 'Rua Marechal Deodoro', 'Centro', 'São Bernardo do Campo', 'SP', '250', 'Apto 81'),
(9, '09040-300', 'Avenida Portugal', 'Centro', 'Santo André', 'SP', '600', 'Apto 32'),
(10, '09530-120', 'Rua São Paulo', 'Santa Paula', 'São Caetano do Sul', 'SP', '85', NULL),
(11, '09600-000', 'Rua Kennedy', 'Jardim do Mar', 'São Bernardo do Campo', 'SP', '920', NULL),
(12, '09080-110', 'Rua Catequese', 'Jardim', 'Santo André', 'SP', '450', 'Casa 1'),
(13, '09580-300', 'Rua Peri', 'Santa Maria', 'São Caetano do Sul', 'SP', '175', NULL),
(14, '09720-200', 'Avenida Índico', 'Jardim do Mar', 'São Bernardo do Campo', 'SP', '380', 'Apto 53'),
(15, '09060-100', 'Rua das Monções', 'Jardim', 'Santo André', 'SP', '210', NULL),
(16, '09540-100', 'Rua Tapajós', 'Barcelona', 'São Caetano do Sul', 'SP', '560', 'Apto 22'),
(17, '09710-000', 'Rua Marechal Rondon', 'Centro', 'São Bernardo do Campo', 'SP', '115', NULL);


-- ============================================================
-- 2. CARGO
-- ============================================================

INSERT INTO cargo (id, nome, descricao) VALUES
(1, 'Administrador', 'Gerencia usuários, funcionários, configurações e todas as funcionalidades do sistema.'),
(2, 'Recepcionista', 'Responsável pelo cadastro de pacientes, organização da agenda e gerenciamento dos agendamentos.'),
(3, 'Acupunturista', 'Profissional responsável pela avaliação e realização de procedimentos de acupuntura.'),
(4, 'Terapeuta Integrativo', 'Profissional responsável por atendimentos integrativos, auriculoterapia e terapias complementares.'),
(5, 'Fisioterapeuta', 'Profissional responsável por avaliações funcionais e acompanhamento de reabilitação física.');


-- ============================================================
-- 3. PERMISSÕES
-- ============================================================

INSERT INTO permissoes (id, nome, descricao) VALUES
(1, 'CRUD_USUARIO', 'Cadastrar, consultar, atualizar e remover usuários, funcionários, cargos e permissões.'),
(2, 'CRUD_AGENDAMENTO', 'Gerenciar agendamentos, agendas, especialidades, salas, serviços e status.'),
(3, 'REALIZAR_ATENDIMENTO', 'Consultar informações do atendimento, registrar procedimentos e atualizar informações clínicas.'),
(4, 'CRUD_CLIENTE', 'Cadastrar, consultar, atualizar e gerenciar informações cadastrais dos pacientes.'),
(5, 'CRUD_DASHBOARD', 'Consultar indicadores operacionais, movimentações da agenda e relatórios da clínica.'),
(6, 'GERENCIAR_BACKUP', 'Chamar backup do banco de dados');


-- ============================================================
-- 4. PERMISSÕES_CARGO
-- ============================================================

INSERT INTO permissoes_cargo (fkPermissoes, fkCargo) VALUES

-- Administrador: acesso completo
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),  -- GERENCIAR_BACKUP

-- Recepcionista: gestão operacional
(2, 2),
(4, 2),
(5, 2),

-- Acupunturista
(2, 3),
(3, 3),

-- Terapeuta integrativo
(2, 4),
(3, 4),

-- Fisioterapeuta
(2, 5),
(3, 5);


-- ============================================================
-- 5. STATUS DO AGENDAMENTO
-- ============================================================

INSERT INTO status (id, nome) VALUES
(1, 'Agendado'),
(2, 'Confirmado'),
(3, 'Cancelado'),
(4, 'Finalizado'),
(5, 'Pendente de Confirmação'),
(6, 'Não Compareceu'),
(7, 'Em Atendimento');


-- ============================================================
-- 6. SALAS
-- ============================================================

INSERT INTO sala (id, descricao) VALUES
(1, 'Sala Clínica 01 - Atendimento individual e acupuntura sistêmica.'),
(2, 'Sala Clínica 02 - Atendimento individual e terapias combinadas.'),
(3, 'Sala Online - Atendimento remoto e acompanhamento integrativo.'),
(4, 'Sala Terapêutica - Procedimentos especializados e reabilitação funcional.');


-- ============================================================
-- 7. ESPECIALIDADES
-- ============================================================

INSERT INTO especialidade (id, nome) VALUES
(1, 'Acupuntura Musculoesquelética'),
(2, 'Acupuntura Integrativa'),
(3, 'Terapias para Qualidade do Sono'),
(4, 'Reabilitação Funcional');


-- ============================================================
-- 8. SERVIÇOS
-- ============================================================

INSERT INTO servico
(id, nome, valor, descricao, tempoMedio) VALUES

(1, 'Acupuntura Sistêmica',
150.00,
'Aplicação de técnicas de acupuntura em pontos específicos do corpo, conforme avaliação e plano terapêutico individual.',
60),

(2, 'Auriculoterapia',
90.00,
'Estímulo de pontos específicos da região auricular utilizando sementes ou outros recursos terapêuticos.',
40),

(3, 'Ventosaterapia',
110.00,
'Aplicação de ventosas para estímulo circulatório local e relaxamento da musculatura.',
50),

(4, 'Acompanhamento Integrativo Online',
85.00,
'Atendimento remoto destinado à orientação e ao acompanhamento de práticas integrativas e de bem-estar.',
40),

(5, 'Eletroacupuntura',
180.00,
'Técnica que associa a acupuntura tradicional à estimulação elétrica controlada em pontos específicos.',
60),

(6, 'Avaliação Integrativa',
130.00,
'Consulta inicial para levantamento de histórico, identificação de necessidades e planejamento do acompanhamento terapêutico.',
50),

(7, 'Acupuntura para Relaxamento',
140.00,
'Sessão de acupuntura direcionada ao relaxamento corporal e ao manejo de tensões associadas ao estresse.',
60),

(8, 'Reabilitação Funcional',
160.00,
'Atendimento individualizado com foco na recuperação da mobilidade e funcionalidade corporal.',
60),

(9, 'Terapia Combinada',
190.00,
'Sessão que combina diferentes técnicas terapêuticas conforme avaliação e planejamento individual.',
80);


-- ============================================================
-- 9. ESPECIALIDADE_SERVICO
-- ============================================================

INSERT INTO especialidade_servico
(fkEspecialidade, fkServico) VALUES

-- Acupuntura Musculoesquelética
(1, 1),
(1, 3),
(1, 5),
(1, 8),
(1, 9),

-- Acupuntura Integrativa
(2, 1),
(2, 2),
(2, 6),
(2, 7),
(2, 9),

-- Terapias para Qualidade do Sono
(3, 1),
(3, 2),
(3, 6),
(3, 7),

-- Reabilitação Funcional
(4, 1),
(4, 3),
(4, 5),
(4, 8),
(4, 9);


-- ============================================================
-- 10. SALA_SERVICO
-- ============================================================

INSERT INTO sala_servico (fkSala, fkServico) VALUES

-- Sala Clínica 01
(1, 1),
(1, 2),
(1, 6),
(1, 7),

-- Sala Clínica 02
(2, 1),
(2, 2),
(2, 3),
(2, 5),
(2, 8),
(2, 9),

-- Sala Online
(3, 4),

-- Sala Terapêutica
(4, 1),
(4, 2),
(4, 3),
(4, 5),
(4, 8),
(4, 9);


-- ============================================================
-- 11. USUÁRIOS
-- Senha de todos: 123456
-- Hash BCrypt utilizado pelo projeto
-- ============================================================

INSERT INTO usuario
(id, nome, telefone, email, senha, data_nascimento, ativo, fkEndereco) VALUES

-- Funcionários

(1, 'Ricardo Augusto Silveira',
'11999990001', 'ricardo@taotenshin.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1985-03-15', 1, 1),

(2, 'Beatriz Helena Mendes',
'11999990002', 'beatriz@taotenshin.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1990-07-22', 1, 2),

(3, 'Mariana Oliveira Santos',
'11999990003', 'mariana@taotenshin.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1988-04-17', 1, 3),

(4, 'Gabriel Ferreira Lima',
'11999990004', 'gabriel@taotenshin.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1991-09-23', 1, 4),

(5, 'Camila Rodrigues Almeida',
'11999990005', 'camila@taotenshin.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1986-12-05', 1, 5),

-- Clientes

(6, 'Felipe Henrique Silva',
'11988880001', 'felipe.silva@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'2000-05-10', 1, 6),

(7, 'Ana Paula Costa',
'11988880002', 'ana.costa@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1992-11-03', 1, 7),

(8, 'Roberto Carlos Martins',
'11988880003', 'roberto.martins@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1978-06-12', 1, 8),

(9, 'Juliana Mendes Ribeiro',
'11988880004', 'juliana.ribeiro@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1995-02-21', 1, 9),

(10, 'Eduardo Henrique Souza',
'11988880005', 'eduardo.souza@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1983-08-14', 1, 10),

(11, 'Patricia Fernandes Costa',
'11988880006', 'patricia.costa@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1990-11-30', 1, 11),

(12, 'Lucas Andrade Oliveira',
'11988880007', 'lucas.oliveira@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'2001-03-19', 1, 12),

(13, 'Fernanda Lopes Carvalho',
'11988880008', 'fernanda.carvalho@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1987-07-08', 1, 13),

(14, 'Marcelo Vieira Nogueira',
'11988880009', 'marcelo.nogueira@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1975-01-26', 1, 14),

(15, 'Camila Duarte Fernandes',
'11988880010', 'camila.fernandes@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1998-04-11', 1, 15),

(16, 'André Luiz Moreira',
'11988880011', 'andre.moreira@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1989-10-09', 1, 16),

(17, 'Renata Gomes Barbosa',
'11988880012', 'renata.barbosa@email.com',
'$2a$12$LlrgS/ccNTbuAfIAGAJGZOjnPKnJRg7cGWX3KatA1EKltYXtVxR5S',
'1993-08-16', 1, 17);


-- ============================================================
-- 12. FUNCIONÁRIOS
-- ============================================================

INSERT INTO funcionario (id, fkUsuario, fkCargo) VALUES
(1, 1, 3), -- Ricardo: Acupunturista
(2, 2, 1), -- Beatriz: Administradora
(3, 3, 4), -- Mariana: Terapeuta Integrativa
(4, 4, 5), -- Gabriel: Fisioterapeuta
(5, 5, 3); -- Camila: Acupunturista


-- ============================================================
-- 13. FUNCIONÁRIO_ESPECIALIDADE
-- ============================================================

INSERT INTO funcionario_especialidade
(fkFuncionario, fkEspecialidade) VALUES

-- Ricardo: dores musculares e reabilitação
(1, 1),
(1, 4),

-- Beatriz: acompanhamento integrativo e sono
(2, 2),
(2, 3),

-- Mariana: integrativa e qualidade do sono
(3, 2),
(3, 3),

-- Gabriel: musculoesquelética e reabilitação
(4, 1),
(4, 4),

-- Camila: musculoesquelética e integrativa
(5, 1),
(5, 2);


-- ============================================================
-- 14. AGENDA_FUNCIONARIO
-- dia_semana: 1=Domingo, 2=Segunda ... 7=Sábado
-- ============================================================

INSERT INTO agenda_funcionario
(id, fkFuncionario, dia_semana, hora_inicio, hora_fim) VALUES

-- Ricardo: segunda a sexta
(1, 1, 2, '08:00:00', '12:00:00'),
(2, 1, 2, '14:00:00', '18:00:00'),
(3, 1, 3, '08:00:00', '12:00:00'),
(4, 1, 3, '14:00:00', '18:00:00'),
(5, 1, 4, '08:00:00', '12:00:00'),
(6, 1, 4, '14:00:00', '18:00:00'),
(7, 1, 5, '08:00:00', '12:00:00'),
(8, 1, 5, '14:00:00', '18:00:00'),
(9, 1, 6, '08:00:00', '12:00:00'),
(10, 1, 6, '14:00:00', '17:00:00'),

-- Beatriz: terça, quinta e sábado
(11, 2, 3, '09:00:00', '17:00:00'),
(12, 2, 5, '09:00:00', '17:00:00'),
(13, 2, 7, '09:00:00', '13:00:00'),

-- Mariana: segunda, quarta e sexta
(14, 3, 2, '08:00:00', '12:00:00'),
(15, 3, 2, '13:00:00', '17:00:00'),
(16, 3, 4, '09:00:00', '18:00:00'),
(17, 3, 6, '08:00:00', '16:00:00'),

-- Gabriel: terça, quinta e sábado
(18, 4, 3, '08:00:00', '16:00:00'),
(19, 4, 5, '08:00:00', '16:00:00'),
(20, 4, 7, '08:00:00', '13:00:00'),

-- Camila: terça, quarta e quinta
(21, 5, 3, '08:00:00', '16:00:00'),
(22, 5, 4, '08:00:00', '16:00:00'),
(23, 5, 5, '08:00:00', '16:00:00');


-- ============================================================
-- 15. AGENDA_EXCECAO
-- ============================================================

INSERT INTO agenda_excecao
(id, fkFuncionario, data, hora_inicio, hora_fim, disponivel) VALUES

(1, 1, '2027-01-11', NULL, NULL, 0),
(2, 2, '2027-01-12', '09:00:00', '12:00:00', 0),
(3, 3, '2027-01-13', '13:00:00', '17:00:00', 0),
(4, 4, '2027-01-14', NULL, NULL, 0),
(5, 5, '2027-01-15', '08:00:00', '12:00:00', 0),

-- Horários extraordinários
(6, 1, '2027-01-16', '08:00:00', '12:00:00', 1),
(7, 3, '2027-01-18', '17:00:00', '19:00:00', 1);


-- ============================================================
-- 16. CLIENTES
-- ============================================================

INSERT INTO cliente (id, fkUsuario, observacao) VALUES

(1, 6, 'Relata desconforto recorrente na região lombar, principalmente após longos períodos sentado. Procura acompanhamento para alívio das tensões musculares.'),

(2, 7, 'Paciente em primeiro atendimento. Busca acompanhamento integrativo para melhorar sua rotina de bem-estar e reduzir situações frequentes de estresse.'),

(3, 8, 'Relata dores na região cervical associadas à rotina profissional e ao uso prolongado do computador.'),

(4, 9, 'Procura atendimento devido a dificuldades frequentes para iniciar e manter uma rotina regular de sono.'),

(5, 10, 'Apresenta desconforto muscular na região lombar após atividades físicas. Busca avaliação e acompanhamento.'),

(6, 11, 'Busca atendimento para relaxamento corporal e acompanhamento de práticas integrativas.'),

(7, 12, 'Relata tensão muscular após atividades físicas frequentes. Busca acompanhamento preventivo.'),

(8, 13, 'Paciente interessado em avaliação funcional e melhora da mobilidade corporal.'),

(9, 14, 'Relata desconforto nos ombros e região cervical associado à rotina de trabalho.'),

(10, 15, 'Busca acompanhamento integrativo para manejo de estresse e melhora da qualidade de vida.'),

(11, 16, 'Paciente com histórico de desconforto muscular nas costas. Procura acompanhamento periódico.'),

(12, 17, 'Relata dificuldade para manter uma rotina regular de sono e busca avaliação integrativa.');


-- ============================================================
-- 17. AGENDAMENTOS
-- Janeiro de 2027
-- ============================================================

INSERT INTO agendamento
(id, data_hora_inicio, data_hora_fim, observacao,
 fkCliente, fkSala, fkStatus) VALUES

-- SEGUNDA-FEIRA - 04/01/2027

(1, '2026-01-04 08:00:00', '2026-01-04 09:00:00',
 'Avaliação inicial de desconforto lombar.',
 1, 1, 2),

(2, '2027-01-04 09:00:00', '2027-01-04 09:40:00',
 'Sessão de auriculoterapia para acompanhamento integrativo.',
 2, 2, 2),

(3, '2027-01-04 10:00:00', '2027-01-04 11:00:00',
 'Avaliação de desconforto cervical.',
 3, 1, 4),

(4, '2027-01-04 14:00:00', '2027-01-04 15:00:00',
 'Sessão de acompanhamento terapêutico.',
 6, 2, 4),

-- TERÇA-FEIRA - 05/01/2027

(5, '2027-01-05 09:00:00', '2027-01-05 10:00:00',
 'Avaliação integrativa inicial.',
 4, 1, 2),

(6, '2027-01-05 10:00:00', '2027-01-05 11:00:00',
 'Avaliação de mobilidade e funcionalidade.',
 8, 4, 2),

(7, '2027-01-05 11:00:00', '2027-01-05 12:00:00',
 'Atendimento para acompanhamento de tensão muscular.',
 7, 2, 1),

(8, '2027-01-05 13:00:00', '2027-01-05 13:40:00',
 'Acompanhamento remoto de práticas integrativas.',
 10, 3, 1),

-- QUARTA-FEIRA - 06/01/2027

(9, '2027-01-06 09:00:00', '2027-01-06 10:00:00',
 'Sessão de acupuntura para desconforto lombar.',
 5, 1, 2),

(10, '2027-01-06 10:00:00', '2027-01-06 11:00:00',
 'Atendimento voltado ao relaxamento corporal.',
 10, 2, 4),

(11, '2027-01-06 11:00:00', '2027-01-06 12:00:00',
 'Avaliação de desconforto na região dos ombros.',
 9, 2, 1),

(12, '2027-01-06 14:00:00', '2027-01-06 15:00:00',
 'Acompanhamento de reabilitação funcional.',
 8, 4, 1),

-- QUINTA-FEIRA - 07/01/2027

(13, '2027-01-07 09:00:00', '2027-01-07 10:00:00',
 'Consulta de acompanhamento integrativo.',
 12, 1, 2),

(14, '2027-01-07 10:00:00', '2027-01-07 11:00:00',
 'Sessão de reabilitação funcional.',
 7, 4, 2),

(15, '2027-01-07 11:00:00', '2027-01-07 12:00:00',
 'Atendimento para desconforto muscular cervical.',
 3, 2, 1),

(16, '2027-01-07 14:00:00', '2027-01-07 15:00:00',
 'Sessão de acompanhamento de qualidade do sono.',
 4, 1, 5),

-- SEXTA-FEIRA - 08/01/2027

(17, '2027-01-08 08:00:00', '2027-01-08 09:00:00',
 'Sessão de acompanhamento de dores musculares.',
 11, 2, 4),

(18, '2027-01-08 09:00:00', '2027-01-08 10:00:00',
 'Avaliação integrativa e planejamento de acompanhamento.',
 6, 2, 2),

(19, '2027-01-08 10:00:00', '2027-01-08 11:00:00',
 'Sessão de acompanhamento terapêutico.',
 2, 1, 6),

(20, '2027-01-08 14:00:00', '2027-01-08 15:00:00',
 'Atendimento para acompanhamento de dores musculares.',
 1, 2, 1),

-- SÁBADO - 09/01/2027

(21, '2027-01-09 09:00:00', '2027-01-09 10:00:00',
 'Sessão de acompanhamento integrativo.',
 10, 1, 2),

(22, '2027-01-09 10:00:00', '2027-01-09 11:00:00',
 'Avaliação funcional de mobilidade.',
 8, 4, 1),

(23, '2027-01-09 11:00:00', '2027-01-09 12:00:00',
 'Atendimento de acompanhamento terapêutico.',
 9, 2, 1);


-- ============================================================
-- 18. FUNCIONÁRIO_AGENDAMENTO
-- ============================================================

INSERT INTO funcionario_agendamento
(fkFuncionario, fkAgendamento) VALUES

-- 04/01
(1, 1),
(3, 2),
(1, 3),
(3, 4),

-- 05/01
(2, 5),
(4, 6),
(5, 7),
(2, 8),

-- 06/01
(1, 9),
(5, 10),
(1, 11),
(1, 12),

-- 07/01
(2, 13),
(4, 14),
(5, 15),
(2, 16),

-- 08/01
(1, 17),
(3, 18),
(3, 19),
(1, 20),

-- 09/01
(2, 21),
(4, 22),
(2, 23);


-- ============================================================
-- 19. ATENDIMENTO_SERVICO
-- ============================================================

INSERT INTO atendimento_servico
(id, valor_unitario, fkServico, fkAgendamento, descricao, observacoes) VALUES

(1, 150.00, 1, 1,
 'Acupuntura sistêmica - região lombar.',
 'Atendimento inicial. Evolução registrada pelo profissional.'),

(2, 90.00, 2, 2,
 'Auriculoterapia - acompanhamento integrativo.',
 'Paciente orientado sobre os cuidados posteriores.'),

(3, 150.00, 1, 3,
 'Acupuntura sistêmica - região cervical.',
 'Atendimento concluído.'),

(4, 140.00, 7, 4,
 'Acupuntura para relaxamento.',
 'Paciente apresentou boa adaptação à sessão.'),

(5, 130.00, 6, 5,
 'Avaliação integrativa inicial.',
 'Histórico e necessidades do paciente registrados.'),

(6, 160.00, 8, 6,
 'Avaliação funcional e mobilidade.',
 'Avaliação inicial concluída.'),

(7, 110.00, 3, 7,
 'Ventosaterapia - região muscular.',
 'Procedimento registrado.'),

(8, 85.00, 4, 8,
 'Acompanhamento integrativo remoto.',
 'Orientações encaminhadas ao paciente.'),

(9, 150.00, 1, 9,
 'Acupuntura sistêmica - região lombar.',
 'Sessão de acompanhamento.'),

(10, 140.00, 7, 10,
 'Acupuntura para relaxamento.',
 'Atendimento concluído.'),

(11, 180.00, 5, 11,
 'Eletroacupuntura - região cervical.',
 'Procedimento registrado pelo profissional.'),

(12, 160.00, 8, 12,
 'Reabilitação funcional.',
 'Atendimento de acompanhamento.'),

(13, 130.00, 6, 13,
 'Avaliação integrativa.',
 'Consulta de acompanhamento.'),

(14, 160.00, 8, 14,
 'Reabilitação funcional.',
 'Sessão de acompanhamento de mobilidade.'),

(15, 150.00, 1, 15,
 'Acupuntura sistêmica - região cervical.',
 'Atendimento agendado.'),

(16, 140.00, 7, 16,
 'Acupuntura para relaxamento.',
 'Atendimento previsto.'),

(17, 190.00, 9, 17,
 'Terapia combinada.',
 'Sessão concluída.'),

(18, 130.00, 6, 18,
 'Avaliação integrativa.',
 'Avaliação inicial realizada.'),

(20, 150.00, 1, 20,
 'Acupuntura sistêmica.',
 'Atendimento previsto.'),

(21, 90.00, 2, 21,
 'Auriculoterapia.',
 'Atendimento confirmado.'),

(22, 160.00, 8, 22,
 'Reabilitação funcional.',
 'Avaliação funcional realizada.'),

(23, 150.00, 1, 23,
 'Acupuntura sistêmica.',
 'Atendimento previsto.');


-- ============================================================
-- 20. TRIAGEM_PERGUNTA
-- Árvore de decisão para encaminhamento de especialidade
-- ============================================================

INSERT INTO triagem_pergunta
(id, texto, ordem, raiz, fk_especialidade) VALUES

-- Perguntas
(1, 'Você apresenta dores musculares, tensão corporal ou desconforto nas articulações?', 1, 1, NULL),

(2, 'Seu desconforto está relacionado a esforço físico, postura ou movimentos repetitivos?', 2, 0, NULL),

(3, 'Você sente estresse frequente, ansiedade ou dificuldade para relaxar?', 3, 0, NULL),

(4, 'Você apresenta dificuldades para iniciar ou manter uma rotina regular de sono?', 4, 0, NULL),

(5, 'Você apresenta limitações de movimento ou busca recuperar sua funcionalidade física?', 5, 0, NULL),

-- Resultados da triagem
(6, 'Encaminhamento: Acupuntura Musculoesquelética', 6, 0, 1),

(7, 'Encaminhamento: Acupuntura Integrativa', 7, 0, 2),

(8, 'Encaminhamento: Terapias para Qualidade do Sono', 8, 0, 3),

(9, 'Encaminhamento: Reabilitação Funcional', 9, 0, 4);


-- ============================================================
-- 21. TRIAGEM_RESPOSTA
-- Ligações entre perguntas e especialidades
-- ============================================================

INSERT INTO triagem_resposta
(fk_pergunta, resposta, fk_proxima_pergunta, fk_especialidade) VALUES

-- Pergunta 1: apresenta dores musculares?
(1, 'SIM', 2, NULL),
(1, 'NAO', 3, NULL),

-- Pergunta 2: desconforto relacionado a esforço ou postura?
(2, 'SIM', NULL, 4),
(2, 'NAO', NULL, 1),

-- Pergunta 3: apresenta estresse ou ansiedade?
(3, 'SIM', NULL, 2),
(3, 'NAO', 4, NULL),

-- Pergunta 4: apresenta dificuldades relacionadas ao sono?
(4, 'SIM', NULL, 3),
(4, 'NAO', 5, NULL),

-- Pergunta 5: apresenta limitações funcionais?
(5, 'SIM', NULL, 4),
(5, 'NAO', NULL, 2);

DELIMITER $$

CREATE TRIGGER before_insert_agendamento
BEFORE INSERT ON agendamento
FOR EACH ROW
BEGIN

  IF EXISTS (
    SELECT 1
    FROM agendamento
    WHERE fkSala = NEW.fkSala
      AND NEW.data_hora_inicio < data_hora_fim
      AND NEW.data_hora_fim > data_hora_inicio
  ) THEN

    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Conflito de horário para a sala';

  END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER before_insert_agendamento_horario
BEFORE INSERT ON funcionario_agendamento
FOR EACH ROW
BEGIN

  DECLARE dia INT;
  DECLARE inicioNovo DATETIME;
  DECLARE fimNovo DATETIME;

  SELECT
    data_hora_inicio,
    data_hora_fim
  INTO
    inicioNovo,
    fimNovo
  FROM agendamento
  WHERE id = NEW.fkAgendamento;

  SET dia = DAYOFWEEK(inicioNovo);

  IF NOT EXISTS (
    SELECT 1
    FROM agenda_funcionario
    WHERE fkFuncionario = NEW.fkFuncionario
      AND dia_semana = dia
      AND TIME(inicioNovo) >= hora_inicio
      AND TIME(fimNovo) <= hora_fim
  ) THEN

    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Fora do horário de trabalho';

  END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER before_insert_funcionario_agendamento
BEFORE INSERT ON funcionario_agendamento
FOR EACH ROW
BEGIN

  DECLARE inicioNovo DATETIME;
  DECLARE fimNovo DATETIME;

  SELECT
    data_hora_inicio,
    data_hora_fim
  INTO
    inicioNovo,
    fimNovo
  FROM agendamento
  WHERE id = NEW.fkAgendamento;

  IF EXISTS (
    SELECT 1
    FROM funcionario_agendamento fa
    JOIN agendamento a
      ON a.id = fa.fkAgendamento
    WHERE fa.fkFuncionario = NEW.fkFuncionario
      AND inicioNovo < a.data_hora_fim
      AND fimNovo > a.data_hora_inicio
  ) THEN

    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Conflito de horário para o funcionário';

  END IF;

END$$

DELIMITER ;

CREATE OR REPLACE VIEW vw_agendamentos_completo AS
SELECT
  a.id,

  u.nome AS cliente,

  GROUP_CONCAT(DISTINCT uf.nome ORDER BY uf.nome SEPARATOR ', ') AS funcionarios,

  GROUP_CONCAT(DISTINCT s.nome ORDER BY s.nome SEPARATOR ', ') AS servicos,

  sa.descricao AS sala,

  st.nome AS status,

  a.data_hora_inicio,
  a.data_hora_fim

FROM agendamento a

JOIN cliente c
  ON a.fkCliente = c.id

JOIN usuario u
  ON c.fkUsuario = u.id

LEFT JOIN funcionario_agendamento fa
  ON fa.fkAgendamento = a.id

LEFT JOIN funcionario f
  ON fa.fkFuncionario = f.id

LEFT JOIN usuario uf
  ON f.fkUsuario = uf.id

LEFT JOIN atendimento_servico ats
  ON ats.fkAgendamento = a.id

LEFT JOIN servico s
  ON ats.fkServico = s.id

JOIN sala sa
  ON a.fkSala = sa.id

JOIN status st
  ON a.fkStatus = st.id

GROUP BY
  a.id,
  u.nome,
  sa.descricao,
  st.nome,
  a.data_hora_inicio,
  a.data_hora_fim;

CREATE OR REPLACE VIEW vw_faturamento AS
SELECT
  DATE(a.data_hora_inicio) AS data,
  SUM(ats.valor_unitario) AS total
FROM agendamento a
JOIN atendimento_servico ats
  ON ats.fkAgendamento = a.id
WHERE a.fkStatus = 4
GROUP BY DATE(a.data_hora_inicio);

CREATE OR REPLACE VIEW vw_agenda_funcionario AS
SELECT
  f.id AS funcionario_id,
  u.nome,
  af.dia_semana,
  af.hora_inicio,
  af.hora_fim
FROM funcionario f
JOIN usuario u
  ON f.fkUsuario = u.id
JOIN agenda_funcionario af
  ON af.fkFuncionario = f.id;
