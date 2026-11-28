// Runtime configuration. Edit this file (or overwrite it at deploy time) to point the dashboard at your backend.
window.FG_CONFIG = {
  API_BASE: "http://localhost:8080",   // backend URL, no trailing slash (e.g. your Condense ingress URL)
  LOGOS: false,                        // true = show logo files from logos/ (see logos/README.txt), otherwise text badges
  API_TOKEN: ""                         // optional: must match the backend's API_TOKEN if you set one (visible to anyone who opens the page)
};
