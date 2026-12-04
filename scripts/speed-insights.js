/* =====================================================================
   DRIP CARTEL — Vercel Speed Insights Integration
   
   This script initializes Vercel Speed Insights for performance monitoring.
   When deployed on Vercel, this will track page performance metrics automatically.
   
   This script should be loaded in the <head> of your HTML pages.
   ===================================================================== */

(function() {
  // Initialize the Speed Insights queue
  window.si = window.si || function () { 
    (window.siq = window.siq || []).push(arguments); 
  };

  // The actual Speed Insights script will be injected by Vercel at deployment
  // This is a placeholder that sets up the tracking interface
  
  // Log that Speed Insights is initialized (only in development)
  if (window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1') {
    console.log('[DRIP CARTEL] Speed Insights initialized (tracking active on production)');
  }
})();
