# Troubleshooting

## Issue
The application returned 502 Bad Gateway.

## Cause
The devops-app systemd service was deliberately stopped.
Nginx could not connect to Gunicorn on port 5000.

## Diagnosis
Checked the application service using systemctl.

## Solution
Restarted the application:

sudo systemctl start devops-app

## Verification
Tested the health endpoint:

curl http://localhost/health

Response:
{"status": "healthy"}

The application was successfully restored.
