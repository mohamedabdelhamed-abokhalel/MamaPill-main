const admin = require('firebase-admin');
const fs = require('fs');
const path = require('path');

// Initialize Firebase Admin with service account
const serviceAccount = require('./service-account-key.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

async function generateDispenserToken(dispenserId, patientId) {
  try {
    // Custom claims for the dispenser
    const customClaims = {
      dispenser: true,
      dispenserId: dispenserId,
      patientId: patientId
    };

    // Create custom token
    const token = await admin.auth().createCustomToken(dispenserId, customClaims);
    
    // Save token to file
    const tokenInfo = {
      dispenserId,
      patientId,
      token,
      generatedAt: new Date().toISOString(),
      expiresAt: new Date(Date.now() + 3600 * 1000).toISOString() // 1 hour expiry
    };

    // Create tokens directory if it doesn't exist
    const tokensDir = path.join(__dirname, 'tokens');
    if (!fs.existsSync(tokensDir)) {
      fs.mkdirSync(tokensDir);
    }

    // Save token info to file
    const filename = path.join(tokensDir, `${dispenserId}-token.json`);
    fs.writeFileSync(filename, JSON.stringify(tokenInfo, null, 2));

    console.log(`Token generated successfully for dispenser ${dispenserId}`);
    console.log(`Token saved to: ${filename}`);
    console.log('\nToken details:');
    console.log(JSON.stringify(tokenInfo, null, 2));

    return token;
  } catch (error) {
    console.error('Error generating token:', error);
    throw error;
  }
}

// Check if dispenserId and patientId are provided as command line arguments
const [,, dispenserId, patientId] = process.argv;

if (!dispenserId || !patientId) {
  console.error('Usage: node generate-token.js <dispenserId> <patientId>');
  process.exit(1);
}

// Generate token
generateDispenserToken(dispenserId, patientId)
  .then(() => process.exit(0))
  .catch(() => process.exit(1));
