@echo off
setlocal
set "JAVA_EXEC=java"
if defined JAVA_HOME set "JAVA_EXEC=%JAVA_HOME%\bin\java"
set "WRAPPER_JAR=%~dp0\.mvn\wrapper\maven-wrapper.jar"
"%JAVA_EXEC%" -Dmaven.multiModuleProjectDirectory="%~dp0." -cp "%WRAPPER_JAR%" org.apache.maven.wrapper.MavenWrapperMain %*
if ERRORLEVEL 1 exit /b %ERRORLEVEL%
