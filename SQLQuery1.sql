CREATE DATABASE BSD

    USE BSD
    --1
    CREATE TABLE GROUPS(
        groups_id INT IDENTITY(1,1) PRIMARY KEY,
        nomination NVARCHAR(25),
        kurs INT

    ) 

    CREATE TABLE SUBJECTS(
        subjects_id INT IDENTITY(1,1) PRIMARY KEY,
        subjects NVARCHAR(50),
        times INT
    )

    CREATE TABLE STUDENTS(
        stud_id INT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(25),
        surname NVARCHAR(25),
        patronymic NVARCHAR(25),
        databirth DATE,
        groups_id INT
    ) 
    
    CREATE TABLE [PLAN](
        groups_id INT,
        subjects_id INT,
        PRIMARY KEY(groups_id, subjects_id)
    ) 
    --2
    ALTER  TABLE [STUDENTS] ADD CONSTRAINT FK_STUDENTS_GROUPS FOREIGN KEY (groups_id) REFERENCES GROUPS(groups_id);
    ALTER  TABLE [PLAN] ADD CONSTRAINT FK_PLAN_SUBJECTS FOREIGN KEY (subjects_id) REFERENCES SUBJECTS(subjects_id);
    ALTER  TABLE [PLAN] ADD CONSTRAINT FK_PLAN_GROUPS FOREIGN KEY (groups_id) REFERENCES GROUPS(groups_id)
    --3
    INSERT INTO GROUPS ( nomination, kurs)
        VALUES ('ПО135', 1) ,
         ('ПО235', 2) ,
         ('ПО335', 3);

    INSERT INTO STUDENTS ( name, surname, patronymic, databirth, groups_id)
        VALUES ('П','Федоренко', 'Р', '25-12-1997', 1) ,
         ( 'О','Зингел', NULL, '25-12-1985', 1) ,
         ( 'Н','Савицкая', NULL, '22-09-1987', 2),
         ( 'М','Ковальчук', 'Е', '17-06-1992', 2),
         ( 'Т','Ковриго', 'Р', '13-05-1992', 3),
         ( 'Н','Шарапо', NULL, '14-08-1992', 3)



    INSERT INTO SUBJECTS (subjects, times)
        VALUES ('Физика',  200) ,
         ('Математика',  120),
         ('Основы алгоритмизации',  70) ,
         ('Проектирование БД',  130) ,
         ('Средства визуального программирования',  90),
         ('Объектно-ориентированное программирование',  70)

    INSERT INTO [PLAN] (groups_id, subjects_id)
    VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (2, 4),
    (3, 5),
    (3, 6);

    SELECT stud.name, stud.surname, stud.patronymic, stud.databirth, gr.nomination, gr.kurs
    FROM STUDENTS stud
        JOIN GROUPS gr ON stud.groups_id = gr.groups_id;

    SELECT sub.subjects, gr.kurs, sub.times
    FROM [PLAN] pl
        JOIN SUBJECTS sub ON pl.subjects_id = sub.subjects_id
        JOIN GROUPS gr ON pl.groups_id = gr.groups_id;

    -- 4
    INSERT INTO GROUPS  (nomination, kurs)
    VALUES ('ПО134', 1);

    UPDATE STUDENTS SET groups_id = 4 WHERE groups_id = 1
    UPDATE [PLAN] SET groups_id = 4 WHERE groups_id = 1
    SELECT * FROM GROUPS;
    SELECT * FROM STUDENTS;
    SELECT * FROM [PLAN];
    --5
    DELETE FROM GROUPS where nomination = 'ПО135'
    --6
    UPDATE SUBJECTS
    SET times = 120
    WHERE subjects = 'Средства визуального программирования';

    UPDATE SUBJECTS
    SET times = 120
    WHERE subjects = 'Средства визуального программирования';
    --7
    ALTER TABLE SUBJECTS
    ADD KNOWCONT NVARCHAR(15);

    UPDATE SUBJECTS SET KNOWCONT = 'Экзамен' WHERE subjects_id IN (1, 2, 4, 5, 6);
    UPDATE SUBJECTS SET KNOWCONT = 'Зачет'   WHERE subjects_id = 3;

    SELECT * FROM SUBJECTS;
    --8
    ALTER TABLE STUDENTS DROP COLUMN patronymic;

    SELECT * FROM STUDENTS