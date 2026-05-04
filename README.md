# Security Headers Checker (Bash)

A lightweight Bash script to quickly audit the presence of important HTTP security headers across multiple target URLs. Designed for use during reconnaissance, VAPT engagements, and baseline security reviews.

---

## Overview

This script reads a list of URLs from an input file and sends HTTP `HEAD` requests using `curl`. It then checks whether commonly recommended security headers are present in the response.

This helps identify missing protections that could weaken client-side security posture.

---

##  Headers Checked

- Strict-Transport-Security (HSTS)
- X-Frame-Options
- Content-Security-Policy (CSP)
- X-Content-Type-Options
- Permissions-Policy
- Referrer-Policy

---

##  How It Works

- Reads URLs line-by-line from an input file
- Sends a `HEAD` request using `curl -I`
- Performs case-insensitive matching for each header
- Outputs a simple status:
  - `[✔] present`
  - `[✘] missing`

---

##  Usage

### 1. Clone the repository
```bash
git clone https://github.com/yourusername/security-headers-checker.git
cd security-headers-checker

2. Make the script executable
chmod +x headers_check.sh

3. Prepare input file
Create a file (e.g., urls.txt) with one URL per line:
https://example.com
https://target.com

4. Run the script
./headers_check.sh urls.txt
