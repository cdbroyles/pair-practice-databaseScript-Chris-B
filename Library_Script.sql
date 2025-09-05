start transaction;

drop table if exists inventory, media_type, department;

create table media_type (
	id int primary key auto_increment not null,
    category varchar(50) not null
);

create table department (
	id int primary key auto_increment not null,
    subjects varchar(50) not null
);

create table inventory (
	id int primary key auto_increment not null,
    title varchar(50) not null,
    media_type_id int not null,
    department_id int not null,
    isAvailable boolean DEFAULT 1,
    FOREIGN KEY (media_type_id) REFERENCES media_type(id),
    FOREIGN KEY (department_id) REFERENCES department(id)
);

insert into department (subjects) VALUES ("Literature"), ("Science"), ("History"), ("Technology"), ("Art"), ("Music");
INSERT INTO media_type (category) VALUES ("Book"), ("DVD/CD"), ("Audio Book"), ("Newspaper");
insert into inventory (title, department_id, media_type_id) VALUES ("To Kill a Mockingbird", 1, 1),
("A Brief History of Time", 2, 1),
("National Geographic: Ocean Wonders", 2, 2),
("The Great Gatsby (Audiobook)", 1, 3),
("World War II Documentary", 3, 2),
("Python Programming for Beginners", 4, 1),
("The New York Times (Daily Issue)", 1, 4),
("Van Gogh: Painted With Words", 5, 1),
("Beethoven's Symphony No. 9", 6, 2),
("History of Cooking", 3, 1);

-- rollback;
commit;