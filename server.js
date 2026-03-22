const express = require('express');
const { exec } = require('child_process');
const app = express();

// Flux usually routes web traffic to port 8080 or 3000 by default
const port = process.env.PORT || 8080;

app.get('/', (req, res) => {
  res.send('Health Check OK. Background processes running.');
});

app.listen(port, () => {
  console.log(`[SYSTEM] Web server listening on port ${port}`);
  
  // Launch the VPN/Networking script in the background
  console.log(`[SYSTEM] Booting background network tools...`);
  exec('bash start-vpn.sh', (error, stdout, stderr) => {
    if (error) console.error(`[ERROR]: ${error.message}`);
    if (stderr) console.error(`[STDERR]: ${stderr}`);
    console.log(`[OUTPUT]: ${stdout}`);
  });
});