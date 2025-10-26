-- mysql_schema.sql
-- DDL para MySQL (projetoX)

CREATE DATABASE IF NOT EXISTS `projetoX` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `projetoX`;

-- Usuários
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password_hash` VARCHAR(255) DEFAULT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Categorias (receita / despesa)
CREATE TABLE IF NOT EXISTS `categorias` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(150) NOT NULL,
  `tipo` ENUM('receita','despesa') NOT NULL,
  `descricao` TEXT DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `u_categoria_nome_tipo` (`nome`,`tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX `idx_categorias_tipo` ON `categorias` (`tipo`);

-- Transações
CREATE TABLE IF NOT EXISTS `transacoes` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `categoria_id` INT DEFAULT NULL,
  `descricao` VARCHAR(255) DEFAULT NULL,
  `valor` DECIMAL(13,2) NOT NULL,
  `data` DATE NOT NULL,
  `payee` VARCHAR(255) DEFAULT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_transacoes_user` (`user_id`),
  KEY `idx_transacoes_data` (`data`),
  CONSTRAINT `fk_transacoes_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_transacoes_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Objetivos
CREATE TABLE IF NOT EXISTS `objetivos` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `titulo` VARCHAR(255) NOT NULL,
  `descricao` TEXT DEFAULT NULL,
  `meta_valor` DECIMAL(13,2) NOT NULL,
  `atual_valor` DECIMAL(13,2) NOT NULL DEFAULT 0,
  `data_inicio` DATE DEFAULT NULL,
  `data_fim` DATE DEFAULT NULL,
  `status` ENUM('ativo','concluido','cancelado') NOT NULL DEFAULT 'ativo',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_objetivos_user` (`user_id`),
  CONSTRAINT `fk_objetivos_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de configuração simples
CREATE TABLE IF NOT EXISTS `config` (
  `k` VARCHAR(100) NOT NULL,
  `v` TEXT DEFAULT NULL,
  PRIMARY KEY (`k`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dados de exemplo (insira apenas se desejar):
-- INSERT INTO users (name, email) VALUES ('Demo User', 'demo@example.com');
-- INSERT INTO categorias (nome, tipo, descricao) VALUES ('Salário','receita','Receita fixa mensal');
-- INSERT INTO categorias (nome, tipo, descricao) VALUES ('Alimentação','despesa','Supermercado e restaurantes');
-- INSERT INTO transacoes (user_id, categoria_id, descricao, valor, data, payee) VALUES (1, 2, 'Supermercado', -125.45, '2025-10-02', 'Mercado');
-- INSERT INTO objetivos (user_id, titulo, meta_valor, atual_valor, data_inicio, data_fim) VALUES (1, 'Férias 2026', 3000.00, 200.00, '2025-10-01', '2026-06-01');
