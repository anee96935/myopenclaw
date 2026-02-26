# Code Consistency Validation Guide

## Problem Statement

Variable name mismatches between HTML, CSS, and JavaScript files cause runtime errors and failed edit attempts. Common issues:

- HTML has `id="fullName"` but JS uses `fieldMap.name`
- JavaScript object keys don't match property access patterns
- CSS classes referenced in JS don't exist in HTML
- Script/link tags point to non-existent files

## Solution

### 1. **Automated Validation Script**

**Location:** `workspace/shared/scripts/validate-project-consistency.ps1`

**Usage:**
```powershell
# Run from workspace/shared/scripts/ directory
.\validate-project-consistency.ps1 -ProjectId "006-registration-form"
```

**What it checks:**
- ✅ HTML `id` attributes match JavaScript `getElementById()` calls
- ✅ JavaScript object keys match property access (e.g., `fieldMap.X`)
- ✅ CSS classes in HTML match `querySelector()` calls
- ✅ Script/link tags point to existing files
- ✅ No leftover TODO/FIXME comments in production code

**Exit codes:**
- `0` = All checks passed
- `1` = Critical issues found (must fix before submission)

---

### 2. **Updated Agent Workflows**

#### **Coder Agent (Nova Spark)**
Now includes **Pre-Submission Validation Checklist** in [TOOLS.md](../agents/coder/TOOLS.md):
- Must verify variable name consistency before submitting
- Run validation script before marking code as "ready for review"
- Self-check HTML IDs match JavaScript references

#### **Reviewer Agent (Atlas Sage)**
Now includes **Variable Name Consistency** as **first priority** in [TOOLS.md](../agents/reviewer/TOOLS.md):
- Check for HTML/JS naming mismatches before other reviews
- Verify object literal keys match property access
- Can run validation script to supplement manual review

---

### 3. **Recommended Workflow**

#### For Coder:
```
1. Write code in projects/{id}/code/
2. Self-review against checklist in TOOLS.md
3. Run: .\validate-project-consistency.ps1 -ProjectId "{id}"
4. Fix any issues found
5. Submit for review
```

#### For Reviewer:
```
1. Run: .\validate-project-consistency.ps1 -ProjectId "{id}"
2. Review validation report
3. If issues found → send back to coder with specifics
4. If passed → continue with manual code review
```

#### For Coordinator:
When creating automated workflows, ensure validation step:
```powershell
# Example workflow step
Write-Host "Validating code consistency..." -ForegroundColor Cyan
.\workspace\shared\scripts\validate-project-consistency.ps1 -ProjectId "006-registration-form"
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Validation failed - returning to coder" -ForegroundColor Red
    # Send back to coder for fixes
}
```

---

## Example: What This Prevents

### ❌ **Before** (Problematic Code)
```html
<!-- HTML -->
<input type="text" id="fullName" name="fullName" />
```

```javascript
// JavaScript
const fieldMap = {
  name: document.getElementById("fullName"),  // ⚠️ Key is "name" 
  email: document.getElementById("email")
};

function validateName() {
  const value = fieldMap.name.value;  // ✅ Works (accesses key "name")
}

const payload = {
  fullName: fieldMap.fullName.value.trim()  // ❌ BUG! No "fullName" key in fieldMap!
};
```

**Script output:**
```
❌ JavaScript references 'fieldMap.fullName' but key 'fullName' not in fieldMap object (has: name, email)
```

---

### ✅ **After** (Consistent Code)

**Option A - Use "name" everywhere:**
```html
<input type="text" id="name" name="name" />
```
```javascript
const fieldMap = {
  name: document.getElementById("name")
};
const payload = {
  name: fieldMap.name.value.trim()
};
```

**Option B - Use "fullName" everywhere:**
```html
<input type="text" id="fullName" name="fullName" />
```
```javascript
const fieldMap = {
  fullName: document.getElementById("fullName")
};
const payload = {
  fullName: fieldMap.fullName.value.trim()
};
```

**Script output:**
```
✅ All checks passed! No issues found.
```

---

## Testing the Fix

You can test the validator on the fixed registration form:

```powershell
cd C:\Users\ANIL\.openclaw\workspace\shared\scripts
.\validate-project-consistency.ps1 -ProjectId "006-registration-form"
```

Should now pass all checks ✅

---

## Future Enhancements

Consider adding:
- [ ] TypeScript for compile-time type checking
- [ ] ESLint rules for naming consistency
- [ ] Pre-commit hooks to run validation automatically
- [ ] Integration with CI/CD pipeline
- [ ] Validation for API endpoint consistency across files

---

**Last Updated:** February 17, 2026  
**Version:** 1.0  
**Related Files:**
- [workspace/agents/coder/TOOLS.md](../agents/coder/TOOLS.md)
- [workspace/agents/reviewer/TOOLS.md](../agents/reviewer/TOOLS.md)
- [workspace/shared/scripts/validate-project-consistency.ps1](../scripts/validate-project-consistency.ps1)
