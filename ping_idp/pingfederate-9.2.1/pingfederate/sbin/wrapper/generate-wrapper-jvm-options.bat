@echo off
REM This script reads from the bin\jvm-memory.options file and generates
REM the sbin\wrapper\wrapper-jvm-options.conf used by the Tanuki service
REM wrapper to set all the JVM options

setlocal enabledelayedexpansion

set "pfHome=%~dp0..\.."
set "jvmMemoryOptions=%pfHome%\bin\jvm-memory.options"
set "wrapperOptions=%pfHome%\sbin\wrapper\wrapper-jvm-options.conf

REM ********* File Template *********
REM Each line must end with a "^" and be separated by a space
set file=^
#encoding=UTF-8
REM ******* End File Template *******

REM check for existence of jvm-memory.options and generate a new one if it doesn't exist
if not exist "%jvmMemoryOptions%" call "%pfHome%\bin\memoryoptions.bat"

REM read the jvm-memory.options file and add as JVM options
for /f "usebackq tokens=* eol=#" %%o in ("%jvmMemoryOptions%") do (
    REM ********* File Template *********
    REM line spacing is important
    set file=!file!^

%%o
REM ******* End File Template *******
)

REM ********* File Template *********
REM line spacing is important
set file=!file!^

^

# Comment out to disable java crash logs^

-XX:ErrorFile=../../log/java_error%%p.log^

^

# Uncomment the following to enable Memory Dumps^

# -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=../../log^

^

# Uncomment the following to enable debugging on the service^

# -Xdebug -Xnoagent -Djava.compiler=NONE -Xrunjdwp:transport=dt_socket,address=8787,server=y,suspend=n^

^

# Add any other arguments that should be passed to the JVM here.

REM ******* End File Template *******

echo !file! > "%wrapperOptions%" || GOTO :ERROR
echo Generated new wrapper-jvm-options.conf
EXIT /B 

:ERROR
echo Unable to generate wrapper-jvm-options.conf. An error occurred.
EXIT /B 1