CREATE DATABASE ProjekBasisData;

USE ProjekBasisData;

CREATE TABLE Major (
    Major_id   VARCHAR(10)   PRIMARY KEY,
    Major_name     VARCHAR(100)  NOT NULL
);

CREATE TABLE Student (
    Student_id   VARCHAR(10) PRIMARY KEY,
    Major_id     VARCHAR(10) NOT NULL,
    Age          INT,
    GPA_Baseline FLOAT(4),
    GPA_Post_AI  FLOAT(4),
    FOREIGN KEY (Major_id) REFERENCES Major(Major_id)
);

CREATE TABLE GPA_Record (
    Record_id    VARCHAR(10)       PRIMARY KEY,
    Student_id   VARCHAR(10),
    GPA_Baseline FLOAT(4),
    GPA_Post_AI  FLOAT(4)
);

CREATE TABLE Ethics_Concern (
    Concern_id   VARCHAR(10)        PRIMARY KEY,
    Student_id   VARCHAR(10),
    AI_Ethics_Concern VARCHAR(10),
    CHECK (AI_Ethics_Concern IN ('Low','Medium','High')),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id)
);

CREATE TABLE AI_Tool (
    Tool_id   VARCHAR(10)  PRIMARY KEY,
    Tool_name VARCHAR(100) NOT NULL
);

CREATE TABLE Usage_Case (
    Case_id   VARCHAR(10)  PRIMARY KEY,
    Case_name VARCHAR(100) NOT NULL
);

CREATE TABLE AI_Usage_Log (
    Log_id                  VARCHAR(10)  PRIMARY KEY,
    Student_id              VARCHAR(10)  NOT NULL,
    Tool_id                 VARCHAR(10)  NOT NULL,
    Case_id                 VARCHAR(10)  NOT NULL,
    Task_Frequency_Daily    INT,
    Time_Saved_Hours_Weekly FLOAT(4),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Tool_id)    REFERENCES AI_Tool(Tool_id),
    FOREIGN KEY (Case_id)    REFERENCES Usage_Case(Case_id)
    );

CREATE TABLE Student_Tool (
    Student_id VARCHAR(10) NOT NULL,
    Tool_id    VARCHAR(10) NOT NULL,
    PRIMARY KEY (Student_id, Tool_id),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Tool_id) REFERENCES AI_Tool(Tool_id)
);

CREATE TABLE Tool_Case (
    Tool_id VARCHAR(10)      NOT NULL,
    Case_id VARCHAR(10)      NOT NULL,
    PRIMARY KEY (Tool_id, Case_id),
    FOREIGN KEY (Tool_id) REFERENCES AI_Tool(Tool_id),
    FOREIGN KEY (Case_id) REFERENCES Usage_Case(Case_id)
);