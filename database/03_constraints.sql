-- PK, FK, UNIQUE, CHECK және DEFAULT 01 файлында.
CREATE INDEX idx_students_group_id ON students(group_id);
CREATE INDEX idx_enrollments_student_id ON enrollments(student_id);
CREATE INDEX idx_enrollments_course_id ON enrollments(course_id);
CREATE INDEX idx_payments_fee_id ON payments(fee_id);
CREATE INDEX idx_attendance_schedule_id ON attendance(schedule_id);
