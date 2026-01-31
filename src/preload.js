/**
 * Preload script for WhatsApp Electron wrapper
 * 
 * This script runs in the renderer process before the web page loads.
 * It provides a secure bridge between the main process and the renderer.
 * 
 * With contextIsolation enabled, this script runs in an isolated context
 * separate from the web page, improving security.
 */

const { contextBridge } = require('electron');

// Expose a minimal API to the renderer process if needed
// Currently, WhatsApp Web doesn't need any custom APIs
contextBridge.exposeInMainWorld('electronAPI', {
  // Platform info for debugging
  platform: process.platform,
  
  // App version
  version: process.versions.electron
});

// Log when preload script is loaded (useful for debugging)
console.log('WhatsApp Electron preload script loaded');
