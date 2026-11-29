
-- =====================================================
-- UNIVERSITY STUDENT PERFORMANCE ANALYTICS
-- PostgreSQL Database Schema
-- Author: Anthony Adungo
-- =====================================================

-- 1. Create students table

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    programme VARCHAR(100) NOT NULL,
    admission_year INTEGER NOT NULL,
    study_mode VARCHAR(20) NOT NULL,
    attendance_rate NUMERIC(5,2),
    average_score NUMERIC(5,2),
    fee_balance NUMERIC(12,2) DEFAULT 0,
    status VARCHAR(20) NOT NULL,

    CONSTRAINT chk_attendance
        CHECK (attendance_rate BETWEEN 0 AND 100),

    CONSTRAINT chk_average_score
        CHECK (average_score BETWEEN 0 AND 100),

    CONSTRAINT chk_study_mode
        CHECK (study_mode IN ('Full-time', 'Part-time')),

    CONSTRAINT chk_student_status
        CHECK (status IN ('Active', 'Withdrawn', 'Graduated'))
);


-- 2. Create academic results table

CREATE TABLE academic_results (
    result_id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    academic_year INTEGER NOT NULL,
    assessment_score NUMERIC(5,2),
    exam_score NUMERIC(5,2),
    final_grade NUMERIC(5,2),

    CONSTRAINT fk_result_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT chk_assessment_score
        CHECK (assessment_score BETWEEN 0 AND 100),

    CONSTRAINT chk_exam_score
        CHECK (exam_score BETWEEN 0 AND 100),

    CONSTRAINT chk_final_grade
        CHECK (final_grade BETWEEN 0 AND 100)
);


-- 3. Create enrolments table

CREATE TABLE enrolments (
    enrolment_id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    admission_year INTEGER NOT NULL,
    semester VARCHAR(20) NOT NULL,
    study_mode VARCHAR(20) NOT NULL,
    enrolment_status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_enrolment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT chk_enrolment_status
        CHECK (
            enrolment_status IN (
                'Enrolled',
                'Withdrawn',
                'Graduated'
            )
        )
);


-- 4. Create indexes to improve query performance

CREATE INDEX idx_students_programme
ON students(programme);

CREATE INDEX idx_results_student
ON academic_results(student_id);

CREATE INDEX idx_enrolments_student
ON enrolments(student_id);

CREATE INDEX idx_enrolments_year
ON enrolments(admission_year);


-- =====================================================
-- END OF DATABASE SCHEMA
-- =====================================================
