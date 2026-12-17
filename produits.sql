CREATE DATABASE articlemanager;
USE articlemanager;
CREATE TAble categore(
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    desciption VARCHAR(200),
);
CREATE TABLE article(
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    reference VARCHAR(100),
    nom VARCHAR(100) NOT NULL,
    prix DECIMAL(10, 2) NOT NULL,
    quantite INT ,
    date_creation DATE,
    id_categore INT,
    FOREIGN KEY (id_categore) REFERENCES categorie(id)
    
);
INSERT INTO categorie(nom,descripition) VALUES
 ("Informatique","Ordinateurs, claviers et accessoires informatiques");
INSERT INTO categorie(nom,descripition)
 VALUES ("Téléphonie","Smartphones et accessoires de téléphones."),("Mobilier","Chaises, tables et meubles de bureau.")
,("Électroménager","Appareils électriques pour la maison.")
,("Fournitures","Stylos, cahiers et fournitures de bureau.");
INSERT INTO article(reference,nom,prix,date_creation,id_categore) VALUES ("ART001","PC HP",6500,10,"2026-12-15",1);
INSERT INTO article(reference,nom,prix,quantite,date_creation,id_categore) VALUES ("ART002","PC Dell",7200,8,"2026-12-15",1),("ART003","Clavier Logitech",250,10,"2026-12-15",1),("ART004","Souris HP",120,30,"2026-12-15",1);
INSERT INTO article(reference,nom,prix,quantite,date_creation,id_categore) VALUES ("ART005","iPhone 15",9000,5,"2026-12-15",2),("ART006","Samsung S24",8500,8,"2026-12-15",2),("ART007","Chargeur USB-C",150,25,"2026-12-15",2),("ART008","Ecouteurs JBL",450,12,"2026-12-15",2);
INSERT INTO article(reference,nom,prix,quantite,date_creation,id_categore) VALUES ("ART009","Chaise bureau",8000,15,"2026-12-15",3),("ART010","Table bureau",1200,6,"2026-12-15",3),("ART011","Armoire",1800,4,"2026-12-15",3),("ART012","Bureau professionnel",1500,9,"2026-12-15",3);
INSERT INTO article(reference,nom,prix,quantite,date_creation,id_categore) VALUES ("ART013","Machine à laver",3500,5,"2026-12-15",4),("ART014","Réfrigérateur",5000,3,"2026-12-15",4),("ART015","Micro-ondes",9000,10,"2026-12-15",4),("ART016","Aspirateur",1100,8,"2026-12-15",4);
INSERT INTO article(reference,nom,prix,quantite,date_creation,id_categore) VALUES ("ART017","Stylo bleu",5,100,"2026-12-15",5),("ART018","Cahier 96 pages",15,80,"2026-12-15",5),("ART019","Classeur",25,15,"2026-12-15",5),("ART020","Ramette papier",55,40,"2026-12-15",5);
//CRUD categorie
//Ajouter
INSERT INTO categorie(nom,descripition) VALUES ("Sport","Équipements sportifs");
//Affichage
SELECT * FROM categorie;
//Modification
UPDATE categorie
SET nom="livers" ,descipition="champs qui modifer" WHERE id=2;
// Supprision
DELETE FROM categorie
WHERE id=7;
//CRUD article
//Ajouter
INSERT INTO article(nom,reference,prix,quantite,date_creation,id_categore) VALUES ("Clavier mécanique","E021",450,12,"2026-12-26",1);
//Affichage
SELECT * FROM article WHERE id=1;
//Modification
UPDATE article
SET nom="article modifer",reference="reference midife",id_categore=2 WHERE id=2;
//Supprision
DELETE FROM article WHERE id=3;
//Requêtes de consultation  données
//Q1
SELECT nom,id_categore FROM article;
//Q2
SELECT * FROM article WHERE id=1;
//Q3
SELECT * FROM article WHERE prix BETWEEN 100 AND 500;
//Q4
SELECT * FROM article WHERE quantite=0;
//Q5
SELECT * FROM article WHERE nom="PC HP";
//Q6
SELECT * FROM article ORDER BY prix DESC LIMIT 5;
//Q7
SELECT categorie.nom ,COUNT(article.id)
FROM categorie LEFT JOIN article ON categorie.id=article.id_categore
GROUP BY categorie.id;
//Q8
SELECT categorie.nom ,AVG(article.prix)
FROM categorie LEFT JOIN article ON categorie.id=article.id_categore
GROUP BY categorie.id;
//Q10,
SELECT categorie.nom ,SUM(article.prix*article.quantite)
FROM categorie LEFT JOIN article ON categorie.id=article.id_categore
GROUP BY categorie.id;
//Q11
SELECT categorie.nom,COUNT(article.id)
FROM categorie JOIN article
ON categorie.id=article.id_categore
GROUP BY categorie.id
HAVING COUNT(article.id)>3;


