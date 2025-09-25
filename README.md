## Dynamics 365 F&O Purchase Requisition Tests

End‑to‑end Playwright automation for creating a Purchase Requisition in Dynamics 365 Finance & Operations strictly via:

Modules → Procurement and sourcing → All purchase requisitions → New → (Create purchase requisition dialog) → fill required fields → Reason = Undefined → Details → Add line.

Key constraints implemented in the custom spec (`tests/purchase-requisition-autogen.spec.ts`):
* No use of search box or Favorites; navigation must expand the left navigation pane, switch to Modules, open Procurement and sourcing, then choose All purchase requisitions from the module flyout.
* In the Create dialog: ensure the "Select default project" toggle is enabled, select Company AUR first, then activate and select Project ID (e.g. PH00039_001).
* After the form opens: set Reason = "Undefined" (with multiple resilient fallback strategies) then Tab and set Details (e.g. "D365 Support for August") and click Add line.

## Project Structure

```
playwright.config.ts         # Playwright configuration (timeouts, browser projects)
tests/                       # Test specifications
	purchase-requisition.spec.ts         # Recorded baseline (modules-only) flow
	purchase-requisition-autogen.spec.ts # Hand-authored resilient flow with strict rules
.env.example                 # Sample environment variable definitions
.gitignore                   # Ignore build, artifacts, secrets
```

## Prerequisites
* Node.js 18+ (recommended LTS)
* PowerShell (Windows) or a POSIX shell (if running elsewhere)

## Installation
```powershell
npm install
npx playwright install
```

## Environment Variables
Copy `.env.example` to `.env` (do NOT commit `.env`). Populate with real values:
```
APP_URL=https://<tenant>.sandbox.operations.dynamics.com/?cmp=AUR&mi=DefaultDashboard
PT_USERNAME=<user UPN>
PT_PASSWORD=<password>
```
Or set them inline for a single run:
```powershell
$env:APP_URL='https://...'
$env:PT_USERNAME='user@domain'
$env:PT_PASSWORD='SecretPw!'
```

## Running Tests
Default (all specs, chromium project):
```powershell
npx playwright test
```
Target the strict spec in headed Chrome for debugging:
```powershell
npx playwright test tests/purchase-requisition-autogen.spec.ts --project=chrome --headed
```
Trace on failure is enabled (if configured in `playwright.config.ts`). After a run:
```powershell
npx playwright show-report
```

## Git Usage
Initial repository has `.gitignore` excluding logs, traces, node modules, storage state, and secrets. To add a remote and push:
```powershell
git branch -M main
git remote add origin https://github.com/<org>/<repo>.git
git push -u origin main
```

## Extending
When adding new flows, keep to the same navigation discipline (Modules only). Prefer resilient locator strategies (`getByRole`, scoped `page.locator`) and provide JS fallbacks only when DOM volatility prevents stable selectors.

## Security
Never commit real credentials or `.env`. Use a dedicated non-personal test account with least privileges necessary to create purchase requisitions.

## License
Internal / Proprietary (add appropriate license text here if open sourcing later).
