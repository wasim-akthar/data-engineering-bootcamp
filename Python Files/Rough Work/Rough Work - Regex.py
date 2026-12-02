# ==============================================================================
# ROUGH WORK: REGULAR EXPRESSIONS (REGEX) PRACTICE DRILLS
# ==============================================================================

import re

# 1. BASIC SEARCH & MATCH DRILLS
text = "The quick brown fox jumps over 42 lazy dogs at 10:30 AM."

print("--- 1. BASIC SEARCH & MATCH ---")
match_fox = re.search(r"fox", text)
print("Search for 'fox':", match_fox.group() if match_fox else "Not found")

# Match checks only at beginning:
print("Match at start for 'The':", bool(re.match(r"The", text))) # True
print("Match at start for 'fox':", bool(re.match(r"fox", text))) # False


# 2. EXTRACTING NUMBERS AND WORDS
print("\n--- 2. CHARACTER CLASSES ---")
numbers = re.findall(r"\d+", text)
words = re.findall(r"[a-zA-Z]+", text)  
print("Extracted numbers:", numbers)
print("Total words count:", len(words))


# 3. PHONE NUMBER & EMAIL EXTRACTOR DRILL
print("\n--- 3. EMAIL & PHONE EXTRACTION ---")
raw_contacts = """
Contact Wasim at wasim.akthar@bootcamp.com or call +91-9876543210.
Secondary: contact_support@data-engg.org or hotline (080) 41234567.
Invalid test: bad_email@@domain..com or 12345.
"""

# Extract Emails:
email_pattern = r"[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+"
extracted_emails = re.findall(email_pattern, raw_contacts)
print("Extracted Emails:", extracted_emails)

# Extract 10-digit Indian mobile numbers (+91 optional):
phone_pattern = r"(?:\+91-)?\d{10}"
extracted_phones = re.findall(phone_pattern, raw_contacts)
print("Extracted Mobile Numbers:", extracted_phones)


# 4. SPLITTING BY MULTIPLE DELIMITERS
print("\n--- 4. MULTI-DELIMITER SPLIT ---")
dirty_csv_row = "101;Wasim Akthar,Senior Data Engineer | Bangalore\tKarnataka"
clean_columns = re.split(r"[;,|\t]\s*", dirty_csv_row)
print("Raw input :", dirty_csv_row)
print("Clean list:", clean_columns)


# 5. DATA CLEANSING & MASKING WITH re.sub
print("\n--- 5. TEXT REPLACEMENT & MASKING ---")
dirty_text = "Transaction of $5,000 processed on 2026/11/30. Card: 4532-1234-5678-9999"

# Mask all but last 4 digits of card:
masked_text = re.sub(r"\d{4}-\d{4}-\d{4}-(\d{4})", r"****-****-****-\1", dirty_text)
print("Masked card:", masked_text)

# Normalize multiple spaces to a single space:
messy_spacing = "Data    Engineering    Bootcamp    2026"
single_spaced = re.sub(r"\s+", " ", messy_spacing)
print("Cleaned spaces:", single_spaced)


# 6. GREEDY VS LAZY MATCHING
print("\n--- 6. GREEDY VS LAZY ---")
code_snippet = "SELECT * FROM orders WHERE status = 'COMPLETED' AND amount > '100';"

# Greedy: grabs everything between first and last quote
print("Greedy quote match:", re.findall(r"'.*'", code_snippet))

# Lazy: grabs each quoted literal individually
print("Lazy quote match  :", re.findall(r"'.*?'", code_snippet))


# 7. GROUP EXTRACTION (URL PARSER)
print("\n--- 7. URL PARSING WITH GROUPS ---")
url = "https://analytics.company.com:8080/reports/daily?date=2026-11-30"
url_pattern = re.compile(r"^(?P<protocol>https?)://(?P<host>[^:/]+)(?::(?P<port>\d+))?(?P<path>/[^\?]*)(?:\?(?P<query>.*))?$")

url_match = url_pattern.match(url)
if url_match:
    details = url_match.groupdict()
    for key, val in details.items():
        print(f"  {key.capitalize():<10}: {val}")
