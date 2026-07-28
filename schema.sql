DROP TABLE IF EXISTS pathways;

CREATE TABLE pathways (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    stage TEXT NOT NULL,          -- e.g., 'after_10th', 'after_12th_mpc', 'after_graduation'
    stream_name TEXT NOT NULL,    -- e.g., 'Science (MPC)', 'Diploma / Polytechnic'
    duration TEXT NOT NULL,       -- e.g., '2 Years', '3 Years'
    description TEXT NOT NULL,
    next_options TEXT NOT NULL,   -- Next steps after finishing this path
    careers TEXT NOT NULL         -- Top careers tied to this path
);

-- Paths after 10th Standard
INSERT INTO pathways (stage, stream_name, duration, description, next_options, careers) VALUES
('after_10th', 'Intermediate - MPC (Maths, Physics, Chem)', '2 Years', 'Focuses on core engineering and physical sciences foundation.', 'B.Tech/B.E, B.Sc Computer Science, NDA Entrance', 'Software Engineer, Data Scientist, Defense Officer'),
('after_10th', 'Intermediate - BiPC (Biology, Physics, Chem)', '2 Years', 'Ideal for students pursuing medical, healthcare, or life science fields.', 'MBBS, BDS, B.Pharm, Biotechnology, Nursing', 'Doctor, Pharmacist, Biotechnologist, Medical Researcher'),
('after_10th', 'Intermediate - MEC / CEC (Commerce & Arts)', '2 Years', 'Focuses on finance, business, accounting, economics, and humanities.', 'B.Com, BBA, CA Foundation, Law (CLAT), BA', 'Chartered Accountant, Financial Analyst, Lawyer, Business Analyst'),
('after_10th', 'Diploma / Polytechnic', '3 Years', 'Hands-on technical education with direct practical training.', 'Direct 2nd Year B.Tech Entry (Lateral Entry), Junior Engineer Jobs', 'Technician, Junior Engineer, Assistant Site Manager');

-- Paths after 12th Standard
INSERT INTO pathways (stage, stream_name, duration, description, next_options, careers) VALUES
('after_12th', 'Engineering (B.Tech / B.E)', '4 Years', 'Specializations in Computer Science, AI/ML, Electronics, Mechanical, or Civil.', 'M.Tech, MS Abroad, MBA, Campus Placement Jobs', 'Software Developer, AI Engineer, DevOps Engineer'),
('after_12th', 'Degree Programs (B.Sc / B.Com / BBA)', '3 Years', 'Focus on specialized academic fields or general business management.', 'M.Sc, MBA, Civil Services (UPSC), Banking Exams', 'Data Analyst, Bank PO, HR Executive, Marketing Specialist'),
('after_12th', 'Medical & Healthcare (MBBS / B.Pharm)', '4 - 5.5 Years', 'Professional qualifications for clinical practice and pharma research.', 'MD / MS Specialization, Clinical Practice, Healthcare Admin', 'Physician, Surgeon, Clinical Researcher');

-- Paths after Graduation
INSERT INTO pathways (stage, stream_name, duration, description, next_options, careers) VALUES
('after_grad', 'Post Graduation (M.Tech / M.Sc / MS)', '2 Years', 'In-depth specialization and research in your technical core.', 'Ph.D., R&D Corporate Labs, Higher Tech Roles', 'Research Scientist, Senior Specialist, University Lecturer'),
('after_grad', 'Business & Management (MBA)', '2 Years', 'Focuses on corporate leadership, finance, operations, and marketing.', 'Corporate Management Roles, Entrepreneurship', 'Product Manager, Management Consultant, Operations Lead');