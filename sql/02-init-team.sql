-- Football database: team, and player linked to team.
-- Load this whole file into the editor. It rebuilds everything
-- from scratch, so any earlier mistake is wiped out.

DROP TABLE IF EXISTS player;
DROP TABLE IF EXISTS team;

CREATE TABLE team (
  id           INTEGER PRIMARY KEY,
  name         TEXT    NOT NULL,
  city         TEXT    NOT NULL,
  founded_year INTEGER NOT NULL
);

CREATE TABLE player (
  id           INTEGER PRIMARY KEY,
  last_name    TEXT    NOT NULL,
  first_name   TEXT    NOT NULL,
  position     TEXT    NOT NULL,
  age          INTEGER NOT NULL,
  shirt_number INTEGER NOT NULL,
  team_id      INTEGER REFERENCES team(id)
);

INSERT INTO team (id, name, city, founded_year) VALUES
  (1, 'Riverton FC', 'Riverton', 1902),
  (2, 'Kestrel United', 'Ashford', 1919),
  (3, 'Northgate Rovers', 'Northgate', 1888),
  (4, 'Silverbay Athletic', 'Silverbay', 1945),
  (5, 'Ironvale City', 'Ironvale', 1931),
  (6, 'Pinehill Wanderers', 'Pinehill', 2018);

INSERT INTO player (id, last_name, first_name, position, age, shirt_number, team_id) VALUES
  (1, 'Ashby', 'Owen', 'goalkeeper', 31, 1, 1),
  (2, 'Da Silva', 'Rafael', 'defender', 27, 2, 1),
  (3, 'Müller', 'Jonas', 'defender', 24, 4, 1),
  (4, 'Okonkwo', 'Chidi', 'defender', 22, 5, 1),
  (5, 'Halvorsen', 'Erik', 'midfielder', 29, 6, 1),
  (6, 'Roux-Martin', 'Théo', 'midfielder', 21, 8, 1),
  (7, 'Petrov', 'Ivan', 'midfielder', 33, 10, 1),
  (8, 'Bennett', 'Callum', 'forward', 26, 9, 1),
  (9, 'Farrow', 'Dylan', 'goalkeeper', 35, 1, 2),
  (10, 'N''Diaye', 'Amadou', 'defender', 25, 3, 2),
  (11, 'Van der Berg', 'Lucas', 'defender', 30, 4, 2),
  (12, 'Kowalski', 'Piotr', 'defender', 19, 5, 2),
  (13, 'Lefèvre', 'Camille', 'midfielder', 23, 7, 2),
  (14, 'Osei', 'Kwame', 'midfielder', 28, 8, 2),
  (15, 'Nakamura', 'Sora', 'forward', 20, 11, 2),
  (16, 'Delacroix', 'Hugo', 'forward', 32, 9, 2),
  (17, 'Whitfield', 'Marcus', 'goalkeeper', 37, 1, 3),
  (18, 'Moretti', 'Luca', 'defender', 26, 2, 3),
  (19, 'Andersen', 'Nils', 'defender', 34, 3, 3),
  (20, 'Baptiste', 'Jean-Luc', 'defender', 23, 5, 3),
  (21, 'Marchetti', 'Elio', 'midfielder', 27, 6, 3),
  (22, 'Oyelaran', 'Tunde', 'midfielder', 18, 14, 3),
  (23, 'Grimaldi', 'Enzo', 'forward', 29, 9, 3),
  (24, 'Novak', 'Filip', 'forward', 24, 10, 3),
  (25, 'Lindqvist', 'Anton', 'goalkeeper', 28, 1, 4),
  (26, 'Mbeki', 'Sipho', 'defender', 31, 2, 4),
  (27, 'Fontaine', 'Noé', 'defender', 20, 3, 4),
  (28, 'Radcliffe', 'Ethan', 'defender', 26, 4, 4),
  (29, 'Moreau', 'Gabriel', 'midfielder', 22, 6, 4),
  (30, 'Ivanov', 'Marko', 'midfielder', 33, 8, 4),
  (31, 'Hargreaves', 'Toby', 'forward', 19, 11, 4),
  (32, 'Aliyev', 'Emin', 'forward', 30, 7, 4),
  (33, 'Berger', 'Milan', 'goalkeeper', 26, 1, 5),
  (34, 'Achterberg', 'Sven', 'defender', 36, 4, 5),
  (35, 'Quintero', 'Mateo', 'defender', 21, 3, NULL),
  (36, 'Sundberg', 'Elias', 'midfielder', 24, 6, 5),
  (37, 'Ellis-Baker', 'Noah', 'midfielder', 27, 8, 5),
  (38, 'Tanaka', 'Riku', 'midfielder', 18, 15, 5),
  (39, 'Vasquez', 'Diego', 'forward', 35, 9, 5),
  (40, 'O''Connell', 'Liam', 'winger', 23, 17, 5);
