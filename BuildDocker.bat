@echo off 

echo running the build
call mvnw clean package
@REM cls
echo Remove Docker Image for backend if theri is any previous version 
docker rmi budgetmonitor_backend:1.0
docker stop budmon_backend
docker rm budmon_backend

@REM cls
echo Create new build in docker
docker build -t budgetmonitor_backend:1.0 .

@REM cls
docker run --name budmon_backend -p3000:4000 -d budgetmonitor_backend:1.0
@REM cls
echo build compeleted

@REM pause