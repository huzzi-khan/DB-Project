INSERT INTO Sector (name, description) VALUES
('Defense Industry', 'Military contractors and defense technology companies'),
('Financial Services', 'Banking, insurance, and financial institutions'),
('IT Services', 'Technology companies and service providers'),
('Healthcare', 'Medical facilities and pharmaceutical companies'),
('Energy', 'Oil, gas, and utilities sector');

INSERT INTO ThreatActor (name, actor_type, sophistication_level, origin_country, motivation, first_observed, last_activity, description) VALUES
('APT29', 'Nation-State', 'Advanced', 'Russia', 'Espionage', '2014-01-15 10:00:00', '2024-11-05 14:30:00', 'Russian intelligence-linked group targeting government and diplomatic entities'),
('Lazarus Group', 'Nation-State', 'Advanced', 'North Korea', 'Financial Gain', '2009-03-20 08:00:00', '2024-10-28 16:45:00', 'North Korean state-sponsored group focused on financial theft and espionage'),
('FIN7', 'Criminal', 'Intermediate', 'Unknown', 'Financial Gain', '2015-08-10 12:00:00', '2024-09-15 11:20:00', 'Financially motivated cybercrime group targeting retail and hospitality'),
('Scattered Spider', 'Criminal', 'Intermediate', 'USA', 'Financial Gain', '2022-05-01 09:00:00', '2024-11-01 13:00:00', 'Social engineering specialists targeting cloud environments');

INSERT INTO Campaign (name, start_date, end_date, objective, status, confidence_level, description) VALUES
('SolarWinds Compromise', '2019-09-01 00:00:00', '2020-12-13 00:00:00', 'Supply chain attack for espionage', 'Completed', 'High', 'Massive supply chain compromise affecting thousands of organizations'),
('WannaCry Outbreak', '2017-05-12 00:00:00', '2017-05-15 00:00:00', 'Ransomware distribution for financial gain', 'Completed', 'High', 'Global ransomware attack exploiting EternalBlue'),
('Operation Dream Job', '2020-01-01 00:00:00', '2024-06-30 00:00:00', 'Espionage targeting defense contractors', 'Active', 'High', 'Social engineering campaign targeting aerospace and defense employees'),
('Carbanak Campaign', '2013-06-01 00:00:00', '2018-12-31 00:00:00', 'Financial theft from banks', 'Completed', 'Medium', 'Targeted attacks against financial institutions worldwide'),
('MGM Resorts Breach', '2023-09-10 00:00:00', '2023-09-17 00:00:00', 'Ransomware and data theft', 'Completed', 'High', 'Social engineering attack leading to major casino disruption'),
('Colonial Pipeline Attack', '2021-05-07 00:00:00', '2021-05-13 00:00:00', 'Ransomware for financial gain', 'Completed', 'High', 'Ransomware attack disrupting US fuel supply');

INSERT INTO AttackPattern (mitre_id, name, tactic, technique, description, detection_method) VALUES
('T1566.001', 'Spearphishing Attachment', 'Initial Access', 'Phishing', 'Adversaries send spearphishing emails with malicious attachments', 'Email filtering and attachment analysis'),
('T1078', 'Valid Accounts', 'Defense Evasion', 'Use Legitimate Credentials', 'Adversaries use stolen credentials to maintain access', 'Monitor login anomalies and privileged account usage'),
('T1059.001', 'PowerShell', 'Execution', 'Command and Scripting Interpreter', 'Adversaries use PowerShell for malicious script execution', 'PowerShell logging and script block monitoring'),
('T1027', 'Obfuscated Files or Information', 'Defense Evasion', 'Hide Artifacts', 'Adversaries obfuscate malware to evade detection', 'Behavioral analysis and deobfuscation tools'),
('T1486', 'Data Encrypted for Impact', 'Impact', 'Encrypt Data', 'Adversaries encrypt data to demand ransom', 'Monitor file system changes and encryption activities'),
('T1190', 'Exploit Public-Facing Application', 'Initial Access', 'Exploit Vulnerability', 'Adversaries exploit internet-facing applications', 'Vulnerability scanning and patch management'),
('T1021.001', 'Remote Desktop Protocol', 'Lateral Movement', 'Remote Services', 'Adversaries use RDP for lateral movement', 'Monitor RDP connections and authentication attempts'),
('T1204.002', 'Malicious File', 'Execution', 'User Execution', 'User opens malicious file leading to execution', 'User training and endpoint protection'),
('T1547.001', 'Registry Run Keys', 'Persistence', 'Boot or Logon Autostart', 'Adversaries establish persistence via registry modifications', 'Registry monitoring and baseline comparisons'),
('T1053.005', 'Scheduled Task', 'Execution', 'Scheduled Task/Job', 'Adversaries schedule tasks for execution', 'Task scheduler monitoring');

INSERT INTO Malware (name, malware_type, family, capabilities, first_seen, hash_md5, hash_sha256, description) VALUES
('Sunburst', 'Backdoor', 'SUNBURST', 'Command execution, data exfiltration, lateral movement', '2020-02-20 00:00:00', '32519b85c0b422e4656de6e6c41878e9', 'd0d626deb3f9484e649294a8dfa814c5568f846d5aa02d4cdad5d041a29d5600', 'Sophisticated backdoor distributed via SolarWinds Orion'),
('WannaCry', 'Ransomware', 'WannaCry', 'File encryption, network propagation via SMB', '2017-05-12 00:00:00', '84c82835a5d21bbcf75a61706d8ab549', '24d004a104d4d54034dbcffc2a4b19a11f39008a575aa614ea04703480b1022c', 'Ransomware worm exploiting EternalBlue vulnerability'),
('Cobalt Strike Beacon', 'Backdoor', 'Cobalt Strike', 'Command execution, credential harvesting, pivoting', '2012-01-01 00:00:00', 'a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6', '1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef', 'Commercial penetration testing tool frequently used by threat actors'),
('Mimikatz', 'Credential Dumper', 'Mimikatz', 'Credential extraction from memory', '2011-05-01 00:00:00', '7e2b8c4d9a1f3e6b5c8d0a2f4e7b9c1d', 'abcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890', 'Open-source tool for credential dumping'),
('TrickBot', 'Banking Trojan', 'TrickBot', 'Credential theft, network reconnaissance, malware delivery', '2016-09-01 00:00:00', '9f8e7d6c5b4a3e2d1c0b9a8f7e6d5c4b', 'fedcba0987654321fedcba0987654321fedcba0987654321fedcba0987654321', 'Modular banking trojan and malware distribution platform'),
('BlackCat', 'Ransomware', 'ALPHV', 'File encryption, data exfiltration, multi-platform support', '2021-11-01 00:00:00', '3a2b1c0d9e8f7a6b5c4d3e2f1a0b9c8d', '0987654321fedcba0987654321fedcba0987654321fedcba0987654321fedcba', 'Rust-based ransomware-as-a-service');

INSERT INTO Tool (name, tool_type, description, source) VALUES
('Cobalt Strike', 'Command and Control', 'Commercial adversary simulation software', 'HelpSystems'),
('Mimikatz', 'Credential Access', 'Credential dumping utility', 'Open Source'),
('BloodHound', 'Discovery', 'Active Directory reconnaissance tool', 'Open Source'),
('Metasploit', 'Exploitation Framework', 'Penetration testing framework', 'Rapid7'),
('PsExec', 'Lateral Movement', 'Windows utility for remote command execution', 'Microsoft Sysinternals'),
('PowerShell Empire', 'Post-Exploitation', 'PowerShell-based post-exploitation framework', 'Open Source'),
('Impacket', 'Network Tools', 'Collection of Python classes for network protocols', 'Open Source'),
('Rclone', 'Data Exfiltration', 'Cloud storage synchronization tool', 'Open Source');

INSERT INTO Vulnerability (cve_id, cvss_score, severity, affected_systems, patch_available, exploit_available, description, published_date) VALUES
('CVE-2017-0144', 9.3, 'Critical', 'Windows SMBv1', TRUE, TRUE, 'EternalBlue - Remote code execution in SMBv1', '2017-03-14 00:00:00'),
('CVE-2020-1472', 10.0, 'Critical', 'Windows Netlogon', TRUE, TRUE, 'Zerologon - Elevation of privilege in Netlogon', '2020-08-11 00:00:00'),
('CVE-2021-44228', 10.0, 'Critical', 'Apache Log4j 2.0-2.14.1', TRUE, TRUE, 'Log4Shell - Remote code execution in Log4j', '2021-12-10 00:00:00'),
('CVE-2023-23397', 9.8, 'Critical', 'Microsoft Outlook', TRUE, TRUE, 'Elevation of privilege in Outlook', '2023-03-14 00:00:00'),
('CVE-2019-0708', 9.8, 'Critical', 'Windows Remote Desktop Services', TRUE, TRUE, 'BlueKeep - Remote code execution in RDP', '2019-05-14 00:00:00'),
('CVE-2021-34527', 8.8, 'High', 'Windows Print Spooler', TRUE, TRUE, 'PrintNightmare - Remote code execution', '2021-07-01 00:00:00');

INSERT INTO Victim (organization_name, sector_id, country, industry, criticality_level, attack_date, impact_description) VALUES
('SolarWinds', 3, 'USA', 'Software', 'High', '2020-12-13 00:00:00', 'Supply chain compromise affecting thousands of customers'),
('NHS (National Health Service)', 4, 'UK', 'Healthcare', 'Critical', '2017-05-12 00:00:00', 'WannaCry ransomware disrupted healthcare services nationwide'),
('Lockheed Martin', 1, 'USA', 'Defense Contractor', 'Critical', '2020-06-15 00:00:00', 'Targeted espionage attempt on defense systems'),
('Bangladesh Bank', 2, 'Bangladesh', 'Banking', 'High', '2016-02-05 00:00:00', 'Theft of $81 million via SWIFT system compromise'),
('MGM Resorts', 2, 'USA', 'Hospitality', 'High', '2023-09-10 00:00:00', 'Ransomware attack causing operational shutdown'),
('Colonial Pipeline', 5, 'USA', 'Energy', 'Critical', '2021-05-07 00:00:00', 'Ransomware attack disrupting fuel supply to eastern US'),
('Equifax', 2, 'USA', 'Financial Services', 'Critical', '2017-07-29 00:00:00', 'Data breach exposing 147 million consumer records'),
('Target Corporation', 2, 'USA', 'Retail', 'High', '2013-12-19 00:00:00', 'Payment card breach affecting 40 million customers');

INSERT INTO IndicatorOfCompromise (ioc_type, ioc_value, first_seen, last_seen, confidence_level, description) VALUES
('Domain', 'avsvmcloud.com', '2020-02-20 00:00:00', '2020-12-13 00:00:00', 'High', 'Sunburst C2 domain'),
('IP Address', '13.59.205.66', '2020-03-15 00:00:00', '2020-12-10 00:00:00', 'High', 'Sunburst C2 infrastructure'),
('File Hash', '84c82835a5d21bbcf75a61706d8ab549', '2017-05-12 00:00:00', '2017-05-15 00:00:00', 'High', 'WannaCry ransomware MD5'),
('Domain', 'wowpixel.net', '2023-09-10 00:00:00', '2023-09-17 00:00:00', 'High', 'Scattered Spider phishing infrastructure'),
('Email', 'hr-department@jobposting-tech.com', '2020-01-15 00:00:00', '2024-06-30 00:00:00', 'Medium', 'Lazarus Group spearphishing email'),
('URL', 'http://malicious-update.com/payload.exe', '2021-03-01 00:00:00', '2021-05-01 00:00:00', 'Medium', 'Malware distribution URL'),
('IP Address', '185.220.101.23', '2023-01-10 00:00:00', '2024-10-15 00:00:00', 'High', 'Known C2 infrastructure for multiple campaigns');

INSERT INTO threatactor_launches_campaign (threatactor_id, campaign_id) VALUES
(1, 1),
(2, 2),
(2, 3),
(3, 4),
(4, 5),
(2, 6);

INSERT INTO campaign_uses_attackpattern (campaign_id, attackpattern_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 6),
(2, 5),
(3, 1),
(3, 8),
(4, 1),
(4, 2),
(4, 7),
(5, 2),
(5, 8),
(6, 5),
(6, 6);

INSERT INTO campaign_deploys_malware (campaign_id, malware_id) VALUES
(1, 1),
(1, 3),
(1, 4),
(2, 2),
(3, 3),
(4, 5),
(5, 6),
(6, 6);

INSERT INTO campaign_uses_tool (campaign_id, tool_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(3, 1),
(3, 2),
(4, 2),
(4, 5),
(5, 1),
(5, 8),
(6, 1);

INSERT INTO campaign_exploits_vulnerability (campaign_id, vulnerability_id) VALUES
(1, 2),
(2, 1),
(3, 4),
(6, 3);

INSERT INTO campaign_targets_victim (campaign_id, victim_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6);

INSERT INTO malware_indicates_ioc (malware_id, ioc_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 7),
(6, 4);

INSERT INTO threatactor_uses_tool (threatactor_id, tool_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 4),
(3, 2),
(3, 5),
(4, 1),
(4, 8);


Select current_user();