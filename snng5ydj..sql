    CREATE DATABASE BASELZ
    
    USE BASELZ  
    DROP TABLE IF EXISTS GROUPS;
    CREATE TABLE GROUPS(
        groups_id INT PRIMARY KEY,
        nomination NVARCHAR(25),
        kurs NVARCHAR(25),

    ) 

    CREATE TABLE SUBJECTS(
        subjects_id INT PRIMARY KEY,
        subjects NVARCHAR(25),
        times INT
    )

    CREATE TABLE STUDENTS(
        stud_id INT PRIMARY KEY,
        name NVARCHAR(25),
        surname NVARCHAR(25),
        patronymic NVARCHAR(25),
        databirth NVARCHAR(25),
        groups_id INT
    ) 
    
    CREATE TABLE [PLAN](
        groups_id INT,
        subjects_id INT,
        PRIMARY KEY(groups_id, subjects_id)
    ) 
    IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_STUDENTS_GROUPS')
    ALTER TABLE STUDENTS DROP CONSTRAINT FK_STUDENTS_GROUPS;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PLAN_GROUPS')
    ALTER TABLE [PLAN] DROP CONSTRAINT FK_PLAN_GROUPS;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PLAN_SUBJECTS')
    ALTER TABLE [PLAN] DROP CONSTRAINT FK_PLAN_SUBJECTS;


    ALTER  TABLE [STUDENTS] ADD CONSTRAINT FK_STUDENTS_GROUPS FOREIGN KEY (groups_id) REFERENCES GROUPS(groups_id);
    ALTER  TABLE [PLAN] ADD CONSTRAINT FK_PLAN_SUBJECTS FOREIGN KEY (subjects_id) REFERENCES SUBJECTS(subjects_id);
    ALTER  TABLE [PLAN] ADD CONSTRAINT FK_PLAN_GROUPS FOREIGN KEY (groups_id) REFERENCES GROUPS(groups_id);

        INSERT INTO STUDENTS 
    VALUES ('Федоренко', 'П', 'Р', '25.12.1997') ,
    VALUES ('Зингел', 'О', NULL, '25.12.1985') ;
    VALUES ('Савицкая', 'Н', NULL, '22.09.1987');
    VALUES ('Ковальчук', 'М', 'Е', '17.06.1992');
    VALUES ('Ковриго', 'Т', 'Р', '13.05.1992');
    VALUES ('Шарапо', 'Н', NULL, '14.08.1992');

       INSERT INTO GROUPS 
    VALUES ('ПО135', 1) 
    VALUES ('ПО135', 1)
    VALUES ('ПО235', 2) 
    VALUES ('ПО235', 2) 
    VALUES ('ПО335', 3)
    VALUES ('ПО335', 3)

           INSERT INTO ... (subjects, kurs, times) 
    VALUES ('Физика ', 1, 200) 
    VALUES ('Математика', 1, 120)
    VALUES ('Основы алгоритмизации', 2, 70) 
    VALUES ('Проектирование БД', 2, 130) 
    VALUES ('Средства визуального программирования', 3, 90)
    VALUES ('Объектно-ориентированное программирование', 3, 70)

