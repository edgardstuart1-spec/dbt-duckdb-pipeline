SELECT
    job_location,
    COUNT(*) AS postings
fROM {{ ref('job_postings') }}
GROUP BY job_location
ORDER BY postings DESC
LIMIT 10