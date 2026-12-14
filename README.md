# ASCII Art Web Dockerize

## Description

ASCII Art Web Dockerize is a web application written in Go that converts user-provided text into ASCII art.

Users can enter text, select one of three banner styles, and generate ASCII art directly in their browser.

The application is containerized using Docker, allowing it to be built and run inside a Docker container.

## Features

- Convert text into ASCII art.
- Three available banner styles:
  - Standard
  - Shadow
  - Thinkertoy
- Simple and user-friendly web interface.
- Responsive design for different screen sizes.
- Input validation and error handling.
- HTTP request handling using Go's standard library.
- Docker containerization.
- Static CSS files and HTML templates.

## Project Structure

    ascii-art-web-dockerize/
    │
    ├── banners/
    │   ├── shadow.txt
    │   ├── standard.txt
    │   └── thinkertoy.txt
    │
    ├── static/
    │   └── style.css
    │
    ├── templates/
    │   └── index.html
    │
    ├── .dockerignore
    ├── .gitignore
    ├── ascii.go
    ├── Dockerfile
    ├── go.mod
    ├── main.go
    └── README.md

## Technologies Used

- Go – Backend development and ASCII art generation.
- HTML – Web page structure.
- CSS – Styling and responsive design.
- Docker – Containerization.
- Alpine Linux – Lightweight container environment.

## How It Works

1. The user opens the web application in a browser.
2. The user enters text into the text area.
3. The user selects one of the three banner styles.
4. The form sends a POST request to `/ascii-art`.
5. The application validates the input.
6. The selected banner file is read from the `banners/` directory.
7. ASCII art is generated using the selected banner.
8. The result is displayed on the web page.

## Authors
Abbygail Collazo
Aglaia Balandina