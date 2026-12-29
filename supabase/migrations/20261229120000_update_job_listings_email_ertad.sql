-- Move job listing contact emails to ertad.family (soilplatform.org expires 2027-01-06)
-- The careers page builds its mailto: links from job_listings.application_email

ALTER TABLE job_listings
ALTER COLUMN application_email SET DEFAULT 'careers@ertad.family';

-- Update any existing records that still use the old email domain
UPDATE job_listings
SET application_email = REPLACE(application_email, '@soilplatform.org', '@ertad.family')
WHERE application_email LIKE '%@soilplatform.org';
