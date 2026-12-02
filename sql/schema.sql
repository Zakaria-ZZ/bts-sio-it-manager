
CREATE TABLE SERVICE (
    code_service   VARCHAR(20)   PRIMARY KEY,
    nom_service    VARCHAR(100)  NOT NULL,
    budget_annuel  DECIMAL(12,2)
);

CREATE TABLE SITE (
    code_site  VARCHAR(20)   PRIMARY KEY,
    nom_site   VARCHAR(100)  NOT NULL,
    ville      VARCHAR(100),
    adresse    VARCHAR(255)
);

CREATE TABLE CATEGORIE (
    id_categorie             INT           PRIMARY KEY,
    libelle                  VARCHAR(100)  NOT NULL,
    duree_amortissement_ans  INT
);

CREATE TABLE FOURNISSEUR (
    id_fournisseur        INT           PRIMARY KEY,
    raison_sociale        VARCHAR(150)  NOT NULL,
    contact_email         VARCHAR(150),
    telephone             VARCHAR(20),
    delai_livraison_jours INT
);

CREATE TABLE LOGICIEL (
    id_logiciel   INT           PRIMARY KEY,
    nom_logiciel  VARCHAR(100)  NOT NULL,
    editeur       VARCHAR(100),
    version       VARCHAR(30),
    type_licence  VARCHAR(50)
);

CREATE TABLE COLLABORATEUR (
    matricule      VARCHAR(20)   PRIMARY KEY,
    nom            VARCHAR(100)  NOT NULL,
    prenom         VARCHAR(100)  NOT NULL,
    email          VARCHAR(150),
    telephone      VARCHAR(20),
    date_embauche  DATE,
    code_service   VARCHAR(20),
    code_site      VARCHAR(20),
    FOREIGN KEY (code_service) REFERENCES SERVICE(code_service),
    FOREIGN KEY (code_site)    REFERENCES SITE(code_site)
);

CREATE TABLE EQUIPEMENT (
    num_serie          VARCHAR(50)    PRIMARY KEY,
    marque             VARCHAR(100),
    modele             VARCHAR(100),
    date_achat         DATE,
    prix_achat_ht      DECIMAL(10,2),
    date_fin_garantie  DATE,
    etat               VARCHAR(30),
    id_fournisseur     INT,
    id_categorie       INT,
    FOREIGN KEY (id_fournisseur) REFERENCES FOURNISSEUR(id_fournisseur),
    FOREIGN KEY (id_categorie)   REFERENCES CATEGORIE(id_categorie)
);

CREATE TABLE INSTALLATION (
    num_serie    VARCHAR(50),
    id_logiciel  INT,
    PRIMARY KEY (num_serie, id_logiciel),
    FOREIGN KEY (num_serie)   REFERENCES EQUIPEMENT(num_serie),
    FOREIGN KEY (id_logiciel) REFERENCES LOGICIEL(id_logiciel)
);

CREATE TABLE AFFECTATION (
    matricule         VARCHAR(20),
    num_serie         VARCHAR(50),
    date_attribution  DATE,
    date_restitution  DATE,
    PRIMARY KEY (matricule, num_serie, date_attribution),
    FOREIGN KEY (matricule) REFERENCES COLLABORATEUR(matricule),
    FOREIGN KEY (num_serie) REFERENCES EQUIPEMENT(num_serie)
);

CREATE TABLE TICKET (
    num_ticket         INT           PRIMARY KEY,
    date_ouverture     DATE          NOT NULL,
    description_panne  TEXT,
    niveau_urgence     VARCHAR(30),
    statut             VARCHAR(30),
    date_cloture       DATE,
    matricule          VARCHAR(20),
    num_serie          VARCHAR(50),
    FOREIGN KEY (matricule) REFERENCES COLLABORATEUR(matricule),
    FOREIGN KEY (num_serie) REFERENCES EQUIPEMENT(num_serie)
);