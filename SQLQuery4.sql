create database UNIVER
use UNIVER
create table AUDITORIUM_TYPE 
(    AUDITORIUM_TYPE  char(10) constraint AUDITORIUM_TYPE_PK  primary key,  
      AUDITORIUM_TYPENAME  varchar(30)       
 )
insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) values ('LK', 'Lecture Hall');
insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) values ('LB-K', 'Computer Lab');
insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) values ('LK-K', 'Lecture Hall with Installed Pr');
insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) values ('LB-X', 'Chemistry Laboratory');
insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) values ('LB-SK', 'Specialized Computer Lab');
                      
-------------Создание и заполнение таблицы AUDITORIUM  
  create table AUDITORIUM 
(   AUDITORIUM   char(20)  constraint AUDITORIUM_PK  primary key,              
    AUDITORIUM_TYPE     char(10) constraint  AUDITORIUM_AUDITORIUM_TYPE_FK foreign key         
                      references AUDITORIUM_TYPE(AUDITORIUM_TYPE), 
   AUDITORIUM_CAPACITY  integer constraint  AUDITORIUM_CAPACITY_CHECK default 1  check (AUDITORIUM_CAPACITY between 1 and 300),  -- вместимость 
   AUDITORIUM_NAME      varchar(50)                                     
)
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('206-1', '206-1', 'LB-K', 15);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('301-1', '301-1', 'LB-K', 15);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('236-1', '236-1', 'LK', 60);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('313-1', '313-1', 'LK-K', 60);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('324-1', '324-1', 'LK-K', 50);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('413-1', '413-1', 'LB-K', 15);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('423-1', '423-1', 'LB-K', 90);
insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY) values ('408-2', '408-2', 'LK', 90);

-- Creating and populating the FACULTY table
create table FACULTY
(
    FACULTY char(10) constraint FACULTY_PK primary key,
    FACULTY_NAME varchar(50) default '???'
);

insert into FACULTY (FACULTY, FACULTY_NAME) values ('HTiT', 'Chemical Technology and Engineering');
insert into FACULTY (FACULTY, FACULTY_NAME) values ('LHF', 'Forestry Faculty');
insert into FACULTY (FACULTY, FACULTY_NAME) values ('IEF', 'Engineering and Economics Faculty');
insert into FACULTY (FACULTY, FACULTY_NAME) values ('TTLP', 'Technology and Engineering of the Forest Industry');
insert into FACULTY (FACULTY, FACULTY_NAME) values ('TOV', 'Technology of Organic Substances');
insert into FACULTY (FACULTY, FACULTY_NAME) values ('IT', 'Faculty of Information Technology');
------Создание и заполнение таблицы PROFESSION
   create table PROFESSION
  (   PROFESSION   char(20) constraint PROFESSION_PK  primary key,
       FACULTY    char(10) constraint PROFESSION_FACULTY_FK foreign key 
                            references FACULTY(FACULTY),
       PROFESSION_NAME varchar(100),    QUALIFICATION   varchar(50)  
  );  
 insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('IT', '1-40 01 02', 'Information Systems and Technologies', 'Software Engineer-System Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('IT', '1-47 01 01', 'Publishing', 'Editor-Technologist');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('IT', '1-36 06 01', 'Printing Equipment and Information Processing Systems', 'Electromechanical Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('HTiT', '1-36 01 08', 'Design and Production of Composite Materials Products', 'Mechanical Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('HTiT', '1-36 07 01', 'Machinery and Equipment for Chemical and Building Materials Industries', 'Mechanical Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('LHF', '1-75 01 01', 'Forestry', 'Forestry Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('LHF', '1-75 02 01', 'Garden and Landscape Construction', 'Garden and Landscape Construction Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('LHF', '1-89 02 02', 'Tourism and Environmental Management', 'Tourism Specialist');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('IEF', '1-25 01 07', 'Economics and Enterprise Management', 'Economist-Manager');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('IEF', '1-25 01 08', 'Accounting, Analysis, and Audit', 'Economist');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('TTLP', '1-36 05 01', 'Machinery and Equipment for the Forest Complex', 'Mechanical Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('TTLP', '1-46 01 01', 'Forestry Engineering', 'Technologist Engineer');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('TOV', '1-48 01 02', 'Chemical Technology of Organic Substances, Materials, and Products', 'Chemical Engineer-Technologist');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('TOV', '1-48 01 05', 'Chemical Technology of Wood Processing', 'Chemical Engineer-Technologist');
insert into PROFESSION(FACULTY, PROFESSION, PROFESSION_NAME, QUALIFICATION) values ('TOV', '1-54 01 03', 'Physical and Chemical Methods and Instruments for Product Quality Control', 'Certification Engineer');
------Создание и заполнение таблицы PULPIT
  create table  PULPIT 
(   PULPIT   char(20)  constraint PULPIT_PK  primary key,
    PULPIT_NAME  varchar(100), 
    FACULTY   char(10)   constraint PULPIT_FACULTY_FK foreign key 
                         references FACULTY(FACULTY) 
);  
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('ISiT', 'Information Systems and Technologies', 'IT');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LV', 'Forestry', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LU', 'Forest Management', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LZiDV', 'Forest Protection and Wood Science', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LKiP', 'Forest Cultivation and Soil Science', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('TiP', 'Tourism and Nature Management', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LPiSPS', 'Landscape Design and Garden-Park Construction', 'LHF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('TL', 'Forest Transportation', 'TTLP');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('LMiLZ', 'Forest Machinery and Logging Technologies', 'TTLP');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('TDiP', 'Wood Processing Technologies', 'TTLP');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('TiDID', 'Technologies and Design of Wood Products', 'TTLP');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('OH', 'Organic Chemistry', 'TOV');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('HPD', 'Chemical Wood Processing', 'TOV');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('TNViOHT', 'Inorganic Substances Technologies and General Chemical Technology', 'HTiT');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('PiAKHP', 'Chemical Production Processes and Equipment', 'HTiT');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('ETiM', 'Economic Theory and Marketing', 'IEF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('MiEP', 'Management and Economics of Natural Resources', 'IEF');
insert into PULPIT (PULPIT, PULPIT_NAME, FACULTY) values ('SBUAiA', 'Statistics, Accounting, Analysis, and Audit', 'IEF');  
             
------Создание и заполнение таблицы TEACHER
 create table TEACHER
 (   TEACHER    char(10)  constraint TEACHER_PK  primary key,
     TEACHER_NAME  varchar(100), 
     GENDER     char(1) CHECK (GENDER in ('m', 'f')),
     PULPIT   char(20) constraint TEACHER_PULPIT_FK foreign key 
                         references PULPIT(PULPIT) 
 );
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('SMLV', 'Smelov Vladimir Vladislavovich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('AKNVCH', 'Akunovich Stanislav Ivanovich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('KLSNV', 'Kolesnikov Vitaliy Leonidovich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('BRKVCH', 'Brakovich Andrey Igorevich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('DTK', 'Dyatko Alexander Arkadyevich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('URB', 'Urbanovich Pavel Pavlovich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('GRN', 'Gurin Nikolay Ivanovich', 'm', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('ZHLK', 'Zhilyak Nadezhda Aleksandrovna', 'f', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('MRZ', 'Moroz Elena Stanislavovna', 'f', 'ISiT');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('BRTSHVCH', 'Bartashevich Svyatoslav Aleksandrovich', 'm', 'PiAKHP');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('ARS', 'Arsentyev Vitaliy Arsentyevich', 'm', 'PiAKHP');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('BRNVSK', 'Baranovsky Stanislav Ivanovich', 'm', 'ETiM');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('NVRV', 'Neverov Alexander Vasilyevich', 'm', 'MiEP');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('RVKCH', 'Rovkach Andrey Ivanovich', 'm', 'LV');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('DMDK', 'Demidko Marina Nikolaevna', 'f', 'LPiSPS');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('BRG', 'Burganskaya Tatyana Minaevna', 'f', 'LPiSPS');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('RZH', 'Rozhkov Leonid Nikolaevich', 'm', 'LV');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('ZVGC', 'Zvyagintsev Vyacheslav Borisovich', 'm', 'LZiDV');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('BZBRDV', 'Bezborodov Vladimir Stepanovich', 'm', 'OH');
insert into TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT) values ('NSKVC', 'Naskovets Mikhail Trofimovich', 'm', 'TL');
------Создание и заполнение таблицы SUBJECT_T
create table SUBJECT_T
    (     SUBJECT_T  char(10) constraint SUBJECT_PK  primary key, 
           SUBJECT_NAME varchar(100) unique,
           PULPIT  char(20) constraint SUBJECT_PULPIT_FK foreign key 
                         references PULPIT(PULPIT)   
     );
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('DBMS', 'Database Management Systems', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('DB', 'Databases', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('IT', 'Information Technology', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('FAaP', 'Fundamentals of Algorithmization and Programming', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('KRC', 'Knowledge Representation in Computer Systems', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('NAP', 'Network Application Programming', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('MIOPS', 'Modeling of Information Processing Systems', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('ISD', 'Information Systems Design', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('CG', 'Computer Geometry', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('PMAFL', 'Printing Machines, Automata, and Flow Lines', 'PiAKHP');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('CMS', 'Computer Multimedia Systems', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('OPP', 'Organization of Printing Production', 'PiAKHP');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('DM', 'Discrete Mathematics', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('MP', 'Mathematical Programming', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('CL', 'Fundamentals of Computer Logic', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('OOP', 'Object-Oriented Programming', 'ISiT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('ENRM', 'Economics of Natural Resource Management', 'MiEP');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('ET', 'Economic Theory', 'ETiM');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('BFAaBwHB', 'Biology of Forest Animals and Birds with Hunting Basics', 'OH');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('FGPPM', 'Fundamentals of Garden, Park, and Forest Park Management', 'LPiSPS');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('EG', 'Engineering Geodesy', 'LU');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('F', 'Forestry', 'LZiDV');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('OC', 'Organic Chemistry', 'OH');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('TRP', 'Technology of Rubber Products', 'TNViOHT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('WTS', 'Water Transport of Wood', 'TL');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('TEfTH', 'Technology and Equipment for Timber Harvesting', 'LMiLZ');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('TMP', 'Technology of Mineral Processing', 'TNViOHT');
insert into SUBJECT_T (SUBJECT_T, SUBJECT_NAME, PULPIT) values ('AE', 'Applied Electrochemistry', 'TNViOHT');                                                                                                                                                      

------Создание и заполнение таблицы GROUPS
create table GROUPS 
(   IDGROUP  integer  identity(1,1) constraint GROUP_PK  primary key,              
    FACULTY   char(10) constraint  GROUPS_FACULTY_FK foreign key         
                                                         references FACULTY(FACULTY), 
     PROFESSION  char(20) constraint  GROUPS_PROFESSION_FK foreign key         
                                                         references PROFESSION(PROFESSION),
    YEAR_FIRST  smallint  check (YEAR_FIRST<=YEAR(GETDATE())),                  
  );
insert into GROUPS   (FACULTY,  PROFESSION, YEAR_FIRST )
        values ('HTiT', '1-40 01 02', 2013), --1
          ('HTiT', '1-40 01 02', 2012),
          ('HTiT', '1-40 01 02', 2011),
          ('HTiT', '1-40 01 02', 2010),
          ('HTiT', '1-47 01 01', 2013), --5th group
          ('HTiT', '1-47 01 01', 2012),
          ('HTiT', '1-47 01 01', 2011),
          ('HTiT', '1-36 06 01', 2010), --8th group
          ('HTiT', '1-36 06 01', 2013),
          ('HTiT', '1-36 06 01', 2012),
          ('HTiT', '1-36 06 01', 2011),
          ('HTiT', '1-36 01 08', 2013), --12th group
          ('HTiT', '1-36 01 08', 2012),
          ('HTiT', '1-36 07 01', 2011),
          ('HTiT', '1-36 07 01', 2010),
          ('TOV', '1-48 01 02', 2012), --16th group
          ('TOV', '1-48 01 02', 2011),
          ('TOV', '1-48 01 05', 2013),
          ('TOV', '1-54 01 03', 2012),
          ('LHF', '1-75 01 01', 2013), --20th group
          ('LHF', '1-75 02 01', 2012),
          ('LHF', '1-75 02 01', 2011),
          ('LHF', '1-89 02 02', 2012),
          ('LHF', '1-89 02 02', 2011),
          ('TTLP', '1-36 05 01', 2013),
          ('TTLP', '1-36 05 01', 2012),
          ('TTLP', '1-46 01 01', 2012), --27th group
          ('IEF', '1-25 01 07', 2013),
          ('IEF', '1-25 01 07', 2012),
          ('IEF', '1-25 01 07', 2010),
          ('IEF', '1-25 01 08', 2013),
          ('IEF', '1-25 01 08', 2012); --32nd group      
                          
------Создание и заполнение таблицы STUDENT
create table STUDENT 
(    IDSTUDENT   integer  identity(1000,1) constraint STUDENT_PK  primary key,
      IDGROUP   integer  constraint STUDENT_GROUP_FK foreign key         
                      references GROUPS(IDGROUP),        
      NAME   nvarchar(100), 
      BDAY   date,
      STAMP  timestamp,
      INFO     xml,
      FOTO     varbinary
 );
insert into STUDENT (IDGROUP,NAME, BDAY)
    values (2, 'Silyuk Valeriya Ivanovna',         '12.07.1994'),
            (2, 'Sergel Violetta Nikolaevna',      '06.03.1994'),
            (2, 'Dobrodey Olga Anatolyevna',       '09.11.1994'),
            (2, 'Podolyak Maria Sergeyevna',       '04.10.1994'),
            (2, 'Nikitenko Ekaterina Dmitrievna',  '08.01.1994'),
            (3, 'Yatskevich Galina Iosifovna',     '02.08.1993'),
            (3, 'Osadchaya Ela Vasilyevna',        '07.12.1993'),
            (3, 'Akulova Elena Gennadyevna',       '02.12.1993'),
            (4, 'Pleshkun Milana Anatolyevna',     '08.03.1992'),
            (4, 'Buyanova Maria Aleksandrovna',    '02.06.1992'),
            (4, 'Kharchenko Elena Gennadyevna',    '11.12.1992'),
            (4, 'Kruchenok Evgeniy Aleksandrovich','11.05.1992'),
            (4, 'Borokhovskiy Vitaliy Petrovich',  '09.11.1992'),
            (4, 'Matskevich Nadezhda Valeryevna',  '01.11.1992'),
            (5, 'Loginova Maria Vyacheslavovna',   '08.07.1995'),
            (5, 'Belko Natalya Nikolaevna',        '02.11.1995'),
            (5, 'Selilo Ekaterina Gennadyevna',    '07.05.1995'),
            (5, 'Drozd Anastasiya Andreevna',      '04.08.1995'),
            (6, 'Kozlovskaya Elena Evgenyevna',    '08.11.1994'),
            (6, 'Potapnin Kirill Olegovich',       '02.03.1994'),
            (6, 'Ravkovskaya Olga Nikolaevna',     '04.06.1994'),
            (6, 'Khodoronok Aleksandra Vadimovna', '09.11.1994'),
            (6, 'Ramuk Vladislav Yuryevich',       '04.07.1994'),
            (7, 'Neruganenok Maria Vladimirovna',  '03.01.1993'),
            (7, 'Tsyganok Anna Petrovna',          '12.09.1993'),
            (7, 'Masilevich Oksana Igorevna',      '12.06.1993'),
            (7, 'Alexievich Elizaveta Viktorovna', '09.02.1993'),
            (7, 'Vatolin Maksim Andreevich',       '04.07.1993'),
            (8, 'Sinitsa Valeriya Andreevna',      '08.01.1992'),
            (8, 'Kudryashova Alina Nikolaevna',    '12.05.1992'),
            (8, 'Migulina Elena Leonidovna',       '08.11.1992'),
            (8, 'Shpilenya Aleksey Sergeevich',     '12.03.1992'),
            (9, 'Astafyev Igor Aleksandrovich',    '10.08.1995'),
            (9, 'Gaytyukevich Andrey Igorevich',   '02.05.1995'),
            (9, 'Rucheniya Natalya Aleksandrovna', '08.01.1995'),
            (9, 'Tarasevich Anastasiya Ivanovna',  '11.09.1995'),
            (10, 'Zhoglin Nikolay Vladimirovich',  '08.01.1994'),
            (10, 'Sanko Andrey Dmitrievich',       '11.09.1994'),
            (10, 'Peshchur Anna Aleksandrovna',    '06.04.1994'),
            (10, 'Buchalis Nikita Leonidovich',    '12.08.1994');
insert into STUDENT (IDGROUP,NAME, BDAY)
    values (11, 'Lavrenchuk Vladislav Nikolaevich', '07.11.1993'),
            (11, 'Vlasik Evgeniya Viktorovna',      '04.06.1993'),
            (11, 'Abramov Denis Dmitrievich',       '10.12.1993'),
            (11, 'Olenchik Sergey Nikolaevich',     '04.07.1993'),
            (11, 'Savinko Pavel Andreevich',        '08.01.1993'),
            (11, 'Bakun Aleksey Viktorovich',       '02.09.1993'),
            (12, 'Ban Sergey Anatolevich',          '11.12.1995'),
            (12, 'Secheyko Ilya Aleksandrovich',    '10.06.1995'),
            (12, 'Kuzmicheva Anna Andreevna',       '09.08.1995'),
            (12, 'Burko Diana Frantsevna',          '04.07.1995'),
            (12, 'Danilenko Maksim Vasilyevich',    '08.03.1995'),
            (12, 'Zizyuk Olga Olegovna',            '12.09.1995'),
            (13, 'Sharapo Maria Vladimirovna',      '08.10.1994'),
            (13, 'Kasperovich Vadim Viktorovich',    '10.02.1994'),
            (13, 'Chuprygin Arseniy Aleksandrovich','11.11.1994'),
            (13, 'Voevodskaya Olga Leonidovna',     '10.02.1994'),
            (13, 'Metushevskiy Denis Igorevich',     '12.01.1994'),
            (14, 'Lovetskaya Valeriya Aleksandrovna','11.09.1993'),
            (14, 'Dvorak Antonina Nikolaevna',      '01.12.1993'),
            (14, 'Shchuka Tatyana Nikolaevna',      '09.06.1993'),
            (14, 'Koblinets Aleksandra Evgenyevna', '05.01.1993'),
            (14, 'Fomichevskaya Elena Ernestovna',  '01.07.1993'),
            (15, 'Besarab Margarita Vadimovna',     '07.04.1992'),
            (15, 'Baduro Viktoriya Sergeevna',       '10.12.1992'),
            (15, 'Tarasenko Olga Viktorovna',       '05.05.1992'),
            (15, 'Afanasyenko Olga Vladimirovna',   '11.01.1992'),
            (15, 'Chuykevich Irina Dmitrievna',      '04.06.1992'),
            (16, 'Brel Alesya Alekseevna',          '08.01.1994'),
            (16, 'Kuznetsova Anastasiya Andreevna', '07.02.1994'),
            (16, 'Tomina Karina Gennadievna',       '12.06.1994'),
            (16, 'Dubrova Pavel Igorevich',         '03.07.1994'),
            (16, 'Shpakov Viktor Andreevich',       '04.07.1994'),
            (17, 'Shneyder Anastasiya Dmitrievna',  '08.11.1993'),
            (17, 'Shygina Elena Viktorovna',        '02.04.1993'),
            (17, 'Klyueva Anna Ivanovna',           '03.06.1993'),
            (17, 'Domorad Marina Andreevna',        '05.11.1993'),
            (17, 'Linchuk Mikhail Aleksandrovich',  '03.07.1993'),
            (18, 'Vasilyeva Darya Olegovna',        '08.01.1995'),
            (18, 'Shchigelskaya Ekaterina Andreevna','06.09.1995'),
            (18, 'Sazonova Ekaterina Dmitrievna',   '08.03.1995'),
            (18, 'Bakunovich Alina Olegovna',       '07.08.1995');

------Создание и заполнение таблицы PROGRESS
create table PROGRESS
 (  SUBJECT_T   char(10) constraint PROGRESS_SUBJECT_FK foreign key
                      references SUBJECT_T(SUBJECT_T),                
     IDSTUDENT integer  constraint PROGRESS_IDSTUDENT_FK foreign key         
                      references STUDENT(IDSTUDENT),        
     PDATE    date, 
     NOTE     integer check (NOTE between 1 and 10)
  );
insert into PROGRESS (SUBJECT_T, IDSTUDENT, PDATE, NOTE)
    values  ('FAaP', 1001,  '01.10.2013',8),
            ('FAaP', 1002,  '01.10.2013',7),
            ('FAaP', 1003,  '01.10.2013',5),
            ('FAaP', 1005,  '01.10.2013',4);

insert into PROGRESS (SUBJECT_T, IDSTUDENT, PDATE, NOTE)
    values   ('DBMS', 1014,  '01.12.2013',5),
              ('DBMS', 1015,  '01.12.2013',9),
              ('DBMS', 1016,  '01.12.2013',5),
              ('DBMS', 1017,  '01.12.2013',4);
insert into PROGRESS (SUBJECT_T, IDSTUDENT, PDATE, NOTE)
    values ('CG',   1018,  '06.5.2013',4),
            ('CG',   1019,  '06.05.2013',7),
            ('CG',   1020,  '06.05.2013',7),
            ('CG',   1021,  '06.05.2013',9),
            ('CG',   1022,  '06.05.2013',5),
            ('CG',   1023,  '06.05.2013',6);

SELECT AUDITORIUM.AUDITORIUM, AUDITORIUM_TYPE.AUDITORIUM_TYPENAME
FROM AUDITORIUM Inner join AUDITORIUM_TYPE 
ON AUDITORIUM.AUDITORIUM_TYPE = AUDITORIUM_TYPE.AUDITORIUM_TYPE;

SELECT AUDITORIUM.AUDITORIUM, AUDITORIUM_TYPE.AUDITORIUM_TYPENAME
FROM AUDITORIUM Inner join AUDITORIUM_TYPE 
ON AUDITORIUM.AUDITORIUM_TYPE = AUDITORIUM_TYPE.AUDITORIUM_TYPE
Where AUDITORIUM_TYPE.AUDITORIUM_TYPENAME Like '%computer%';

SELECT FACULTY.FACULTY_NAME AS Факультет, PULPIT.PULPIT_NAME AS Кафедра,
GROUPS.PROFESSION AS Специальность, SUBJECT_T.SUBJECT_NAME AS Дисциплина,
STUDENT.NAME AS [Имя Студента],
Case
when PROGRESS.NOTE = 6 then 'six'
when PROGRESS.NOTE = 7 then 'seven'
when PROGRESS.NOTE = 8 then 'eight'
end AS Оценка
FROM PROGRESS Inner join SUBJECT_T
ON PROGRESS.SUBJECT_T = SUBJECT_T.SUBJECT_T
Inner join STUDENT
ON PROGRESS.IDSTUDENT = STUDENT.IDSTUDENT
Inner join GROUPS
ON STUDENT.IDGROUP = GROUPS.IDGROUP
Inner join PULPIT 
ON SUBJECT_T.PULPIT = PULPIT.PULPIT
Inner join FACULTY 
ON PULPIT.FACULTY = FACULTY.FACULTY
Where PROGRESS.NOTE between 6 and 8
ORDER BY PROGRESS.NOTE DESC


SELECT PULPIT.PULPIT_NAME AS Кафедра, isnull(TEACHER.TEACHER_NAME, '***') AS Преподаватель
FROM PULPIT Left Outer join TEACHER 
ON PULPIT.PULPIT = TEACHER.PULPIT


SELECT AT.AUDITORIUM_TYPE, NULL AS AUDITORIUM
FROM AUDITORIUM_TYPE AT FULL Outer join AUDITORIUM  
ON AT.AUDITORIUM_TYPE = AUDITORIUM .AUDITORIUM_TYPE
WHERE AUDITORIUM.AUDITORIUM_TYPE IS NULL


SELECT AT.AUDITORIUM_TYPE, NULL AS AUDITORIUM
FROM AUDITORIUM_TYPE AT Left Outer join AUDITORIUM A 
ON AT.AUDITORIUM_TYPE = A.AUDITORIUM_TYPE
WHERE A.AUDITORIUM_TYPE IS NULL

SELECT NULL AS AUDITORIUM_TYPE, A.AUDITORIUM
FROM AUDITORIUM_TYPE AT Right Outer join AUDITORIUM A
ON AT.AUDITORIUM_TYPE = A.AUDITORIUM_TYPE
WHERE AT.AUDITORIUM_TYPE IS NULL

SELECT AT.AUDITORIUM_TYPE, A.AUDITORIUM
FROM AUDITORIUM_TYPE AT FULL Outer join AUDITORIUM A 
ON AT.AUDITORIUM_TYPE = A.AUDITORIUM_TYPE


SELECT AUDITORIUM_TYPE.AUDITORIUM_TYPENAME AS [Тип аудитории], AUDITORIUM.AUDITORIUM_NAME AS [Название аудитории]
FROM AUDITORIUM_TYPE Cross join AUDITORIUM



SELECT PULPIT.PULPIT_NAME,FACULTY.FACULTY_NAME,PROFESSION.PROFESSION_NAME
FROM PULPIT,FACULTY,PROFESSION
Where FACULTY.FACULTY = PULPIT.FACULTY AND PROFESSION.FACULTY=FACULTY.FACULTY
    AND PROFESSION.PROFESSION_NAME IN (select PROFESSION_NAME from PROFESSION where (PROFESSION_NAME like '%technolog%'))

SELECT PULPIT.PULPIT_NAME,FACULTY.FACULTY_NAME,PROFESSION.PROFESSION_NAME
FROM PULPIT Inner join FACULTY 
ON PULPIT.FACULTY = FACULTY.FACULTY Inner join PROFESSION 
ON FACULTY.FACULTY = PROFESSION.FACULTY
Where PROFESSION.PROFESSION_NAME IN (select PROFESSION_NAME from PROFESSION where (PROFESSION_NAME like '%technolog%'))

SELECT PULPIT.PULPIT_NAME,FACULTY.FACULTY_NAME,PROFESSION.PROFESSION_NAME
FROM PULPIT Inner join FACULTY 
ON PULPIT.FACULTY = FACULTY.FACULTY Inner join PROFESSION 
ON FACULTY.FACULTY = PROFESSION.FACULTY 
     Where (PROFESSION_NAME Like '%technolog%')

SELECT a.AUDITORIUM,a.AUDITORIUM_TYPE,a.AUDITORIUM_CAPACITY
FROM AUDITORIUM a
    Where a.AUDITORIUM_CAPACITY = (select top(1) aa.AUDITORIUM_CAPACITY from AUDITORIUM aa where aa.AUDITORIUM_CAPACITY = a.AUDITORIUM_CAPACITY
        order by aa.AUDITORIUM_CAPACITY desc) ORDER BY a.AUDITORIUM_CAPACITY DESC

SELECT FACULTY.FACULTY_NAME
FROM FACULTY
Where not exists (select 1 from PULPIT where PULPIT.FACULTY = FACULTY.FACULTY)

SELECT IDGROUP
FROM GROUPS
Where  GROUPS.FACULTY Like 'IEF'
SELECT NAME
FROM STUDENT
Where IDGROUP IN (select IDGROUP 
from GROUPS
where  GROUPS.FACULTY like 'HTiT')

SELECT TOP(1) 
    (select avg(NOTE)from PROGRESS where SUBJECT_T like 'FAaP')ОАиП,
    (select avg(NOTE)from PROGRESS where SUBJECT_T like 'DBMS')СУБД,
    (select avg(NOTE)from PROGRESS where SUBJECT_T like 'CG')БД
    From PROGRESS

SELECT SUBJECT_T,NOTE 
FROM PROGRESS
 Where NOTE>=ALL(select NOTE from PROGRESS
        where SUBJECT_T like 'F%')

select SUBJECT_T,NOTE from PROGRESS
 where NOTE>ANY(select NOTE from PROGRESS
        where SUBJECT_T like 'F%')



SELECT AUDITORIUM_TYPE.AUDITORIUM_TYPE,
    max(AUDITORIUM_CAPACITY)[Максимальная вместимость],
    min(AUDITORIUM_CAPACITY)[Минимальная вместимость],
    avg(AUDITORIUM_CAPACITY)[Средняя вместимость],
    sum(AUDITORIUM_CAPACITY)[Суммарная вместимость],
    count(*)[Общее количество аудиторий данного типа]
FROM AUDITORIUM Inner join AUDITORIUM_TYPE 
ON AUDITORIUM.AUDITORIUM_TYPE = AUDITORIUM_TYPE.AUDITORIUM_TYPE
GROUP BY AUDITORIUM_TYPE.AUDITORIUM_TYPE
  
SELECT *
FROM (select Case when NOTE between 1 and 4 then 'Mark 1 - 4'
when NOTE between 5 and 7 then 'Mark 5 - 7'
else 'Mark > 8'
end [Пределы оценок], count(*)Количество
FROM PROGRESS GROUP BY Case
when NOTE between 1 and 4 then 'Mark 1 - 4'
when NOTE between 5 and 7 then 'Mark 5 - 7'
else 'Mark > 8' end) AS T
ORDER BY Case[Пределы оценок]
when 'Mark 1 - 4' then 3
when 'Mark 5 - 7' then 2
when 'Mark > 8' then 1
else 0
end

SELECT FACULTY.FACULTY, GROUPS.PROFESSION, STUDENT.IDGROUP, round(avg(cast(PROGRESS.NOTE as float(4))),2) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT
GROUP BY FACULTY.FACULTY,
GROUPS.PROFESSION,
STUDENT.IDGROUP
ORDER BY Средний_балл DESC
     
SELECT FACULTY.FACULTY, GROUPS.PROFESSION, STUDENT.IDGROUP, round(avg(cast(PROGRESS.NOTE as float(4))),2 ) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
Where PROGRESS.SUBJECT_T='FAaP' or PROGRESS.SUBJECT_T='CG'
GROUP BY FACULTY.FACULTY,
GROUPS.PROFESSION,
STUDENT.IDGROUP
ORDER BY Средний_балл DESC

SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
Where FACULTY.FACULTY='TOV'
GROUP BY GROUPS.PROFESSION,
PROGRESS.SUBJECT_T

SELECT SUBJECT_T, count(*)[Количество студентов] 
FROM PROGRESS
GROUP BY SUBJECT_T,
NOTE
HAVING PROGRESS.NOTE=8 or PROGRESS.NOTE=9



SELECT FACULTY.FACULTY, GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP = STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT 
Where FACULTY.FACULTY = 'HTiT'
GROUP BY ROLLUP( FACULTY.FACULTY,GROUPS.PROFESSION, PROGRESS.SUBJECT_T)

SELECT FACULTY.FACULTY, GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP = STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT 
Where FACULTY.FACULTY = 'HTiT'
GROUP BY CUBE( FACULTY.FACULTY,GROUPS.PROFESSION, PROGRESS.SUBJECT_T)

SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='HTiT'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T
UNION
SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='TOV'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T

SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='HTiT'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T
UNION ALL
SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='TOV'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T

SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='HTiT'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T
INTERSECT
SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='TOV'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T

SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='HTiT'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T
EXCEPT
SELECT GROUPS.PROFESSION, PROGRESS.SUBJECT_T, avg(PROGRESS.NOTE) AS Средний_балл
FROM FACULTY Inner join GROUPS 
ON FACULTY.FACULTY = GROUPS.FACULTY Inner join STUDENT 
ON GROUPS.IDGROUP=STUDENT.IDGROUP Inner join PROGRESS 
ON STUDENT.IDSTUDENT=PROGRESS.IDSTUDENT 
where FACULTY.FACULTY='TOV'
GROUP BY GROUPS.PROFESSION, PROGRESS.SUBJECT_T



SELECT TEACHER [Код],
TEACHER_NAME [Имя преподователя],
GENDER [Пол],
PULPIT [Код кафедры] from TEACHER

CREATE VIEW [Преподаватель]
as select TEACHER[Код],
TEACHER_NAME[Имя преподавателя],
GENDER[Пол],
PULPIT[Код кафедры] from TEACHER

SELECT * from [Преподаватель]

CREATE VIEW [Количество кафедр]
as select f.FACULTY[Факультет],
count(p.PULPIT)[Количество_кафедр]
FROM FACULTY f Join PULPIT p 
ON f.FACULTY=p.FACULTY
GROUP BY f.FACULTY

SELECT * from [Количество кафедр]

CREATE VIEW [Аудитории]
as select  AUDITORIUM,
AUDITORIUM_TYPE[Код],
AUDITORIUM_NAME[Имя_аудитории]
FROM AUDITORIUM  Where AUDITORIUM_TYPE Like'LK%'

SELECT * from [Аудитории]

CREATE VIEW [Лекционные_аудитории]
as select AUDITORIUM, 
AUDITORIUM_TYPE[Код], 
AUDITORIUM_NAME[Имя_аудитории]
FROM AUDITORIUM 
WHERE AUDITORIUM_TYPE Like 'LK%' WITH CHECK OPTION

INSERT INTO [Лекционные_аудитории] (AUDITORIUM, Код, Имя_аудитории) values ('299-1', 'LB-K', '336-1')
INSERT INTO [Лекционные_аудитории] (AUDITORIUM, Код, Имя_аудитории) values ('466-1', 'LK', '206-1')

SELECT * from [Лекционные_аудитории]

CREATE VIEW [Дисциплины]
as select TOP 100 SUBJECT_T.SUBJECT_T[Код],
SUBJECT_T.SUBJECT_NAME[Наименование дисциплины],
SUBJECT_T.PULPIT [Код кафедры]
FROM SUBJECT_T
ORDER BY SUBJECT_T.SUBJECT_NAME ASC

SELECT * from [Дисциплины]

ALTER VIEW [Количество кафедр] WITH SCHEMABINDING
as select FACULTY.FACULTY[Факультет],
count(PULPIT.PULPIT)[Количество_кафедр]
FROM  dbo.FACULTY Inner join dbo.PULPIT 
ON FACULTY.FACULTY=PULPIT.FACULTY 
GROUP BY FACULTY.FACULTY

select * from [Количество кафедр]



DECLARE @char char='r',
        @varchar varchar(4)='edje',
        @datetime datetime,
        @time time,
        @int int,
        @smallint smallint,
        @numeric numeric(12,5)
SET @datetime='22:00:01'
SET @time='22:00:00'
SET @int=12
SET @smallint=1
SET @numeric=12.2
SELECT @datetime as datetime,
       @time as time,
       @int as int;
PRINT 'smallint=' + cast(@smallint as varchar(10))
PRINT 'numeric=' + cast(@numeric as varchar(10))


DECLARE @all_capacity int = (select cast(sum(AUDITORIUM.AUDITORIUM_CAPACITY) as int) from AUDITORIUM)
DECLARE @amount_auditoriums int = (select cast(count(AUDITORIUM.AUDITORIUM) as int ) from AUDITORIUM)
DECLARE @avg_capacity int = (select cast(avg(AUDITORIUM.AUDITORIUM_CAPACITY) as int ) from AUDITORIUM)
DECLARE @amount_special_auditoriums int = (select cast(count(AUDITORIUM.AUDITORIUM) as int ) 
                   from AUDITORIUM where AUDITORIUM.AUDITORIUM_CAPACITY < @avg_capacity)
DECLARE @prosent float = cast(@amount_special_auditoriums as float)/cast(@all_capacity as float) *100
SELECT @all_capacity as int;
if @all_capacity>200
    begin 
        SELECT @amount_auditoriums as 'Количество аудиторий',
               @avg_capacity as 'Средняя вместимость',
               @amount_special_auditoriums as 'Специальные аудитории',
               @prosent as 'Процент специальных аудиторий'
    end
else if @all_capacity<200
    begin 
        SELECT @all_capacity as 'Общая вместимость'
    end

PRINT 'Значение переменной @@ROWCOUNT: ' + CAST(@@ROWCOUNT AS VARCHAR)
PRINT 'Значение переменной @@VERSION: ' + @@VERSION
PRINT 'Значение переменной @@SPID: ' + CAST(@@SPID AS VARCHAR)
PRINT 'Значение переменной @@ERROR: ' + CAST(@@ERROR AS VARCHAR)
PRINT 'Значение переменной @@SERVERNAME: ' + @@SERVERNAME
PRINT 'Значение переменной @@TRANCOUNT: ' + CAST(@@TRANCOUNT AS VARCHAR)
PRINT 'Значение переменной @@FETCH_STATUS: ' + CAST(@@FETCH_STATUS AS VARCHAR)
PRINT 'Значение переменной @@NESTLEVEL: ' + CAST(@@NESTLEVEL AS VARCHAR)

declare @x int=1,@t int=2,@z int
if (@t > @x) set @z=cast(power((sin(@t)),2) as int)
else if (@t < @x) set @z=cast(4*(@t + @x) as int)
else if (@t = @x) set @z=cast(1-(exp(@x-2)) as int)
print 'z=' + cast(@z as varchar(10))

DECLARE @FULL NVARCHAR(100)='Орешко Ксения Сергеевна' ,
  @SHORT NVARCHAR(100)
  SELECT @SHORT=SUBSTRING(@FULL, 1, CHARINDEX(' ', @FULL) - 1) + ' ' +
    LEFT(SUBSTRING(@FULL, CHARINDEX(' ', @FULL) + 1, LEN(@FULL)), 1) + '. ' +
    LEFT(REVERSE(SUBSTRING(REVERSE(@FULL), 1, CHARINDEX(' ', REVERSE(@FULL)) - 1)), 1) + '.'
  PRINT 'Полное ФИО: ' + @FULL
  PRINT 'Инициалы ФИО: ' + @SHORT

DECLARE @nextMonth DATE = DATEADD(MONTH, 1, GETDATE())
DECLARE @currentDate DATE = GETDATE()
SELECT NAME, BDAY, DATEDIFF(YEAR, BDAY, @currentDate) AS Age
FROM STUDENT

DECLARE @nextMonth1 DATE = DATEADD(MONTH, 1, GETDATE())
SELECT *
FROM STUDENT
WHERE MONTH(BDAY) = MONTH(@nextMonth1)

SELECT case
    when NOTE between 0 and 4 then '0-4'
    when NOTE between 5 and 7 then '5-7'
    when NOTE between 8 and 9 then '8-9'
    else '10' 
    end Note,count(*)[Amount]
    FROM PROGRESS Where SUBJECT_T='CG'
GROUP BY case 
    when NOTE between 0 and 4 then '0-4'
    when NOTE between 5 and 7 then '5-7'
    when NOTE between 8 and 9 then '8-9'
    else '10'
    end
	
CREATE Table #EXAMPLE
(number int , name varchar(25))
DECLARE @i int=0;
while @i<10
    begin 
        insert #EXAMPLE(number,name)
            values (@i,'ксения')
        if (@i%10=0)
        PRINT @i;
        set @i=@i+1;
    end

SELECT * FROM #EXAMPLE

DECLARE @x int =1
    print @x+1
    print @x+2
    RETURN 
    print @x+3

begin TRY 
    DECLARE @y int =1;
    set @y=cast(@y as int )/0;
end try
begin CATCH
    print ERROR_NUMBER()
    print ERROR_MESSAGE()
    print ERROR_LINE()
    print ERROR_PROCEDURE()
    print ERROR_SEVERITY()
    print ERROR_STATE()
end catch




EXEC SP_HELPINDEX 'AUDITORIUM'
EXEC SP_HELPINDEX 'AUDITORIUM_TYPE'
EXEC SP_HELPINDEX 'FACULTY'
EXEC SP_HELPINDEX 'PROFESSION'
EXEC SP_HELPINDEX 'PULPIT'
EXEC SP_HELPINDEX 'TEACHER'
EXEC SP_HELPINDEX 'SUBJECT_T'
EXEC SP_HELPINDEX 'GROUPS'
EXEC SP_HELPINDEX 'STUDENT'
EXEC SP_HELPINDEX 'PROGRESS'

CREATE Table #Class
(number int, amount_students int);

DECLARE @i int=0,@y int=1
while @i<1000
    begin 
        INSERT #Class(number,amount_students)
            values (@i,@y*10)
        if (@i%1000=0)
        print @i
        set @i=@i+1
    end


SELECT * FROM #Class
CREATE clustered index #Class_CL 
ON #Class(number asc)


CREATE Table #Flowers
(number int,name varchar(10));

DECLARE @i int=0
while @i<10000
    begin 
        INSERT #Flowers(number,name)
            values (@i+1,'rose')
        if (@i%10000=0)
        print @i
        set @i=@i+1
    end

SELECT * FROM #Flowers
CREATE index #Flowers_CL 
ON #Flowers(number,name)


CREATE Table #People_age
(number int,name varchar(10),age int);

DECLARE @i int=0
while @i<1000
    begin 
        DECLARE @y int=@i+1;
        INSERT #People_age(number,name,age)
            values (@i+1,'Ksenia',@y*10)
        if (@i%1000=0)
        print @i
        set @i=@i+1
    end

SELECT * FROM #People_age
SELECT * FROM #People_age Where age<100
CREATE index #People_age_CL 
ON #People_age(number) include (age)


CREATE TABLE #SOME5(
FLOUWER VARCHAR(20),
AMOUNT INT
)

DECLARE @jJ int=0
while @jj<10000
    begin
        INSERT #SOME5(FLOUWER,AMOUNT) 
		    values ('ROSE',30),
                   ('DEFAULDILE',19)
        if (@jj%10000=0)
        print @jj
        set @jj=@jj+1
end  
 SELECT * FROM #SOME5 Where AMOUNT between 18 and 19
 SELECT * FROM #SOME5 Where AMOUNT>19

 CREATE INDEX #SOME5_EX 
 ON #SOME5(AMOUNT) Where (AMOUNT>19)

use tempdb
CREATE Table #STUDENT(ID INT, NAME INT)

DECLARE @jj int = 0
while @jj<1000
   begin
      INSERT #STUDENT(ID)
          values(@jj)
      if(@jj!=1000)
      set @jj+=1
end
CREATE index #IN5 
ON #STUDENT(ID)
INSERT top(4000) #STUDENT(ID) SELECT ID FROM #STUDENT

SELECT name[индекс], avg_fragmentation_in_percent[фрагментация(%)]
FROM sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#STUDENT'), null, null, null)ss
join sys.indexes ii 
ON ss.object_id = ii.object_id and ss.index_id=ii.index_id
Where name is not null

DECLARE @counter INT = 0;
DECLARE @total_rows INT = (SELECT COUNT(*) FROM #STUDENT);

WHILE @counter < (@total_rows * 0.91)
BEGIN
    DELETE TOP (10) FROM #STUDENT;
    SET @counter += 10;
END;


ALTER index #IN5 
ON #STUDENT REORGANIZE

SELECT name[индекс], avg_fragmentation_in_percent[фрагментация(%)]
FROM sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#STUDENT'), null, null, null)ss
join sys.indexes ii 
ON ss.object_id = ii.object_id and ss.index_id=ii.index_id
Where name is not null

ALTER index #IN5 
ON #STUDENT REBUILD

SELECT name[индекс], avg_fragmentation_in_percent[фрагментация(%)]
FROM sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#STUDENT'), null, null, null)ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id=ii.index_id
Where name is not null



CREATE Table #MyTable (
    ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

DECLARE @i INT = 1;
WHILE @i <= 10000
BEGIN
    INSERT INTO #MyTable (ID, Name)
    VALUES (@i, 'Name_' + CAST(@i AS VARCHAR(10)));
    SET @i = @i + 1;
END;

UPDATE #MyTable SET Name = 'NewName' WHERE ID BETWEEN 1 AND 5000;

CREATE NONCLUSTERED INDEX IX_Name 
ON #MyTable (Name)
WITH (FILLFACTOR = 80); 

SELECT name [Индекс], avg_fragmentation_in_percent [Фрагментация (%)]
FROM sys.dm_db_index_physical_stats(DB_ID(N'TEMPDB'), 
OBJECT_ID(N'#TempTable'), NULL, NULL, NULL) ss  JOIN sys.indexes ii
ON ss.object_id = ii.object_id and ss.index_id = ii.index_id  Where name is not null

SELECT *
FROM #MyTable

create table #Table (
  ID INT ,
  TITLE VARCHAR(50),
  COUNTT INT,
);

DECLARE @i INT = 1;
WHILE @i <= 1000
BEGIN
    INSERT INTO #Table (ID, TITLE, COUNTT)
    VALUES (@i, 'Name_' + CAST(@i AS VARCHAR(10)), @i);
    SET @i = @i + 1;
END;

 CREATE INDEX #index 
 ON #Table(COUNTT) Where (COUNTT>19)
 drop index #index on #Table
select * from #Table

 SELECT * FROM #Table Where COUNTT between 15 and 30
 SELECT * FROM #Table Where COUNTT>19

drop index #index on #Table



DECLARE @SUB VARCHAR(10)
DECLARE @TI VARCHAR(10)=''
DECLARE ZKSUB CURSOR FOR SELECT SUBJECT_T FROM SUBJECT_T WHERE PULPIT='ISiT'
OPEN ZKSUB
FETCH ZKSUB INTO @SUB
PRINT 'NAME_OF_DISCIPLINES'
WHILE @@FETCH_STATUS=0
BEGIN
SET @TI=RTRIM(@SUB)+','+@TI
FETCH ZKSUB INTO @SUB
END
PRINT @TI
CLOSE ZKSUB



DECLARE NOTE CURSOR LOCAL                            
FOR SELECT NOTE  FROM PROGRESS WHERE SUBJECT_T='OAiP'
DECLARE @TV CHAR(20)
DECLARE @NOTEE INT
OPEN  NOTE 
FETCH NOTE INTO @NOTEE
PRINT @NOTEE 
GO 
DECLARE @TV CHAR(20)
DECLARE @NOTEE INT
OPEN  NOTE 
FETCH NOTE INTO @TV,@NOTEE
PRINT @TV+@NOTEE 

DECLARE NOTE CURSOR GLOBAL                            
FOR SELECT NOTE  FROM PROGRESS WHERE SUBJECT_T='OAiP'
DECLARE @NOTEE INT
OPEN  NOTE 
FETCH NOTE INTO @NOTEE
PRINT @NOTEE 
GO 
DECLARE @TV CHAR(20)
DECLARE @NOTEE INT
OPEN  NOTE 
FETCH NOTE INTO @NOTEE
PRINT @NOTEE 



     DECLARE @tid char(10), @tnm char(40);  
     DECLARE auditor CURSOR LOCAL STATIC                              
     for SELECT auditorium, auditorium_name 
     FROM dbo.auditorium where auditorium_type = 'LK-K';           
     open auditor;
     print   'Amount of lines : '+cast(@@CURSOR_ROWS as varchar(5)); 
     UPDATE auditorium set auditorium_capacity = 15 where auditorium_type = 'LK-K';
      INSERT auditorium (auditorium, auditorium_type, auditorium_capacity,    
                                auditorium_name) 
                   values (18, 'LK-K', 200, 18); 

  FETCH  auditor into @tid, @tnm;     
  while @@fetch_status = 0                                    
      begin 
          print @tid + ' '+ @tnm;      
          fetch auditor into @tid, @tnm; 
       end;          
   CLOSE  auditor;




       DECLARE @tid char(10), @tnm char(40);  
  DECLARE auditor CURSOR LOCAL DYNAMIC                              
     for SELECT auditorium, auditorium_name 
           FROM dbo.auditorium where auditorium_type = 'LK-K';           
  open auditor;
  print   'Amount of lines : '+cast(@@CURSOR_ROWS as varchar(5)); 
      UPDATE auditorium set auditorium_capacity = 15 where auditorium_type = 'LK-K';
      INSERT auditorium (auditorium, auditorium_type, auditorium_capacity,    
                                auditorium_name) 
                   values (20, 'LK-K', 300, 18);
  FETCH  auditor into @tid, @tnm;     
  while @@fetch_status = 0                                    
      begin 
          print @tid + ' '+ @tnm;      
          fetch auditor into @tid, @tnm; 
       end;          
     CLOSE  auditor;



DECLARE @SUBJECT_T VARCHAR(50), @IDSTUDENT INT, @PDATE DATE, @NOTE INT
DECLARE СС CURSOR local dynamic SCROLL FOR SELECT SUBJECT_T, IDSTUDENT, PDATE, NOTE
FROM PROGRESS
ORDER BY SUBJECT_T, IDSTUDENT
OPEN СС
FETCH FIRST FROM СС INTO @SUBJECT_T, @IDSTUDENT, @PDATE, @NOTE
PRINT 'FETCH FIRST ROW ONLY:'
PRINT 'Subject: ' + @SUBJECT_T + ', ID: ' + CAST(@IDSTUDENT AS VARCHAR(10)) + ', Date: ' + CONVERT(VARCHAR(10), @PDATE, 104) + 
', Note: ' + CAST(@NOTE AS VARCHAR(10))

 
 DECLARE @S VARCHAR(20), @I INT, @N INT
 DECLARE NOTE2 CURSOR LOCAL DYNAMIC 
 FOR SELECT SUBJECT_T, IDSTUDENT,NOTE 
 FROM PROGRESS FOR UPDATE
 OPEN NOTE2
 FETCH NOTE2 INTO @S,@I,@N
 DELETE PROGRESS WHERE CURRENT OF NOTE2
 FETCH NOTE2 INTO  @S,@I,@N
 UPDATE PROGRESS SET NOTE=NOTE-2 
 WHERE CURRENT OF NOTE2
 CLOSE NOTE2
 
 SELECT * FROM PROGRESS
 


DECLARE @IDSTUDENT INT
DECLARE StudentCursor CURSOR FOR
SELECT p.IDSTUDENT
FROM PROGRESS p
INNER JOIN STUDENT s ON p.IDSTUDENT = s.IDSTUDENT
INNER JOIN GROUPS g ON s.IDGROUP = g.IDGROUP
WHERE p.NOTE < 4
OPEN StudentCursor
FETCH NEXT FROM StudentCursor INTO @IDSTUDENT
WHILE @@FETCH_STATUS = 0
BEGIN
DELETE FROM PROGRESS
WHERE IDSTUDENT = @IDSTUDENT
FETCH NEXT FROM StudentCursor INTO @IDSTUDENT
END
CLOSE StudentCursor
DEALLOCATE StudentCursor



DECLARE @IDSTUDENT1 INT
DECLARE StudentCursor CURSOR FOR
SELECT IDSTUDENT
FROM PROGRESS
WHERE IDSTUDENT = 1005
OPEN StudentCursor
FETCH NEXT FROM StudentCursor INTO @IDSTUDENT1
WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE PROGRESS
    SET NOTE = NOTE + 1
    WHERE IDSTUDENT = @IDSTUDENT1

FETCH NEXT FROM StudentCursor INTO @IDSTUDENT1
END
CLOSE StudentCursor
DEALLOCATE StudentCursor

select * from PROGRESS






--12

SET NOCOUNT ON
IF EXISTS(SELECT * FROM SYS.objects WHERE OBJECT_ID=object_id(N'DBO.X'))
DROP TABLE X;
DECLARE @C INT,@FLAG CHAR='C';
SET IMPLICIT_TRANSACTIONS ON;
CREATE TABLE X (K INT);
INSERT X VALUES(1),(2),(3);
SET @C=(SELECT COUNT(*) FROM X);
PRINT 'amount of lines X:' + CAST(@C AS VARCHAR(2));
IF @FLAG ='C' COMMIT;
ELSE ROLLBACK;
SET IMPLICIT_TRANSACTIONS OFF
IF EXISTS(SELECT * FROM SYS.objects WHERE OBJECT_ID=object_id(N'DBO.X'))
PRINT 'table X exists';
ELSE PRINT 'table X not exist';



BEGIN TRY
    BEGIN TRAN
    DELETE AUDITORIUM WHERE AUDITORIUM_CAPACITY=60;
    INSERT AUDITORIUM VALUES ('236-1','LK',60,'236-1');
    COMMIT TRAN;
END TRY
BEGIN CATCH
    PRINT 'error:' + case
    WHEN ERROR_NUMBER()=2627 AND PATINDEX('%PK_AUDITORIUM%',ERROR_MESSAGE())>0
    THEN 'this capacity we already met'
    ELSE 'unknown error:' + CAST(ERROR_NUMBER() AS VARCHAR(5)) + ERROR_MESSAGE()
END;
IF @@TRANCOUNT>0 ROLLBACK TRAN;
END CATCH;


DECLARE @POINT VARCHAR(32);
BEGIN TRY 
BEGIN TRAN 
    DELETE AUDITORIUM WHERE AUDITORIUM_CAPACITY=60;
    SET @POINT ='P1';SAVE TRAN @POINT;
    INSERT AUDITORIUM VALUES ('236-1','LK',60,'236-1');
    SET @POINT='P2';SAVE TRAN @POINT;
    COMMIT TRAN;
END TRY
BEGIN CATCH
    PRINT 'error:' + case
    WHEN ERROR_NUMBER()=2627 AND PATINDEX('%PK_AUDITORIUM%',ERROR_MESSAGE())>0
    THEN 'this capacity we already met'
    ELSE 'unknown error:' + CAST(ERROR_NUMBER() AS VARCHAR(5)) + ERROR_MESSAGE()
END;
IF @@TRANCOUNT>0
BEGIN
PRINT 'control point:' +@POINT;
ROLLBACK TRAN @POINT;
COMMIT TRAN;
END;
END CATCH;


--A--
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
BEGIN TRANSACTION
--T1
SELECT @@SPID,'INSERT AUDITORIUM''AUDITORIUM_TYPEE',*FROM AUDITORIUM WHERE AUDITORIUM_TYPE='LK';
SELECT @@SPID,'UPDATE AUDITORIUM_TYPE''AUDITORIUM_TYPEE', AUDITORIUM_TYPE FROM AUDITORIUM_TYPE WHERE AUDITORIUM_TYPE='LK';
COMMIT;
--T2
--B--
BEGIN TRANSACTION
SELECT @@SPID 

UPDATE AUDITORIUM_TYPE SET AUDITORIUM_TYPENAME  =  'XXX' 
where AUDITORIUM_TYPE = 'LK'
--T1
--T2
ROLLBACK;


-- A ---
set transaction isolation level READ COMMITTED 
begin transaction 
select count(*) from AUDITORIUM_TYPE WHERE AUDITORIUM_TYPE='LK';
	-------------------------- t1 ------------------ 
	-------------------------- t2 -----------------
select  'update AUDITORIUM_TYPE'  'RESULT', count(*)
from AUDITORIUM_TYPE WHERE AUDITORIUM_TYPE='LK';
commit; 

--- B ---	
begin transaction 	  
-------------------------- t1 --------------------
update AUDITORIUM_TYPE SET AUDITORIUM_TYPE='LK-K' 
where AUDITORIUM_TYPE='LK-K' 
commit; 
	-------------------------- t2 --------------------

-- A ---
set transaction isolation level  REPEATABLE READ 
	begin transaction 
	select AUDITORIUM_TYPENAME from AUDITORIUM_TYPE where AUDITORIUM_TYPE = 'LK';
	-------------------------- t1 ------------------ 
	-------------------------- t2 -----------------
select  case
          when AUDITORIUM_NAME = 'Computer Lab' then 'insert  AUDITORIUM'  else ' ' 
end 'RESULT', AUDITORIUM_TYPE from AUDITORIUM  where AUDITORIUM_TYPE = 'LK';
commit; 

--- B ---	
begin transaction 	  
	-------------------------- t1 --------------------
          insert AUDITORIUM values ('333-3',  'LK',  780,  '333-3');
commit; 
	-------------------------- t2 --------------------

      --A---
 SET TRAN ISOLATION LEVEL SERIALIZABLE
 BEGIN TRAN
 DELETE PROGRESS WHERE NOTE='3'
 INSERT PROGRESS VALUES('FAaP', 1002,  '01.10.2013',7)
 UPDATE PROGRESS SET SUBJECT_T='DBMS' WHERE NOTE='2'
 SELECT NOTE FROM PROGRESS WHERE SUBJECT_T='DBMS'
 ------T1-----
  SELECT NOTE FROM PROGRESS WHERE SUBJECT_T='DBMS'
  -----T2----
  COMMIT
  ----B---
  SET TRAN ISOLATION LEVEL SERIALIZABLE
 BEGIN TRAN
 DELETE PROGRESS WHERE NOTE='3'
 INSERT PROGRESS VALUES('FAaP', 1002,  '01.10.2013',7)
 UPDATE PROGRESS SET SUBJECT_T='DBMS' WHERE NOTE='2'
 SELECT NOTE FROM PROGRESS WHERE SUBJECT_T='DBMS'
 -----T1----
 COMMIT
   SELECT NOTE FROM PROGRESS WHERE SUBJECT_T='DBMS'
--8
BEGIN TRAN
INSERT AUDITORIUM_TYPE VALUES ('LK-B','XXX');
BEGIN TRAN 
UPDATE AUDITORIUM SET AUDITORIUM_TYPE='LK-B' WHERE AUDITORIUM_TYPE='LK-B';
COMMIT;
IF @@TRANCOUNT>0 ROLLBACK;
SELECT 
(SELECT COUNT(*)FROM AUDITORIUM WHERE AUDITORIUM_TYPE='LK-B')'AUDITORIUM',
(SELECT COUNT(*)FROM AUDITORIUM_TYPE WHERE AUDITORIUM_TYPE='LK-B')'AUDITORIUM_TYPE'






--13
--1
USE UNIVER
GO
CREATE PROCEDURE PSUBJECT
    @K INT OUTPUT
AS 
BEGIN 
    SELECT * FROM SUBJECT_T;
    SET @K = (SELECT COUNT(*) FROM SUBJECT_T);
END;
GO
DECLARE @K INT = 0;
EXEC PSUBJECT @K OUTPUT;
PRINT 'AMOUNT OF LINES: ' + CAST(@K AS VARCHAR(3));
--2
GO
ALTER PROCEDURE PSUBJECT 
    @P VARCHAR(20),
    @C INT OUTPUT
AS 
    BEGIN 
        DECLARE @K INT=(SELECT COUNT(*) FROM SUBJECT_T);
        PRINT 'PARAMETERS: @P='+@P+', @C='+CAST(@C AS VARCHAR(3));
        SELECT * FROM SUBJECT_T WHERE PULPIT=@P;
        SET @C=@@ROWCOUNT;
        RETURN @K;
    END;
GO
DECLARE @K INT = 0,@P VARCHAR(20),@R INT= 0;
EXEC @K = PSUBJECT @P = 'ISiT',@C = @R OUTPUT;
PRINT 'AMOUNT OF SUBJECTS=' + CAST(@K AS VARCHAR(3));
PRINT 'AMOUNT OF SUBJECTS ON THIS PULPIT' + CAST(@P AS VARCHAR(3)) + '=' + CAST(@R AS VARCHAR(3));
--3
GO
ALTER PROCEDURE PSUBJECT @P VARCHAR(20)
AS
BEGIN 
    SELECT *  FROM SUBJECT_T WHERE PULPIT = @P;
END;
CREATE TABLE #SUBJECT_tt
    (SUBJECT_T NVARCHAR(50) PRIMARY KEY,
     SUBJECT_NAME NVARCHAR(50),
     PULPIT NVARCHAR(10));
INSERT into #SUBJECT_tt EXEC PSUBJECT @P='ISiT';
SELECT * FROM #SUBJECT_tt;
exec PSUBJECT @P='ISiT';
GO
--4
GO
CREATE PROCEDURE PAUDITORIUM_INSERT
    @A CHAR(20),
    @N VARCHAR(50),
    @C INT = 0,
    @T CHAR(10)
AS 
BEGIN
    DECLARE @RC INT =1;
    BEGIN TRY 
        INSERT INTO AUDITORIUM(AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_CAPACITY, AUDITORIUM_TYPE)
            VALUES (@A,@N,@C,@T)
        SET @RC = 0;
    END TRY
    BEGIN CATCH 
        PRINT 'NUMBER OF MISTAKE :' + CAST(ERROR_NUMBER() AS VARCHAR(6));
        PRINT 'MESSAGE :' + ERROR_MESSAGE();
        PRINT 'LEVEL:' + CAST(ERROR_SEVERITY()AS VARCHAR(6));
        PRINT 'METKA:' + CAST(ERROR_STATE() AS VARCHAR(8));
        PRINT 'NUMBER OF LINE :' + CAST(ERROR_LINE() AS VARCHAR(8));
        IF ERROR_PROCEDURE() IS NOT NULL
            PRINT 'NAME OF PROCEDURE:' +ERROR_PROCEDURE();
            SET @RC = -1;
    END CATCH;
RETURN @RC;
END;
GO
DECLARE @RC INT;
EXEC @RC = PAUDITORIUM_INSERT @A='101-3',@N='LK',@C=30,@T='101-3';
PRINT 'CODE OF MISTAKE:' + CAST (@RC AS VARCHAR(3));
--5
GO
CREATE PROCEDURE SUBJECT_REPORT @P CHAR(10)
AS 
BEGIN
DECLARE @RC INT = 1;
BEGIN TRY  
    DECLARE @SB CHAR(20),@STR CHAR(300) = '';
    DECLARE SUB CURSOR FOR 
        SELECT SUBJECT_T FROM SUBJECT_T WHERE PULPIT = @P;
        IF NOT EXISTS(SELECT SUBJECT_T FROM SUBJECT_T WHERE PULPIT = @P)
            RAISERROR('MISTAKE',11,1);
        ELSE 
        OPEN SUB;
        FETCH SUB INTO @SB;
        PRINT 'SUBJECTS : ';
        WHILE @@FETCH_STATUS=0
        BEGIN 
            SET @STR=RTRIM(@SB) + ',' + @STR;
            SET @RC = @RC + 1;
            FETCH SUB INTO @SB;
        END;
        PRINT @STR;
        CLOSE SUB;
        RETURN @RC
END TRY
BEGIN CATCH 
    PRINT 'MISTAKE WITH PARAMETERS'
    IF ERROR_PROCEDURE() IS NOT NULL 
        PRINT 'NAME OF PROCEDURE:' +ERROR_PROCEDURE();
        SET @RC = -1;
        RETURN @RC;
END CATCH;
RETURN @RC
END;
GO
DECLARE @RC INT;
EXEC @RC = SUBJECT_REPORT @P = 'ISiT';
PRINT 'AMOUNT OF SUBJECTS=' + CAST(@RC AS VARCHAR(3));
--6
GO
CREATE PROCEDURE PAUDITORIUM_INSERT_X
    @A CHAR(20),
    @N VARCHAR(50),
    @C INT = 0,
    @T CHAR(10),
    @TN VARCHAR(50)
AS 
BEGIN
    DECLARE @RC INT = 1;
    BEGIN TRY 
        SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
        BEGIN TRAN 
        INSERT INTO AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME)
            VALUES (@T, @TN);
        EXEC @RC = PAUDITORIUM_INSERT @A, @N, @C, @T;
        COMMIT TRAN;
        RETURN @RC;
    END TRY
    BEGIN CATCH
        PRINT 'NUMBER OF MISTAKE: ' + CAST(ERROR_NUMBER() AS VARCHAR(6));
        PRINT 'MESSAGE: ' + ERROR_MESSAGE();
        PRINT 'LEVEL: ' + CAST(ERROR_SEVERITY() AS VARCHAR(6));
        PRINT 'METKA: ' + CAST(ERROR_STATE() AS VARCHAR(8));
        PRINT 'NUMBER OF LINE: ' + CAST(ERROR_LINE() AS VARCHAR(8));       
        IF ERROR_PROCEDURE() IS NOT NULL
            PRINT 'NAME OF PROCEDURE: ' + ERROR_PROCEDURE();
            SET @RC = -1; 
        IF @@TRANCOUNT > 0 
        BEGIN
            ROLLBACK TRAN;
            SET @RC = -1;
        END
    END CATCH;   
RETURN @RC;
END;
GO
DECLARE @RC INT;
EXEC @RC = PAUDITORIUM_INSERT_X @A = '102-4', @N = 'LK-K', @C = 30, @T = '102-4', @TN = 'XYX';
PRINT 'CODE OF MISTAKE: ' + CAST(@RC AS VARCHAR(3));











--14
--1
GO
CREATE FUNCTION COUNT_STUDENTS(@FACULTY VARCHAR(20)) RETURNS INT 
AS 
    BEGIN 
        DECLARE @RC INT =0;
        SET @RC=(SELECT COUNT(S.NAME)
        FROM STUDENT S JOIN GROUPS G ON S.IDGROUP=G.IDGROUP
        JOIN  FACULTY F ON G.FACULTY=F.FACULTY  WHERE F.FACULTY=@FACULTY)
    RETURN @RC;
    END;
GO
drop function COUNT_STUDENTS
DECLARE @FACULTY int = dbo.COUNT_STUDENTS('TOV');
PRINT 'AMOUNT OF STUDENTS=' + CAST(@FACULTY AS VARCHAR(20));
--1.2
GO
ALTER FUNCTION COUNT_STUDENTS(@FACULTY VARCHAR(20)=NULL,@PROF VARCHAR(20)=NULL) RETURNS INT
AS 
    BEGIN
        DECLARE @RC INT =0;
        SET @RC=(SELECT COUNT(S.IDSTUDENT)
        FROM STUDENT S JOIN GROUPS G ON S.IDGROUP=G.IDGROUP
        JOIN  FACULTY F ON G.FACULTY=F.FACULTY  WHERE F.FACULTY=@FACULTY AND G.PROFESSION=@PROF)
            RETURN @RC;
    END;
GO
SELECT dbo.COUNT_STUDENTS('HTiT','1-40 01 02') ;
--2
GO
CREATE FUNCTION FSUBJECTS(@P VARCHAR(20)) RETURNS VARCHAR(300)
AS
BEGIN
    DECLARE @TV VARCHAR(20);
    DECLARE @T VARCHAR(300) = 'SUBJECTS: ';
    
    DECLARE SUB CURSOR LOCAL FOR
    SELECT SUBJECT_T FROM SUBJECT_T WHERE PULPIT = @P;
    
    OPEN SUB
    FETCH NEXT FROM SUB INTO @TV;
    
    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @T = @T + ',' + RTRIM(@TV);
        FETCH NEXT FROM SUB INTO @TV;
    END;
    
    CLOSE SUB;
    DEALLOCATE SUB;

    RETURN @T;
END;
GO
SELECT PULPIT, dbo.FSUBJECTS(PULPIT) AS SUBJECTS FROM SUBJECT_T;
--3
GO
CREATE FUNCTION FFACPUL (@F VARCHAR(20),@P VARCHAR (20)) RETURNS TABLE
AS RETURN 
SELECT F.FACULTY,P.PULPIT FROM FACULTY F FULL JOIN PULPIT P ON F.FACULTY = P.FACULTY
WHERE F.FACULTY = ISNULL(@F,F.FACULTY)
AND P.PULPIT = ISNULL(@P,P.PULPIT);
GO
SELECT * FROM dbo.FFACPUL(NULL,NULL);
SELECT * FROM dbo.FFACPUL('HTiT',NULL);
SELECT * FROM dbo.FFACPUL(NULL,'TNViOHT');
SELECT * FROM dbo.FFACPUL('HTiT','TNViOHT');
--4
GO 
CREATE FUNCTION FCTEACHER (@P VARCHAR (20)) RETURNS INT 
AS 
BEGIN 
    DECLARE @RC INT  = (SELECT COUNT(TEACHER) FROM TEACHER WHERE TEACHER.PULPIT = ISNULL(@P,TEACHER.PULPIT));
    RETURN @RC;
END;
GO
SELECT PULPIT, dbo.FCTEACHER(PULPIT) [AMOUNT OF TEACHERS] FROM TEACHER;
SELECT dbo.FCTEACHER(NULL);

--6
GO
   CREATE FUNCTION FACULTY_REPORT (@c int)
RETURNS @fr TABLE
(
    [Факультет] varchar(50),
    [Количество кафедр] int,
    [Количество групп] int,
    [Количество студентов] int,
    [Количество специальностей] int
)
AS
BEGIN
    DECLARE cc CURSOR STATIC FOR
        SELECT FACULTY FROM FACULTY
        WHERE dbo.COUNT_STUDENTS(FACULTY, default) > @c;

    DECLARE @f varchar(30);

    OPEN cc;
    FETCH cc INTO @f;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        DECLARE @numPulpit int, @numGroups int, @numStudents int, @numProfessions int;

        SELECT @numPulpit = COUNT(PULPIT) FROM PULPIT WHERE FACULTY = @f;
        SELECT @numGroups = COUNT(IDGROUP) FROM GROUPS WHERE FACULTY = @f;
        SELECT @numStudents = dbo.COUNT_STUDENTS(@f, default);
        SELECT @numProfessions = COUNT(PROFESSION) FROM PROFESSION WHERE FACULTY = @f;

        INSERT INTO @fr VALUES (@f, @numPulpit, @numGroups, @numStudents, @numProfessions);
        FETCH cc INTO @f;
    END;

    CLOSE cc;
    DEALLOCATE cc;

    RETURN ;
END;
GO
-- Вызов функции FACULTY_REPORT
SELECT *
FROM dbo.FACULTY_REPORT(4);
drop function FACULTY_REPORT


create function SIX_PULPITS(@f varchar(20)) returns int
as begin declare @rc int = 0;
set @rc = (select count(PULPIT) from PULPIT where PULPIT.FACULTY = @f);
return @rc; 
end;
go
create function SIX_GROUPS(@f varchar(20)) returns int
as begin declare @rc int = 0;
set @rc = (select count(GROUPS.FACULTY) from GROUPS where GROUPS.FACULTY = @f);
return @rc; 
end;
go
create function SIX_PROF(@f varchar(20)) returns int
as begin declare @rc int = 0;
set @rc = (select count(PROFESSION) from PROFESSION where FACULTY = @f );
return @rc; 
end;
go

 create function FACULTY_REPORT(@c int)
 returns @fr table
                      ( [Факультет] varchar(50), [Количество кафедр] int, [Количество групп]  int, 
                                                                  [Количество студентов] int, [Количество специальностей] int )

 as begin 
                 declare cc CURSOR static for 
        select FACULTY from FACULTY 
                                                    where dbo.COUNT_STUDENTS(FACULTY, default) > @c; 
        declare @f varchar(30);
        open cc;  
                 fetch cc into @f;
        while @@fetch_status = 0
        begin
             insert @fr values( @f, dbo.SIX_PULPITS(@f),
             dbo.SIX_GROUPS(@f),   dbo.COUNT_STUDENTS(@f, default),
               dbo.SIX_PROF(@f)); 
             fetch cc into @f;  
        end;   
                 return; 
 end;
go

select * from FACULTY_REPORT(1)
go














--15
--1
CREATE TABLE TR_AUDIT
(
    ID INT IDENTITY,
    STMT VARCHAR(20),
    CHECK(STMT IN ('INS','DEL','UPD')),
    TRNAME VARCHAR (50),
    CC VARCHAR (300)
);
GO
CREATE TRIGGER TR_TEACHER_INS 
                            ON TEACHER AFTER INSERT 
AS 
DECLARE @A1 VARCHAR(30), @A2 VARCHAR(30), @A3 VARCHAR(3), @A4 VARCHAR(15), @IN VARCHAR(300);
PRINT 'MISTAKE OF INSERT';
SET @A1=(SELECT[TEACHER] FROM INSERTED)
SET @A2=(SELECT[TEACHER_NAME] FROM INSERTED)
SET @A3=(SELECT[GENDER] FROM INSERTED)
SET @A4=(SELECT[PULPIT] FROM INSERTED)
SET @IN=@A1+''+@A2+''+@A3+''+@A4;
INSERT INTO TR_AUDIT (STMT,TRNAME,CC) VALUES ('INS','TR_TEACHER',@IN);
RETURN;
GO
insert into  TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT)
                   values('YYY','XX','m','ISiT');
SELECT * FROM TR_AUDIT;
--2
GO
CREATE TRIGGER TR_TEACHER_DEL
                            ON TEACHER AFTER DELETE
AS 
DECLARE @A1 VARCHAR(30), @A2 VARCHAR(30), @A3 VARCHAR(3), @A4 VARCHAR(15), @IN VARCHAR(300);
PRINT 'MISTAKE OF DELETE';
SET @A1=(SELECT[TEACHER] FROM DELETED)
SET @A2=(SELECT[TEACHER_NAME] FROM DELETED)
SET @A3=(SELECT[GENDER] FROM DELETED)
SET @A4=(SELECT[PULPIT] FROM DELETED)
SET @IN=@A1+''+@A2+''+@A3+''+@A4;
INSERT INTO TR_AUDIT (STMT,TRNAME,CC) VALUES ('DEL','TR_TEACHER',@IN);
RETURN;
GO
DELETE FROM TEACHER WHERE TEACHER = 'YY';
SELECT * FROM TR_AUDIT;

--3
GO
CREATE TRIGGER TR_TEACHER_UPD
ON TEACHER
AFTER UPDATE
AS 
BEGIN
    DECLARE @A1 VARCHAR(30), @A2 VARCHAR(30), @A3 VARCHAR(3), @A4 VARCHAR(15), @IN VARCHAR(300);
    PRINT 'MISTAKE OF UPDATE';
    SET @A1 = (SELECT TEACHER FROM inserted);
    SET @A2 = (SELECT TEACHER_NAME FROM inserted);
    SET @A3 = (SELECT GENDER FROM inserted);
    SET @A4 = (SELECT PULPIT FROM inserted);
    SET @IN = @A1 + ' ' + @A2 + ' ' + @A3 + ' ' + @A4;
    SET @A1=(SELECT[TEACHER] FROM DELETED)
    SET @A2=(SELECT[TEACHER_NAME] FROM DELETED)
    SET @A3=(SELECT[GENDER] FROM DELETED)
    SET @A4=(SELECT[PULPIT] FROM DELETED)
    SET @IN=@A1+''+@A2+''+@A3+''+@A4;
    INSERT INTO TR_AUDIT (STMT, TRNAME, CC) VALUES ('UPD', 'TR_TEACHER_UPD', @IN);
END;
GO
UPDATE TEACHER SET TEACHER_NAME = 'New Name' WHERE TEACHER = 'YY';
SELECT * FROM TR_AUDIT;

--4
GO
CREATE TRIGGER TR_TEACHER      
                        ON TEACHER AFTER INSERT,DELETE,UPDATE
AS 
DECLARE @A1 VARCHAR(30), @A2 VARCHAR(30), @A3 VARCHAR(3), @A4 VARCHAR(15), @IN VARCHAR(300);
DECLARE @ins INT = (SELECT COUNT(*) FROM INSERTED),
        @del INT = (SELECT COUNT(*) FROM DELETED);
if  @ins > 0 and  @del = 0  
begin 
     print 'Событие: INSERT';
     SET @A1=(SELECT[TEACHER] FROM INSERTED)
     SET @A2=(SELECT[TEACHER_NAME] FROM INSERTED)
     SET @A3=(SELECT[GENDER] FROM INSERTED)
     SET @A4=(SELECT[PULPIT] FROM INSERTED)
     SET @IN=@A1+''+@A2+''+@A3+''+@A4;
     INSERT INTO TR_AUDIT (STMT,TRNAME,CC) VALUES ('INS','TR_TEACHER',@IN);
end; 
else		  	 
if @ins = 0 and  @del > 0  
begin 
 print 'Событие: DELETE';
    SET @A1=(SELECT[TEACHER] FROM DELETED)
    SET @A2=(SELECT[TEACHER_NAME] FROM DELETED)
    SET @A3=(SELECT[GENDER] FROM DELETED)
    SET @A4=(SELECT[PULPIT] FROM DELETED)
    SET @IN=@A1+''+@A2+''+@A3+''+@A4;
    INSERT INTO TR_AUDIT (STMT,TRNAME,CC) VALUES ('DEL','TR_TEACHER',@IN);
end; 
else	  
if @ins > 0 and  @del > 0  
begin 
    print 'Событие: UPDATE'; 
    SET @A1=(SELECT[TEACHER] FROM INSERTED)
    SET @A2=(SELECT[TEACHER_NAME] FROM INSERTED)
    SET @A3=(SELECT[GENDER] FROM INSERTED)
    SET @A4=(SELECT[PULPIT] FROM INSERTED)
    SET @IN=@A1+''+@A2+''+@A3+''+@A4;
    SET @A1=(SELECT[TEACHER] FROM DELETED)
    SET @A2=(SELECT[TEACHER_NAME] FROM DELETED)
    SET @A3=(SELECT[GENDER] FROM DELETED)
    SET @A4=(SELECT[PULPIT] FROM DELETED)
    SET @IN=@A1+''+@A2+''+@A3+''+@A4;
    INSERT INTO TR_AUDIT (STMT,TRNAME,CC) VALUES ('UPD','TR_TEACHER',@IN);
end;  
return;  
GO
insert into  TEACHER (TEACHER, TEACHER_NAME, GENDER, PULPIT)
                   values('Z','XX','f','ISiT');
DELETE FROM TEACHER WHERE TEACHER = 'Z';
UPDATE TEACHER SET TEACHER_NAME = 'New Name' WHERE TEACHER = 'Z';
--5
UPDATE TEACHER SET PULPIT = 'ZZZ' WHERE TEACHER = 'ARS';
--6
GO CREATE TRIGGER TR_TEACHER_DEL1 ON TEACHER AFTER DELETE AS PRINT 'TR_TEACHER_DEL1';RETURN; GO
GO CREATE TRIGGER TR_TEACHER_DEL2 ON TEACHER AFTER DELETE AS PRINT 'TR_TEACHER_DEL2';RETURN; GO
GO CREATE TRIGGER TR_TEACHER_DEL3 ON TEACHER AFTER DELETE AS PRINT 'TR_TEACHER_DEL3';RETURN; GO

SELECT T.NAME,E.TYPE_DESC FROM SYS.TRIGGERS T JOIN SYS.trigger_events E
ON T.object_id=E.object_id WHERE OBJECT_NAME(T.PARENT_ID)='TEACHER' AND E.TYPE_DESC='DELETE';
exec  SP_SETTRIGGERORDER @triggername = 'TR_TEACHER_DEL3', 
	                        @order = 'First', @stmttype = 'DELETE';

exec  SP_SETTRIGGERORDER @triggername = 'TR_TEACHER_DEL2', 
	                        @order = 'Last', @stmttype = 'DELETE';
--7
GO 
CREATE TRIGGER TR_TEACH ON TEACHER AFTER INSERT,DELETE,UPDATE
AS 
DECLARE @C INT = (SELECT COUNT(TEACHER) FROM TEACHER );
IF (@C>22)
BEGIN 
    RAISERROR('AMOUNT OF TEACHER >22',10,1);
    ROLLBACK;
END;
RETURN;
GO
INSERT INTO TEACHER VALUES ('Z','Z','f','ISiT');
drop trigger TR_TEACH
--8
GO
CREATE TRIGGER FAC_INSTEADOF ON FACULTY INSTEAD OF DELETE 
AS RAISERROR(N'YOU CANT NOT DELETE',10,1 );
RETURN;
GO
DELETE FROM FACULTY WHERE FACULTY='HTiT';

DROP TRIGGER TR_TEACHER_INS;
DROP TRIGGER TR_TEACHER_DEL;
DROP TRIGGER TR_TEACHER_UPD;
DROP TRIGGER TR_TEACHER_DEL1;
DROP TRIGGER TR_TEACHER_DEL2;
DROP TRIGGER TR_TEACHER_DEL3;
--9
GO
 CREATE TRIGGER DDL_PRODAJI
ON DATABASE
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
BEGIN
    DECLARE @t VARCHAR(50) = EVENTDATA().value('(/EVENT_INSTANCE/EventType)[1]', 'varchar(50)');
    DECLARE @t1 VARCHAR(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectName)[1]', 'varchar(50)');
    DECLARE @t2 VARCHAR(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectType)[1]', 'varchar(50)');
    IF @t1 = 'TEACHER'
    BEGIN
        PRINT 'Тип события: ' + @t;
        PRINT 'Имя объекта: ' + @t1;
        PRINT 'Тип объекта: ' + @t2;
        RAISERROR(N'Операции с таблицей TEACHER запрещены', 16, 1);
        ROLLBACK;
    END;
END;
GO
alter table TEACHER Drop Column  GENDER;