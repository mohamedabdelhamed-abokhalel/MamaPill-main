# MamaPill Dispenser Token Generator

This tool generates custom Firebase authentication tokens for pill dispensers.

## Setup

1. Get your Firebase service account key:
   - Go to Firebase Console (https://console.firebase.google.com)
   - Select your project (med-alert-e48ee)
   - Go to Project Settings > Service Accounts
   - Click "Generate New Private Key"
   - Save the JSON file as `service-account-key.json` in this directory

2. Install dependencies:
```bash
npm install
```

## Usage

Generate a token for a dispenser:
```bash
node generate-token.js <dispenserId> <patientId>
```

Example:
```bash
node generate-token.js dispenser-001 patient-123
```

The token will be saved in the `tokens` directory with the dispenser ID as the filename.

## Important Notes

1. Keep your service account key secure and never commit it to version control
2. Tokens expire after 1 hour by default
3. Each dispenser needs its own unique ID
4. The patientId must match a valid patient in your Firebase database
