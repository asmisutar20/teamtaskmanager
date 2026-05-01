# Team Task Manager

A simple full-stack Team Task Manager built with Node.js, Express, MongoDB, JWT, bcrypt, React, and Vite.

## 1. Install Required Software

Install Node.js LTS:

https://nodejs.org

Install MongoDB Server from PowerShell:

```powershell
winget install MongoDB.Server
```

## 2. Open The Project Folder

Replace this path with the folder where the project is saved:

```powershell
cd C:\Users\Admin\Desktop\Railwebapp
```

If the project is on your Desktop with the same folder name, the command above is correct.

## 3. First Time Setup

Run this once:

```powershell
.\SETUP_FIRST_TIME.ps1
```

If PowerShell blocks the script, run this once:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

Then run setup again:

```powershell
.\SETUP_FIRST_TIME.ps1
```

## 4. Run The App

Open two PowerShell terminals.

Terminal 1:

```powershell
cd C:\Users\Admin\Desktop\Railwebapp
.\START_BACKEND.ps1
```

Keep it open when you see:

```text
MongoDB connected
Server running on port 5000
```

Terminal 2:

```powershell
cd C:\Users\Admin\Desktop\Railwebapp
.\START_FRONTEND.ps1
```

Keep it open when you see:

```text
Local: http://localhost:5173/
```

Open this in your browser:

```text
http://localhost:5173
```

## 5. How To Use

Create one admin account and one member account.

Admin can:

- Create tasks
- Assign tasks to users
- View all tasks

Member can:

- View assigned tasks
- Update task status

## Troubleshooting

If MongoDB is stopped:

```powershell
Start-Service MongoDB
```

If PowerShell says a port is already in use, run the matching start script again. The scripts automatically clear ports `5000` and `5173`.

If the browser shows a blank page, open:

```text
http://localhost:5173
```

Then hard refresh:

```text
Ctrl + Shift + R
```

## Env Files

The setup script creates these automatically.

Backend `.env`:

```env
PORT=5000
MONGO_URI=mongodb://127.0.0.1:27017/team_task_manager
JWT_SECRET=change_this_secret
```

Frontend `.env`:

```env
VITE_API_URL=http://localhost:5000
```
