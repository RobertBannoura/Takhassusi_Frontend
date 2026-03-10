PRAGMA foreign_keys = ON;

CREATE TABLE universities (
    university_id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_name_en TEXT NOT NULL,
    university_name_ar TEXT NOT NULL,
    city_en TEXT,
    city_ar TEXT,
    official_website TEXT,
    description_en TEXT,
    description_ar TEXT,
    logo_path TEXT,
    contact_email TEXT,
    contact_phone TEXT,
    university_type TEXT CHECK (university_type IN ('public', 'private', 'government', 'community', 'technical', 'other')),
    founded_year INTEGER,
    student_count INTEGER,
    global_ranking INTEGER,
    local_ranking INTEGER,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE majors (
    major_id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL,
    faculty_name_en TEXT,
    faculty_name_ar TEXT,
    major_name_en TEXT NOT NULL,
    major_name_ar TEXT NOT NULL,
    degree_type TEXT CHECK (degree_type IN ('diploma', 'bachelor', 'higher_diploma', 'master', 'phd', 'other')),
    program_option_type TEXT NOT NULL CHECK (program_option_type IN ('major', 'minor', 'integrated_minor')),
    program_option_type_ar TEXT,
    duration_years REAL,
    total_hour_credits REAL,
    language_of_study TEXT CHECK (language_of_study IN ('arabic', 'english', 'both', 'other')),
    study_plan_link TEXT,
    major_description_en TEXT,
    major_description_ar TEXT,
    career_opportunities_en TEXT,
    career_opportunities_ar TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(university_id) ON DELETE CASCADE
);

CREATE TABLE major_cutoffs (
    cutoff_id INTEGER PRIMARY KEY AUTOINCREMENT,
    major_id INTEGER NOT NULL,
    tawjihi_stream_en TEXT,
    tawjihi_stream_ar TEXT,
    cutoff_average REAL CHECK (cutoff_average >= 0 AND cutoff_average <= 100),
    regular_credit_hour_price REAL CHECK (regular_credit_hour_price >= 0),
    first_semester_year1_tuition REAL CHECK (first_semester_year1_tuition >= 0),
    parallel_admission_cutoff REAL CHECK (parallel_admission_cutoff >= 0 AND parallel_admission_cutoff <= 100),
    parallel_credit_hour_price REAL CHECK (parallel_credit_hour_price >= 0),
    currency TEXT NOT NULL DEFAULT 'NIS' CHECK (currency IN ('NIS', 'USD', 'JOD')),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (major_id) REFERENCES majors(major_id) ON DELETE CASCADE
);

CREATE TABLE major_categories (
    major_category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    major_id INTEGER NOT NULL,
    category_en TEXT NOT NULL,
    category_ar TEXT NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (major_id) REFERENCES majors(major_id) ON DELETE CASCADE
);