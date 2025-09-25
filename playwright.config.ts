import { defineConfig } from '@playwright/test';
import fs from 'fs';

export default defineConfig({
  // Reduce global test timeout to 60s to avoid long implicit pauses
  timeout: 60000,
  use: {
    // keep headless default; use --headed to run with UI
    headless: true,
    actionTimeout: 20000,
    navigationTimeout: 30000,
    // when running headed, pass args to start maximized and avoid fixed viewport so the window is maximized
    launchOptions: {
      args: ['--start-maximized']
    },
    viewport: null,
    // Reuse saved auth state from recorder if available
    storageState: fs.existsSync('storage/auth.json') ? 'storage/auth.json' : undefined
  },
  testDir: './tests'
  ,
  projects: [
    {
      name: 'chrome',
      use: {
        channel: 'chrome',
        headless: false,
        launchOptions: { args: ['--start-maximized'] },
        viewport: null,
        storageState: fs.existsSync('storage/auth.json') ? 'storage/auth.json' : undefined
      }
    }
  ]
});

