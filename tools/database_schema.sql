-- Schema only: no applicant records, vacancy data, or credentials.

CREATE TABLE IF NOT EXISTS "applicants" (
	"id"	INTEGER,
	"applicant_key"	TEXT NOT NULL,
	"name"	TEXT,
	"email"	TEXT,
	"selected_vac_name"	TEXT,
	"selected_vac_details"	TEXT,
	"start"	TEXT,
	"end"	TEXT,
	"success"	INTEGER DEFAULT 0,
	"last_page"	INTEGER,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "chief_report" (
	"id"	INTEGER,
	"applicant_id"	INTEGER NOT NULL,
	"content"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id"),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "error_logs" (
	"id"	INTEGER,
	"applicant_id"	INTEGER,
	"applicant_ip"	TEXT,
	"error_page"	TEXT,
	"error_class"	TEXT,
	"error_function"	TEXT,
	"error_type"	TEXT,
	"error_message"	TEXT,
	"file_name"	TEXT,
	"line_number"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "final_report" (
	"id"	INTEGER,
	"applicant_id"	INTEGER NOT NULL,
	"content"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id"),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "first_analysis" (
	"id"	INTEGER,
	"applicant_id"	INTEGER NOT NULL,
	"content"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id"),
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id")
);

CREATE TABLE IF NOT EXISTS "questions" (
	"id"	INTEGER,
	"applicant_id"	INTEGER NOT NULL,
	"content"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id"),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "questions_answers" (
	"id"	INTEGER,
	"applicant_id"	INTEGER NOT NULL,
	"content"	TEXT,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id"),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "resumes" (
	"id"	INTEGER,
	"applicant_id"	INTEGER,
	"content"	BLOB,
	"created_at"	TEXT DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("applicant_id") REFERENCES "applicants"("id"),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "vacancies" (
	"id"	INTEGER,
	"Vacancy_Name"	TEXT,
	"Vacancy_Requirements"	TEXT,
	"Vacancy_Requirements_Affect"	INTEGER,
	"Vacancy_Would_Be_Plus"	INTEGER,
	"Vacancy_Would_Be_Plus_Affect"	INTEGER,
	"date_created"	TEXT DEFAULT CURRENT_TIMESTAMP,
	"date_updated"	TEXT,
	PRIMARY KEY("id")
);
