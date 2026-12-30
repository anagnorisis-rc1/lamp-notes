import { execSync } from 'node:child_process';
execSync('sh scripts/extension.sh');
setTimeout(() => {}, 1000);
