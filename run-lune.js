const { execSync } = require('child_process');

execSync(`"./.lune-bin/lune.exe" run "main.luau"`, { stdio: 'inherit' });
