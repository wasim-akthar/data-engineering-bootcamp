# ==============================================================================
# CLASS NOTES: REGULAR EXPRESSIONS (REGEX) IN PYTHON
# Date: 30-11-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# 🌟 THE BIG PICTURE: WHY REGEX MATTERS IN DATA ENGINEERING
# ------------------------------------------------------------------------------
# In data engineering, real-world data rarely arrives in clean, structured tables.
# Massive streams of data arrive as:
# 1. Semi-structured & Unstructured text: Server access logs, IoT telemetry, clickstreams.
# 2. Dirty text fields: Free-form user inputs, unformatted phone numbers, messy addresses.
# 3. Security & Compliance (PII Masking): Redacting Credit Card numbers, SSNs, Passwords.
# 4. Data Extraction & Validation: Verifying UUIDs, Emails, IP addresses, ISO Timestamps.
#
# A Regular Expression (Regex) is a specialized mini-language built into Python via
# the built-in `re` module. It defines a search pattern to MATCH, LOCATE, EXTRACT,
# VALIDATE, or REPLACE text with extreme speed and surgical precision.


import re

# ==============================================================================
# 1. RAW STRINGS (r"...") VS REGULAR STRINGS
# ==============================================================================
# In standard Python strings, the backslash `\` is an escape character:
#   "\n" = newline, "\t" = tab.
# But in Regex, backslashes define character classes:
#   "\d" = digit, "\w" = word character, "\b" = word boundary.
#
# Without raw strings: you would have to write "\\\\d" or "\\\\b" to avoid escapes!
# With raw strings (`r"..."`): Python treats `\` literally without escaping.
# 👉 GOLDEN RULE: ALWAYS write regex patterns inside raw strings: `r"pattern"`.

print("=" * 70)
print("--- 1. RAW STRINGS VS ESCAPES ---")
print("=" * 70)

normal_str = "Line1\nLine2"
raw_str = r"Line1\nLine2"
print("Normal string (interprets \\n):")
print(normal_str)
print("Raw string (keeps \\n as literal text):", raw_str)


# ==============================================================================
# 2. CORE REGEX FUNCTIONS IN PYTHON (`re` MODULE)
# ==============================================================================
# Python's `re` module provides 7 fundamental functions:
#
# Function          | Purpose                                | Returns
# ----------------- | -------------------------------------- | ------------------------
# `re.search()`     | Scans ENTIRE string for FIRST match    | Match object or None
# `re.match()`      | Matches ONLY from the START of string  | Match object or None
# `re.fullmatch()`  | Matches the ENTIRE string from start   | Match object or None
#                   | to end (best for validation!)          |
# `re.findall()`    | Finds ALL matches in the string        | List of strings/tuples
# `re.finditer()`   | Finds ALL matches lazily (Memory Safe) | Iterator of Match objects
# `re.sub()`        | Search and REPLACE matching text       | New modified string
# `re.split()`      | Splits string by regex delimiter       | List of substrings

print("\n" + "=" * 70)
print("--- 2. CORE REGEX FUNCTIONS ---")
print("=" * 70)

sample_log = "ERROR 2026-11-30: Database timeout on node-42. Retrying node-42..."

# A. re.search() -> Finds first match anywhere
search_match = re.search(r"node-\d+", sample_log)
if search_match:
    print("re.search() found:", search_match.group()) # 'node-42'
    print("  Match Span (start, end index):", search_match.span())

# B. re.match() -> Only checks the beginning of the string!
match_start = re.match(r"ERROR", sample_log)
print("re.match() at start:", match_start.group() if match_start else "No match")

match_fail = re.match(r"node-\d+", sample_log)
print("re.match('node-\\d+') fails because it's not at the start:", match_fail) # None

# C. re.fullmatch() -> Exact validation from beginning to end
user_id_input = "USR-99881"
is_valid_id = bool(re.fullmatch(r"USR-\d{5}", user_id_input))
print(f"Is '{user_id_input}' a valid 5-digit user ID?:", is_valid_id) # True

bad_id = "USR-99881-EXTRA"
print(f"Is '{bad_id}' a valid 5-digit user ID?:", bool(re.fullmatch(r"USR-\d{5}", bad_id))) # False

# D. re.findall() -> Returns all matching occurrences as a list
all_nodes = re.findall(r"node-\d+", sample_log)
print("re.findall() returned:", all_nodes) # ['node-42', 'node-42']

# E. re.finditer() -> Memory-efficient lazy iterator (Crucial for multi-GB log files!)
print("re.finditer() stream:")
for m in re.finditer(r"node-\d+", sample_log):
    print(f"  Found '{m.group()}' at index {m.start()} to {m.end()}")

# F. re.sub() -> Cleansing / Masking text
sanitized_log = re.sub(r"node-\d+", "NODE-REDACTED", sample_log)
print("re.sub() output :", sanitized_log)

# G. re.split() -> Split by complex delimiters (commas, semicolons, and spaces)
csv_line = "Wasim,Akthar ; Bangalore | Data Engineer"
split_tokens = re.split(r"[,;|]\s*", csv_line)
print("re.split() tokens:", split_tokens)


# ==============================================================================
# 3. METACHARACTERS & CHARACTER CLASSES
# ==============================================================================
# Metacharacters are the building blocks of regex:
#
# Symbol | Meaning
# ------ | ---------------------------------------------------------------------
# `.`    | Any single character EXCEPT newline (`\n`)
# `^`    | Start of string (or start of line in multiline mode)
# `$`    | End of string (or end of line in multiline mode)
# `*`    | 0 or more occurrences (greedy)
# `+`    | 1 or more occurrences (greedy)
# `?`    | 0 or 1 occurrence (optional)
# `{n}`  | Exactly n occurrences
# `{n,}` | n or more occurrences
# `{n,m}`| Between n and m occurrences
# `[]`   | Character set: matches ANY ONE character inside the brackets
# `[^ ]` | Negated character set: matches ANY character NOT inside brackets
# `|`    | Alternation (OR condition)
# `()`   | Grouping and capturing
#
# Special Escape Sequences (Shortcuts):
# Sequence | Meaning                                | Negated Version
# -------- | -------------------------------------- | -------------------------
# `\d`     | Any digit [0-9]                        | `\D` = Non-digit [^0-9]
# `\w`     | Word character [a-zA-Z0-9_]            | `\W` = Non-word character
# `\s`     | Whitespace character (space, tab, \n)  | `\S` = Non-whitespace
# `\b`     | Word boundary (edge of a word)         | `\B` = Non-word boundary

print("\n" + "=" * 70)
print("--- 3. CHARACTER CLASSES & SPECIAL SEQUENCES ---")
print("=" * 70)

text_data = "Order #9841 shipped on 2026-11-20 via FedEx. Cost: $450.99. Contact: support@corp.org"

# Extract all numeric sequences:
digits_only = re.findall(r"\d+", text_data)
print("All digits (\\d+):", digits_only) # ['9841', '2026', '11', '20', '450', '99']

# Word boundary example: \bcat\b matches "cat" but NOT "category" or "bobcat"
sentence = "The category of this cat is bobcat."
matched_words = re.findall(r"\bcat\b", sentence)
print("Word boundary match (\\bcat\\b):", matched_words) # ['cat']

# Custom character ranges:
hex_color_sample = "Valid colors: #FFF, #A3C112, #123456, Invalid: #GGGGGG"
valid_hex = re.findall(r"#[0-9a-fA-F]{3,6}\b", hex_color_sample)
print("Extracted Hex Colors:", valid_hex)


# ==============================================================================
# 4. GREEDY VS. NON-GREEDY (LAZY) MATCHING
# ==============================================================================
# By default, Python quantifiers (`*`, `+`, `{m,n}`) are GREEDY:
# -> They swallow as MUCH text as possible until the last possible match!
#
# Add a `?` after any quantifier to make it NON-GREEDY (LAZY):
# -> `*?`, `+?`, `{m,n}?` swallow as LITTLE text as possible!

print("\n" + "=" * 70)
print("--- 4. GREEDY VS LAZY MATCHING ---")
print("=" * 70)

html_payload = "<div><h3>Batch 1</h3><p>Status: Success</p></div>"

# Greedy: Matches from the FIRST '<' to the LAST '>' on the line!
greedy_match = re.findall(r"<.*>", html_payload)
print("Greedy (<.*>) output:")
print(" ", greedy_match) # Entire string!

# Lazy: Matches from '<' to the VERY NEXT '>'!
lazy_match = re.findall(r"<.*?>", html_payload)
print("Lazy (<.*?>) output (Extracts tags individually):")
print(" ", lazy_match) # ['<div>', '<h3>', '</h3>', '<p>', '</p>', '</div>']


# ==============================================================================
# 5. CAPTURING GROUPS & NAMED GROUPS
# ==============================================================================
# Parentheses `()` serve two purposes:
# 1. Grouping operators (e.g. `(abc)+`).
# 2. Extracting specific sub-components into variables!
#
# Syntax:
#   `(...)`           -> Unnamed group (accessed via index 1, 2, ...)
#   `(?P<name>...)`   -> Named group (accessed via key name or `.groupdict()`)
#   `(?:...)`         -> Non-capturing group (groups without consuming memory)

print("\n" + "=" * 70)
print("--- 5. CAPTURING GROUPS & NAMED GROUPS ---")
print("=" * 70)

date_record = "Invoice Date: 2026-11-30, Amount: $15,200"

# A. Positional Capturing Groups:
pattern_pos = r"(\d{4})-(\d{2})-(\d{2})"
match_date = re.search(pattern_pos, date_record)
if match_date:
    print("Full Date Match (group 0) :", match_date.group(0)) # '2026-11-30'
    print("Year  (group 1)            :", match_date.group(1)) # '2026'
    print("Month (group 2)            :", match_date.group(2)) # '11'
    print("Day   (group 3)            :", match_date.group(3)) # '30'
    print("All groups as tuple        :", match_date.groups())   # ('2026', '11', '30')

# B. Named Capturing Groups (?P<name>...):
# Far more readable and maintainable in large production pipelines!
pattern_named = r"(?P<year>\d{4})-(?P<month>\d{2})-(?P<day>\d{2})"
match_named = re.search(pattern_named, date_record)
if match_named:
    named_dict = match_named.groupdict()
    print("\nNamed groups as dictionary:")
    print(" ", named_dict) # {'year': '2026', 'month': '11', 'day': '30'}
    print(f"Extracted Year: {match_named.group('year')}")


# ==============================================================================
# 6. LOOKAROUND ASSERTIONS (ZERO-WIDTH MATCHING)
# ==============================================================================
# Lookarounds match characters based on what comes BEFORE or AFTER them,
# WITHOUT including those characters in the final match result!
#
# Type                 | Syntax     | Meaning
# -------------------- | ---------- | ------------------------------------------
# Positive Lookahead   | `(?=...)`  | Match X ONLY IF followed by Y: `X(?=Y)`
# Negative Lookahead   | `(?!...)`  | Match X ONLY IF NOT followed by Y: `X(?!Y)`
# Positive Lookbehind  | `(?<=...)` | Match X ONLY IF preceded by Y: `(?<=Y)X`
# Negative Lookbehind  | `(?<!...)` | Match X ONLY IF NOT preceded by Y: `(?<!Y)X`

print("\n" + "=" * 70)
print("--- 6. LOOKAROUND ASSERTIONS ---")
print("=" * 70)

financial_text = "Apples: $15, Bananas: €20, Oranges: $35, Cherries: 50kg"

# Positive Lookbehind: Extract only numbers that have a '$' directly in front:
usd_amounts = re.findall(r"(?<=\$)\d+", financial_text)
print("USD amounts via Positive Lookbehind (?<=\\$):", usd_amounts) # ['15', '35']

# Positive Lookahead: Match words that are directly followed by a colon:
keys_only = re.findall(r"\b\w+(?=:)", financial_text)
print("Keys via Positive Lookahead (?=:):", keys_only) # ['Apples', 'Bananas', 'Oranges', 'Cherries']

# Negative Lookbehind: Match numbers that are NOT dollar amounts:
non_dollar_numbers = re.findall(r"(?<!\$)\b\d+\b", financial_text)
print("Non-USD numbers via Negative Lookbehind:", non_dollar_numbers) # ['20', '50']


# ==============================================================================
# 7. REGEX COMPILATION FLAGS & re.compile() FOR PERFORMANCE
# ==============================================================================
# When running regex over millions of pipeline records:
# 1. ALWAYS pre-compile patterns with `re.compile()`.
#    This avoids re-parsing the regex syntax on every single loop iteration!
# 2. Use compilation flags to modify behavior:
#    - `re.IGNORECASE` (or `re.I`): Case-insensitive matching.
#    - `re.MULTILINE`  (or `re.M`): `^` and `$` match start/end of EACH LINE.
#    - `re.DOTALL`     (or `re.S`): Dot `.` matches ALL characters INCLUDING `\n`.
#    - `re.VERBOSE`    (or `re.X`): Allows comments and whitespace inside regex for clean readability!

print("\n" + "=" * 70)
print("--- 7. COMPILATION FLAGS & re.compile() ---")
print("=" * 70)

messy_text = "Wasim Akthar\nwasim.akthar@company.COM\nWASIM"

# re.IGNORECASE:
name_pattern = re.compile(r"wasim", re.IGNORECASE)
print("Case-insensitive matches:", name_pattern.findall(messy_text))

# re.VERBOSE (Clean, readable multi-line regex):
email_regex = re.compile(r"""
    ^                   # Start of string
    [a-zA-Z0-9_.+-]+    # Username part
    @                   # @ symbol
    [a-zA-Z0-9-]+       # Domain name
    \.                  # Dot separator
    [a-zA-Z0-9-.]+$     # Top-level domain (TLD)
""", re.VERBOSE)

test_email = "wasim.akthar@data-engineering.io"
print(f"Is '{test_email}' valid via VERBOSE regex?:", bool(email_regex.match(test_email)))


# ==============================================================================
# 8. PRODUCTION DATA ENGINEERING SCENARIOS
# ==============================================================================

print("\n" + "=" * 70)
print("--- 8. PRODUCTION DATA PIPELINE SCENARIOS ---")
print("=" * 70)

# ------------------------------------------------------------------------------
# SCENARIO A: WEB SERVER ACCESS LOG PARSER (APACHE / NGINX COMMON LOG FORMAT)
# ------------------------------------------------------------------------------
print("\n--- SCENARIO A: WEB SERVER ACCESS LOG PARSING ---")

log_entries = [
    '192.168.1.105 - - [30/Nov/2026:10:15:32 +0530] "GET /api/v1/orders HTTP/1.1" 200 4521',
    '10.0.0.12 - - [30/Nov/2026:10:15:35 +0530] "POST /api/v1/checkout HTTP/1.1" 500 128',
    '172.16.0.88 - - [30/Nov/2026:10:16:01 +0530] "GET /healthcheck HTTP/1.1" 200 15'
]

log_pattern = re.compile(
    r'^(?P<ip>\d{1,3}(?:\.\d{1,3}){3})\s+-\s+-\s+'
    r'\[(?P<timestamp>[^\]]+)\]\s+'
    r'"(?P<method>[A-Z]+)\s+(?P<endpoint>[^\s]+)\s+HTTP/[0-9.]+"\s+'
    r'(?P<status>\d{3})\s+'
    r'(?P<bytes>\d+)$'
)

parsed_records = []
for line in log_entries:
    match = log_pattern.match(line)
    if match:
        record = match.groupdict()
        record["status"] = int(record["status"])
        record["bytes"] = int(record["bytes"])
        parsed_records.append(record)

print(f"Successfully parsed {len(parsed_records)} log lines into structured dictionaries:")
for rec in parsed_records:
    print(" ", rec)


# ------------------------------------------------------------------------------
# SCENARIO B: PII MASKING & DATA SANITIZATION (GDPR / HIPAA COMPLIANCE)
# ------------------------------------------------------------------------------
print("\n--- SCENARIO B: PII MASKING & REDACTION ---")

customer_raw_record = (
    "Customer Wasim Akthar with SSN 123-45-6789 and Card 4111-2222-3333-4444 "
    "requested refund to wasim.akthar@gmail.com on mobile 9876543210."
)

# 1. Mask Credit Card (Keep only last 4 digits):
masked_cc = re.sub(r"\b\d{4}-\d{4}-\d{4}-(\d{4})\b", r"XXXX-XXXX-XXXX-\1", customer_raw_record)

# 2. Mask SSN:
masked_ssn = re.sub(r"\b\d{3}-\d{2}-\d{4}\b", r"XXX-XX-XXXX", masked_cc)

# 3. Mask Email address (Keep first char of username):
masked_email = re.sub(r"\b([a-zA-Z0-9])[a-zA-Z0-9._%+-]+@([a-zA-Z0-9.-]+\.[a-zA-Z]{2,})\b", r"\1***@\2", masked_ssn)

print("Original Record:")
print(" ", customer_raw_record)
print("\nRedacted & GDPR Compliant Record:")
print(" ", masked_email)


# ------------------------------------------------------------------------------
# SCENARIO C: TIMESTAMP NORMALIZATION & DISCREPANCY CLEANING
# ------------------------------------------------------------------------------
print("\n--- SCENARIO C: TIMESTAMP & DATE NORMALIZATION ---")

messy_dates = [
    "2026-11-30",   # ISO format YYYY-MM-DD
    "30/11/2026",   # DD/MM/YYYY
    "11-30-2026",   # MM-DD-YYYY
]

def standardize_to_iso(date_str):
    """Normalizes multiple date patterns to ISO YYYY-MM-DD."""
    # Pattern 1: Already YYYY-MM-DD
    if re.fullmatch(r"\d{4}-\d{2}-\d{2}", date_str):
        return date_str
    
    # Pattern 2: DD/MM/YYYY -> YYYY-MM-DD
    m2 = re.fullmatch(r"(?P<d>\d{2})/(?P<m>\d{2})/(?P<y>\d{4})", date_str)
    if m2:
        return f"{m2.group('y')}-{m2.group('m')}-{m2.group('d')}"

    # Pattern 3: MM-DD-YYYY -> YYYY-MM-DD
    m3 = re.fullmatch(r"(?P<m>\d{2})-(?P<d>\d{2})-(?P<y>\d{4})", date_str)
    if m3:
        return f"{m3.group('y')}-{m3.group('m')}-{m3.group('d')}"

    return None

standardized = [standardize_to_iso(d) for d in messy_dates]
print("Messy input dates :", messy_dates)
print("Standardized dates:", standardized)


# ==============================================================================
# 💡 SUMMARY & INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. Raw Strings: Always prefix regex patterns with `r"..."` to prevent escape clashes.
# 2. Performance: Always use `re.compile(pattern)` when running regex inside loops or pipelines.
# 3. search() vs match(): `search()` looks anywhere; `match()` only looks at index 0.
# 4. fullmatch(): Use `fullmatch()` for strict validation (emails, IDs, postal codes).
# 5. Greedy vs Lazy: Append `?` to quantifiers (`*?`, `+?`) to avoid over-matching text.
# 6. Capturing Groups: `(...)` extracts positional groups; `(?P<name>...)` creates clean dictionary mappings.
# 7. Lookarounds: `(?<=...)` (behind) and `(?=...)` (ahead) filter without consuming characters.
# 8. ReDoS Trap: Be careful with nested quantifiers like `(a+)+$` which cause catastrophic backtracking!
