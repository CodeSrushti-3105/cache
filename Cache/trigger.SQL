-- Database Trigger  
-- Create a Library database with the schema Books(AccNo, Title, Author, Publisher, Count). 
-- a. Create a table Library_Audit with same fields as of Books and Date and status column 
-- b. Create a before trigger to insert records into Librry_Audit table 
-- if there is deletion in Books table, insert date of deletion and status as deleted 
-- Create a after trigger to insert records into Librry_Audit table if there is updation in Books table , insert date of updation and status as updated

CREATE DATABASE ASSIGNMENT5;

CREATE TABLE Library(
  ACCNO INT PRIMARY KEY,
  TITLE VARCHAR(100),
  AUTHOR VARCHAR(100),
  PUBLISHER VARCHAR(100),
  COUNT INT
);

CREATE TABLE Library_Audit(
  ACCNO INT,
  TITLE VARCHAR(100),
  AUTHOR VARCHAR(100),
  PUBLISHER VARCHAR(100),
  COUNT INT,
  DATE_ DATE,
  STATUS VARCHAR(50) 
);

CREATE OR REPLACE FUNCTION books_trg_before_delete() 
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO Library_Audit(ACCNO, TITLE, AUTHOR, PUBLISHER, COUNT, DATE_, STATUS) VALUES (
    OLD.ACCNO, OLD.TITLE, OLD.AUTHOR, OLD.PUBLISHER, OLD.COUNT, NOW(), 'DELETED'
  );
  RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION books_trg_after_update()
RETURNS TRIGGER AS $$
BEGIN 
  INSERT INTO Library_Audit(ACCNO, TITLE, AUTHOR, PUBLISHER, COUNT, DATE_, STATUS) VALUES (
    NEW.ACCNO, NEW.TITLE, NEW.AUTHOR, NEW.PUBLISHER, NEW.COUNT, NOW(), 'UPDATED'
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION books_trg_after_insert()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO Library_Audit(ACCNO, TITLE, AUTHOR, PUBLISHER, COUNT, DATE_, STATUS) VALUES (
    NEW.ACCNO, NEW.TITLE, NEW.AUTHOR, NEW.PUBLISHER, NEW.COUNT, NOW(), 'INSERTED'
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trg_before_delete 
BEFORE DELETE ON Library
FOR EACH ROW
EXECUTE FUNCTION books_trg_before_delete();

CREATE OR REPLACE TRIGGER trg_after_insert 
AFTER INSERT ON Library
FOR EACH ROW
EXECUTE FUNCTION books_trg_after_insert();

CREATE OR REPLACE TRIGGER trg_after_update 
AFTER UPDATE ON Library
FOR EACH ROW
EXECUTE FUNCTION books_trg_after_update();

INSERT INTO Library VALUES(1, 'Programming in C++', 'Raj Sharma', 'MP Publications Pvt. Ltd', 50);
INSERT INTO Library VALUES(2, 'Theory Of Life', 'Shantanu Patil', 'RZ Publications Pvt. Ltd', 35);
INSERT INTO Library VALUES(3, 'Introduction to MySQL', 'Rakesh Verma', 'Kunal Publications Pvt. Ltd', 75);

UPDATE Library SET AUTHOR = 'Raj Tilak' WHERE ACCNO = 1;

DELETE FROM Library WHERE AUTHOR = 'Rakesh Verma';

SELECT * FROM Library;  
SELECT * FROM Library_Audit;