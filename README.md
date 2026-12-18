# devops-engineer-server-project

## Overview
A Flask web application deployed on Ubuntu Linux.

## Technologies
- Ubuntu 24.04
- Python and Flask
- Gunicorn
- Nginx
- systemd
- Git and GitHub

## Features
- Flask application with a health endpoint
- Gunicorn application server
- Nginx reverse proxy
- Automated monitoring script
- Setup script
\n## Version\nCurrent release: v1.0

## Setup and Execution

1. Install Ubuntu and required packages.
2. Run the setup script:

   sudo ./scripts/setup.sh

3. Start the application:

   sudo systemctl start devops-app

4. Start Nginx:

   sudo systemctl start nginx

5. Open http://localhost in your browser.

## Health Check

Visit http://localhost/health to verify application status.

## Monitoring

Run:

sudo ./scripts/monitor.sh

## Troubleshooting

See docs/troubleshooting.md.
