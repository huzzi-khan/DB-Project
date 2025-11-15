CREATE TABLE ThreatActor (
    threatactor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    actor_type VARCHAR(100),
    sophistication_level VARCHAR(50),
    origin_country VARCHAR(100),
    motivation VARCHAR(255),
    first_observed TIMESTAMP,
    last_activity TIMESTAMP,
    description TEXT
);

CREATE TABLE Campaign (
    campaign_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    objective TEXT,
    status VARCHAR(50),
    confidence_level VARCHAR(50),
    description TEXT
);

CREATE TABLE AttackPattern (
    attackpattern_id INT PRIMARY KEY AUTO_INCREMENT,
    mitre_id VARCHAR(50),
    name VARCHAR(255) NOT NULL,
    tactic VARCHAR(100),
    technique VARCHAR(100),
    description TEXT,
    detection_method TEXT
);

CREATE TABLE Malware (
    malware_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    malware_type VARCHAR(100),
    family VARCHAR(100),
    capabilities TEXT,
    first_seen TIMESTAMP,
    hash_md5 VARCHAR(32),
    hash_sha256 VARCHAR(64),
    description TEXT
);

CREATE TABLE Tool (
    tool_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    tool_type VARCHAR(100),
    description TEXT,
    source VARCHAR(255)
);

CREATE TABLE Vulnerability (
    vulnerability_id INT PRIMARY KEY AUTO_INCREMENT,
    cve_id VARCHAR(50),
    cvss_score DECIMAL(3,1),
    severity VARCHAR(50),
    affected_systems TEXT,
    patch_available BOOLEAN,
    exploit_available BOOLEAN,
    description TEXT,
    published_date TIMESTAMP
);

CREATE TABLE Sector (
    sector_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE Victim (
    victim_id INT PRIMARY KEY AUTO_INCREMENT,
    organization_name VARCHAR(255) NOT NULL,
    sector_id INT,
    country VARCHAR(100),
    industry VARCHAR(100),
    criticality_level VARCHAR(50),
    attack_date TIMESTAMP,
    impact_description TEXT,
    FOREIGN KEY (sector_id) REFERENCES Sector(sector_id) ON DELETE SET NULL
);

CREATE TABLE IndicatorOfCompromise (
    ioc_id INT PRIMARY KEY AUTO_INCREMENT,
    ioc_type VARCHAR(100),
    ioc_value TEXT NOT NULL,
    first_seen TIMESTAMP,
    last_seen TIMESTAMP,
    confidence_level VARCHAR(50),
    description TEXT
);

CREATE TABLE threatactor_launches_campaign (
    threatactor_id INT,
    campaign_id INT,
    PRIMARY KEY (threatactor_id, campaign_id),
    FOREIGN KEY (threatactor_id) REFERENCES ThreatActor(threatactor_id) ON DELETE CASCADE,
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE
);

CREATE TABLE campaign_uses_attackpattern (
    campaign_id INT,
    attackpattern_id INT,
    PRIMARY KEY (campaign_id, attackpattern_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    FOREIGN KEY (attackpattern_id) REFERENCES AttackPattern(attackpattern_id) ON DELETE CASCADE
);

CREATE TABLE campaign_deploys_malware (
    campaign_id INT,
    malware_id INT,
    PRIMARY KEY (campaign_id, malware_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    FOREIGN KEY (malware_id) REFERENCES Malware(malware_id) ON DELETE CASCADE
);

CREATE TABLE campaign_uses_tool (
    campaign_id INT,
    tool_id INT,
    PRIMARY KEY (campaign_id, tool_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    FOREIGN KEY (tool_id) REFERENCES Tool(tool_id) ON DELETE CASCADE
);

CREATE TABLE campaign_exploits_vulnerability (
    campaign_id INT,
    vulnerability_id INT,
    PRIMARY KEY (campaign_id, vulnerability_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    FOREIGN KEY (vulnerability_id) REFERENCES Vulnerability(vulnerability_id) ON DELETE CASCADE
);

CREATE TABLE campaign_targets_victim (
    campaign_id INT,
    victim_id INT,
    PRIMARY KEY (campaign_id, victim_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    FOREIGN KEY (victim_id) REFERENCES Victim(victim_id) ON DELETE CASCADE
);

CREATE TABLE malware_indicates_ioc (
    malware_id INT,
    ioc_id INT,
    PRIMARY KEY (malware_id, ioc_id),
    FOREIGN KEY (malware_id) REFERENCES Malware(malware_id) ON DELETE CASCADE,
    FOREIGN KEY (ioc_id) REFERENCES IndicatorOfCompromise(ioc_id) ON DELETE CASCADE
);

CREATE TABLE threatactor_uses_tool (
    threatactor_id INT,
    tool_id INT,
    PRIMARY KEY (threatactor_id, tool_id),
    FOREIGN KEY (threatactor_id) REFERENCES ThreatActor(threatactor_id) ON DELETE CASCADE,
    FOREIGN KEY (tool_id) REFERENCES Tool(tool_id) ON DELETE CASCADE
);
