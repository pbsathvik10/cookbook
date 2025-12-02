CREATE DATABASE IF NOT EXISTS cookbook;
USE cookbook;

CREATE TABLE IF NOT EXISTS users(
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) UNIQUE,
  password VARCHAR(100),
  role ENUM('CUSTOMER','ADMIN')
);

CREATE TABLE IF NOT EXISTS chefs(
  chef_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS ingredients(
  ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) UNIQUE
);

CREATE TABLE IF NOT EXISTS recipes(
  recipe_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255),
  instructions TEXT,
  cook_time INT,
  total_calories INT,
  chef_id INT,
  FOREIGN KEY(chef_id) REFERENCES chefs(chef_id)
);

CREATE TABLE IF NOT EXISTS recipe_ingredients(
  recipe_id INT,
  ingredient_id INT,
  PRIMARY KEY(recipe_id, ingredient_id),
  FOREIGN KEY(recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
  FOREIGN KEY(ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE
);

-- Insert chefs
INSERT INTO chefs(name) VALUES 
('Chef A'),
('Chef B'),
('Chef C')
ON DUPLICATE KEY UPDATE name=name;

-- Insert ingredients
INSERT INTO ingredients(name) VALUES
('egg'),
('tomato'),
('salt'),
('onion'),
('potato'),
('rice'),
('chicken'),
('milk'),
('butter'),
('cheese')
ON DUPLICATE KEY UPDATE name=name;

-- Insert recipes
INSERT INTO recipes(title, instructions, cook_time, total_calories, chef_id) VALUES
('Scrambled Eggs', 'Beat eggs with salt and cook in butter.', 10, 200, 1),
('Tomato Omelette', 'Mix tomato, onion, and eggs. Cook on pan.', 12, 250, 1),
('Chicken Curry', 'Cook chicken with spices, onion, and tomato.', 40, 600, 2),
('Veg Fried Rice', 'Fry rice with vegetables.', 20, 350, 3),
('Mashed Potatoes', 'Boil potatoes, add milk and butter.', 15, 180, 2)
ON DUPLICATE KEY UPDATE title=title;

-- Insert recipe + ingredients mapping
-- Scrambled Eggs (recipe_id = 1)
INSERT INTO recipe_ingredients VALUES
(1, (SELECT ingredient_id FROM ingredients WHERE name='egg')),
(1, (SELECT ingredient_id FROM ingredients WHERE name='salt')),
(1, (SELECT ingredient_id FROM ingredients WHERE name='butter'))
ON DUPLICATE KEY UPDATE recipe_id=recipe_id;

-- Tomato Omelette (recipe_id = 2)
INSERT INTO recipe_ingredients VALUES
(2, (SELECT ingredient_id FROM ingredients WHERE name='egg')),
(2, (SELECT ingredient_id FROM ingredients WHERE name='tomato')),
(2, (SELECT ingredient_id FROM ingredients WHERE name='onion')),
(2, (SELECT ingredient_id FROM ingredients WHERE name='salt'))
ON DUPLICATE KEY UPDATE recipe_id=recipe_id;

-- Chicken Curry (recipe_id = 3)
INSERT INTO recipe_ingredients VALUES
(3, (SELECT ingredient_id FROM ingredients WHERE name='chicken')),
(3, (SELECT ingredient_id FROM ingredients WHERE name='tomato')),
(3, (SELECT ingredient_id FROM ingredients WHERE name='onion')),
(3, (SELECT ingredient_id FROM ingredients WHERE name='salt'))
ON DUPLICATE KEY UPDATE recipe_id=recipe_id;

-- Veg Fried Rice (recipe_id = 4)
INSERT INTO recipe_ingredients VALUES
(4, (SELECT ingredient_id FROM ingredients WHERE name='rice')),
(4, (SELECT ingredient_id FROM ingredients WHERE name='onion')),
(4, (SELECT ingredient_id FROM ingredients WHERE name='tomato'))
ON DUPLICATE KEY UPDATE recipe_id=recipe_id;

-- Mashed Potatoes (recipe_id = 5)
INSERT INTO recipe_ingredients VALUES
(5, (SELECT ingredient_id FROM ingredients WHERE name='potato')),
(5, (SELECT ingredient_id FROM ingredients WHERE name='milk')),
(5, (SELECT ingredient_id FROM ingredients WHERE name='butter'))
ON DUPLICATE KEY UPDATE recipe_id=recipe_id;

INSERT INTO users(username, password, role)
VALUES ('admin', 'admin123', 'ADMIN');

INSERT INTO users(username, password, role)
VALUES ('sathvik', '1234', 'CUSTOMER');


