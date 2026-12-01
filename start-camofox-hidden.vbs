' Camofox browser server - hidden background starter (Windows twin of start_camofox_background.sh)
' Launched by Scheduled Task "Camofox_Server" at logon.
Set shell = CreateObject("WScript.Shell")
Set taskEnv = shell.Environment("PROCESS")
' Task Scheduler does not inherit the Codex runtime PATH.
taskEnv("PATH") = "C:\Users\Administrator\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin;" & taskEnv("PATH")
taskEnv("CAMOFOX_PORT") = "9377"
taskEnv("CAMOFOX_BIND_HOST") = "127.0.0.1"
taskEnv("CAMOUFOX_INSTALL_DIR") = "D:\Work\caches\camoufox\camoufox\Cache"
taskEnv("CAMOFOX_COOKIES_DIR") = "D:\Work\agent-state\camofox\cookies"
taskEnv("CAMOFOX_UPLOADS_DIR") = "D:\Work\agent-state\camofox\uploads"
taskEnv("CAMOFOX_PROFILE_DIR") = "D:\Work\agent-state\camofox\profiles"
taskEnv("CAMOFOX_TRACES_DIR") = "D:\Work\agent-state\camofox\traces"
shell.CurrentDirectory = "D:\Work\Projects\camofox-browser"
shell.Run "cmd /c node_modules\.bin\camofox-browser.cmd", 0, False
