-- if (min_trust_score == null) min_trust_score = 80; 
-- if (min_trust_score < 0) min_trust_score = 0; // chặn âm}
-- if (min_trust_score > 100)    min_trust_score = 100; // chặn vượt max
select driver_name from Drivers WHERE status = 'AVAILABLE'
  AND trust_score >= min_trust_score
ORDER BY distance_km ASC, trust_score DESC;