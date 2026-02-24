-- Portugal Solidário Database Schema
-- Production-ready schema for the national volunteering platform

-- Users table with role-based access
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL CHECK (role IN ('volunteer', 'organization', 'blv', 'national_operator', 'council_admin', 'government')),
    email_verified BOOLEAN DEFAULT FALSE,
    gov_id VARCHAR(100) UNIQUE, -- Placeholder for future Chave Móvel Digital integration
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Volunteers table
CREATE TABLE volunteers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    district VARCHAR(100),
    municipality VARCHAR(100),
    birth_year INTEGER,
    employment_status VARCHAR(50) CHECK (employment_status IN ('active_worker', 'retired', 'student', 'unemployed')),
    company VARCHAR(255), -- For corporate volunteering
    skills TEXT,
    availability TEXT, -- JSON format for time slots
    preferred_causes TEXT[], -- Array of preferred volunteer causes
    emergency_availability BOOLEAN DEFAULT FALSE,
    willing_emergency_training BOOLEAN DEFAULT FALSE,
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    total_hours INTEGER DEFAULT 0,
    level VARCHAR(20) DEFAULT 'bronze' CHECK (level IN ('bronze', 'silver', 'gold', 'platinum')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Organizations table
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    legal_name VARCHAR(255) NOT NULL,
    vat_number VARCHAR(50) UNIQUE NOT NULL, -- NIPC in Portugal
    org_type VARCHAR(50) CHECK (org_type IN ('NGO', 'association', 'sports_club', 'foundation', 'cooperative', 'other')),
    address TEXT,
    contact_person VARCHAR(255),
    district VARCHAR(100),
    municipality VARCHAR(100),
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    description TEXT,
    website VARCHAR(255),
    is_certified BOOLEAN DEFAULT FALSE,
    certification_level INTEGER CHECK (certification_level IN (1, 2, 3)), -- OPV, Academy, BLV
    certification_expires DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Banco Local de Voluntariado (BLV) table
CREATE TABLE blvs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    municipality VARCHAR(100) NOT NULL,
    scope_description TEXT,
    contact_person VARCHAR(255),
    address TEXT,
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    is_certified BOOLEAN DEFAULT FALSE,
    certification_level INTEGER CHECK (certification_level IN (1, 2, 3)),
    certification_expires DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Volunteer programs (VOLUNTÁRIO FLEX and +PRÓXIMO)
CREATE TABLE volunteer_programs (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    target_group VARCHAR(50) CHECK (target_group IN ('active_workers', 'retirees', 'both')),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Volunteer-program relationships
CREATE TABLE volunteer_program_memberships (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    program_id INTEGER REFERENCES volunteer_programs(id) ON DELETE CASCADE,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(volunteer_id, program_id)
);

-- Opportunities table
CREATE TABLE opportunities (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    organization_id INTEGER REFERENCES organizations(id) ON DELETE CASCADE,
    blv_id INTEGER REFERENCES blvs(id) ON DELETE CASCADE, -- Optional BLV relationship
    creator_type VARCHAR(20) NOT NULL CHECK (creator_type IN ('organization', 'blv', 'national_operator')), -- Who created this opportunity
    location_type VARCHAR(20) NOT NULL CHECK (location_type IN ('on_site', 'remote', 'hybrid')),
    district VARCHAR(100),
    municipality VARCHAR(100),
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    opportunity_type VARCHAR(50) CHECK (opportunity_type IN ('micro_volunteering', 'regular', 'emergency', 'corporate', 'sports', 'digital', 'skills_based')),
    sdgs INTEGER[], -- Array of SDG numbers (1-17)
    required_skills TEXT[],
    required_training BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE,
    start_time TIME,
    end_time TIME,
    duration_minutes INTEGER,
    max_volunteers INTEGER,
    current_volunteers INTEGER DEFAULT 0,
    is_emergency BOOLEAN DEFAULT FALSE,
    emergency_radius_km DECIMAL(5, 2),
    status VARCHAR(20) DEFAULT 'open' CHECK (status IN ('draft', 'open', 'in_progress', 'completed', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Applications table (when volunteers sign up for opportunities)
CREATE TABLE applications (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    opportunity_id INTEGER REFERENCES opportunities(id) ON DELETE CASCADE,
    application_status VARCHAR(20) DEFAULT 'pending' CHECK (application_status IN ('pending', 'approved', 'rejected', 'withdrawn', 'attended')),
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_at TIMESTAMP,
    approved_by INTEGER REFERENCES users(id), -- Organization admin who approved
    UNIQUE(volunteer_id, opportunity_id)
);

-- Attendances table (actual participation records)
CREATE TABLE attendances (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    opportunity_id INTEGER REFERENCES opportunities(id) ON DELETE CASCADE,
    hours_declared DECIMAL(4, 2), -- Hours claimed by volunteer
    hours_validated DECIMAL(4, 2), -- Hours confirmed by organizer
    validated_by INTEGER REFERENCES users(id), -- Organization admin who validated
    validated_at TIMESTAMP,
    is_self_declared BOOLEAN DEFAULT FALSE,
    attendance_date DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Training modules
CREATE TABLE training_modules (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    duration_minutes INTEGER,
    is_mandatory BOOLEAN DEFAULT FALSE,
    sdg_related INTEGER[], -- Related SDGs
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Volunteer training completions
CREATE TABLE volunteer_trainings (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    training_module_id INTEGER REFERENCES training_modules(id) ON DELETE CASCADE,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    certificate_url VARCHAR(500),
    UNIQUE(volunteer_id, training_module_id)
);

-- Certifications table
CREATE TABLE certifications (
    id SERIAL PRIMARY KEY,
    entity_type VARCHAR(20) NOT NULL CHECK (entity_type IN ('organization', 'blv')),
    entity_id INTEGER NOT NULL, -- Could be organization.id or blv.id
    certification_level INTEGER CHECK (certification_level IN (1, 2, 3)),
    application_date DATE,
    evaluation_date DATE,
    evaluator_user_id INTEGER REFERENCES users(id),
    decision VARCHAR(20) CHECK (decision IN ('approved', 'rejected', 'pending')),
    decision_notes TEXT,
    certificate_url VARCHAR(500),
    valid_from DATE,
    valid_until DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- National Council members
CREATE TABLE council_members (
    id SERIAL PRIMARY KEY,
    institution VARCHAR(255) NOT NULL,
    member_name VARCHAR(255) NOT NULL,
    role_type VARCHAR(50) NOT NULL CHECK (role_type IN ('state', 'operator', 'civil_society', 'municipality', 'business', 'academia', 'blv')),
    member_type VARCHAR(20) NOT NULL CHECK (member_type IN ('permanent', 'rotating')),
    mandate_start DATE,
    mandate_end DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Council meetings
CREATE TABLE council_meetings (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    meeting_date DATE,
    location VARCHAR(255),
    agenda_url VARCHAR(500),
    minutes_url VARCHAR(500),
    decisions TEXT[],
    attendees INTEGER[], -- Array of council_member.id values
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Annual Reports
CREATE TABLE annual_reports (
    id SERIAL PRIMARY KEY,
    year INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    executive_summary TEXT,
    kpis JSONB, -- Key performance indicators as JSON
    sdg_contributions JSONB, -- SDG contributions as JSON
    regional_distribution JSONB, -- Distribution by district/municipality
    volunteer_types JSONB, -- Breakdown by volunteer type
    published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(year)
);

-- International Year of Volunteering 2026 events
CREATE TABLE iyc_events (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    event_type VARCHAR(50) CHECK (event_type IN ('launch', 'technical_meeting', 'roadshow', 'gala', 'workshop', 'conference')),
    description TEXT,
    event_date DATE,
    location VARCHAR(255),
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    capacity INTEGER,
    registered_count INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'planned' CHECK (status IN ('planned', 'confirmed', 'completed', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Event registrations
CREATE TABLE iyc_event_registrations (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    event_id INTEGER REFERENCES iyc_events(id) ON DELETE CASCADE,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    attended BOOLEAN DEFAULT FALSE,
    UNIQUE(volunteer_id, event_id)
);

-- Project fund applications (for 300k€ fund)
CREATE TABLE project_applications (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    sdg_alignment INTEGER[], -- Array of SDG numbers
    requested_amount DECIMAL(10, 2) CHECK (requested_amount > 0),
    proposed_duration_months INTEGER,
    start_date DATE,
    status VARCHAR(20) DEFAULT 'submitted' CHECK (status IN ('submitted', 'under_review', 'approved', 'rejected')),
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_at TIMESTAMP,
    reviewer_user_id INTEGER REFERENCES users(id),
    review_notes TEXT
);

-- Notification templates
CREATE TABLE notification_templates (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    subject VARCHAR(255),
    body TEXT,
    type VARCHAR(50) CHECK (type IN ('email', 'sms', 'push', 'in_app')),
    trigger_event VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Volunteer cards (digital cards with QR codes)
CREATE TABLE volunteer_cards (
    id SERIAL PRIMARY KEY,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    card_number VARCHAR(50) UNIQUE NOT NULL, -- Unique identifier for the card
    qr_code_data TEXT, -- QR code content
    issue_date DATE DEFAULT CURRENT_DATE,
    expiry_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Emergency alerts
CREATE TABLE emergency_alerts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    location VARCHAR(255),
    lat DECIMAL(10, 8),
    lng DECIMAL(11, 8),
    radius_km DECIMAL(5, 2),
    required_volunteers INTEGER,
    required_training_module_id INTEGER REFERENCES training_modules(id),
    created_by INTEGER REFERENCES users(id),
    alert_sent_at TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'completed', 'cancelled')),
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Emergency alert recipients
CREATE TABLE emergency_alert_recipients (
    id SERIAL PRIMARY KEY,
    alert_id INTEGER REFERENCES emergency_alerts(id) ON DELETE CASCADE,
    volunteer_id INTEGER REFERENCES volunteers(id) ON DELETE CASCADE,
    notified_at TIMESTAMP,
    responded_at TIMESTAMP,
    response_status VARCHAR(20) CHECK (response_status IN ('accepted', 'declined', 'pending')),
    assigned_role VARCHAR(100),
    UNIQUE(alert_id, volunteer_id)
);

-- Triggers for updating timestamps
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_volunteers_updated_at BEFORE UPDATE ON volunteers FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_organizations_updated_at BEFORE UPDATE ON organizations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_blvs_updated_at BEFORE UPDATE ON blvs FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert initial volunteer programs
INSERT INTO volunteer_programs (name, slug, description, target_group) VALUES
('VOLUNTÁRIO FLEX', 'voluntario-flex', 'Programa para trabalhadores ativos que desejam contribuir com ações de voluntariado flexíveis', 'active_workers'),
('+PRÓXIMO', 'mais-proximo', 'Programa para pessoas reformadas que desejam estar mais próximas das comunidades', 'retirees');

-- Insert basic training modules
INSERT INTO training_modules (title, description, duration_minutes, is_mandatory) VALUES
('Formação Básica em Voluntariado', 'Formação introdutória sobre os princípios do voluntariado', 120, TRUE),
('Formação em Emergência', 'Formação específica para resposta a situações de emergência', 180, FALSE),
('Formação Avançada em Gestão de Projetos Sociais', 'Formação para voluntários que pretendem liderar projetos sociais', 360, FALSE);

-- Create indexes for better performance
CREATE INDEX idx_opportunities_district ON opportunities(district);
CREATE INDEX idx_opportunities_municipality ON opportunities(municipality);
CREATE INDEX idx_opportunities_type ON opportunities(opportunity_type);
CREATE INDEX idx_opportunities_sdgs ON opportunities USING GIN(sdgs);
CREATE INDEX idx_opportunities_dates ON opportunities(start_date, end_date);
CREATE INDEX idx_volunteers_district ON volunteers(district);
CREATE INDEX idx_volunteers_municipality ON volunteers(municipality);
CREATE INDEX idx_volunteers_programs ON volunteer_program_memberships(program_id);
CREATE INDEX idx_attendances_volunteer ON attendances(volunteer_id);
CREATE INDEX idx_attendances_opportunity ON attendances(opportunity_id);
CREATE INDEX idx_applications_volunteer ON applications(volunteer_id);
CREATE INDEX idx_applications_opportunity ON applications(opportunity_id);