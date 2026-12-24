CREATE TABLE IF NOT EXISTS leases(sid TEXT REFERENCES scripts ON DELETE CASCADE, player TEXT, session TEXT, job TEXT, revision INTEGER, expires INTEGER, PRIMARY KEY(sid,player));
