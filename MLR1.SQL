DROP DATABASE IF EXISTS formation;

CREATE DATABASE IF NOT EXISTS formation;
USE formation;
# -----------------------------------------------------------------------------
#       TABLE : INSCRIPTION
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS INSCRIPTION
 (
   ID_INSCRIPTION INTEGER(2) NOT NULL  ,
   NAME CHAR(32) NULL  ,
   SPECIALISE CHAR(32) NULL  ,
   EMAIL CHAR(32) NULL  ,
   NDATE DATE NULL  ,
   PASSWORD CHAR(32) NULL  
   , PRIMARY KEY (ID_INSCRIPTION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : FORMATEUR
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS FORMATEUR
 (
   ID_FORMATEUR INTEGER(2) NOT NULL  ,
   ID_STAGIAIRE INTEGER(2) NOT NULL  ,
   COURS CHAR(32) NULL  ,
   ASSISTANCES CHAR(32) NULL  ,
   ID_COURS CHAR(32) NULL  
   , PRIMARY KEY (ID_FORMATEUR) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE FORMATEUR
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_FORMATEUR_STAGIAIRE
     ON FORMATEUR (ID_STAGIAIRE ASC);

# -----------------------------------------------------------------------------
#       TABLE : TYPE_COURS
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS TYPE_COURS
 (
   ID_TYPE INTEGER(2) NOT NULL  ,
   ID_FORMATEUR INTEGER(2) NOT NULL  ,
   COURS CHAR(32) NULL  
   , PRIMARY KEY (ID_TYPE) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE TYPE_COURS
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_TYPE_COURS_FORMATEUR
     ON TYPE_COURS (ID_FORMATEUR ASC);

# -----------------------------------------------------------------------------
#       TABLE : STAGIAIRE
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS STAGIAIRE
 (
   ID_STAGIAIRE INTEGER(2) NOT NULL  ,
   ID_INSCRIPTION INTEGER(2) NOT NULL  ,
   ID_FORMATION CHAR(32) NOT NULL  ,
   SUPPORT CHAR(32) NULL  
   , PRIMARY KEY (ID_STAGIAIRE) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE STAGIAIRE
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_STAGIAIRE_INSCRIPTION
     ON STAGIAIRE (ID_INSCRIPTION ASC);

CREATE  INDEX I_FK_STAGIAIRE_FORMATION
     ON STAGIAIRE (ID_FORMATION ASC);

# -----------------------------------------------------------------------------
#       TABLE : FORMATION
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS FORMATION
 (
   ID_FORMATION CHAR(32) NOT NULL  ,
   ID_FORMATEUR_RECRUTE INTEGER(2) NOT NULL  ,
   LIEU_DE_FORMATION CHAR(32) NULL  ,
   ID_STAGIAIRE INTEGER(2) NULL  ,
   ID_FORMATEUR INTEGER(2) NULL  
   , PRIMARY KEY (ID_FORMATION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE FORMATION
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_FORMATION_FORMATEUR
     ON FORMATION (ID_FORMATEUR_RECRUTE ASC);


# -----------------------------------------------------------------------------
#       CREATION DES REFERENCES DE TABLE
# -----------------------------------------------------------------------------


ALTER TABLE FORMATEUR 
  ADD FOREIGN KEY FK_FORMATEUR_STAGIAIRE (ID_STAGIAIRE)
      REFERENCES STAGIAIRE (ID_STAGIAIRE) ;


ALTER TABLE TYPE_COURS 
  ADD FOREIGN KEY FK_TYPE_COURS_FORMATEUR (ID_FORMATEUR)
      REFERENCES FORMATEUR (ID_FORMATEUR) ;


ALTER TABLE STAGIAIRE 
  ADD FOREIGN KEY FK_STAGIAIRE_INSCRIPTION (ID_INSCRIPTION)
      REFERENCES INSCRIPTION (ID_INSCRIPTION) ;


ALTER TABLE STAGIAIRE 
  ADD FOREIGN KEY FK_STAGIAIRE_FORMATION (ID_FORMATION)
      REFERENCES FORMATION (ID_FORMATION) ;


ALTER TABLE FORMATION 
  ADD FOREIGN KEY FK_FORMATION_FORMATEUR (ID_FORMATEUR_RECRUTE)
      REFERENCES FORMATEUR (ID_FORMATEUR) ;

