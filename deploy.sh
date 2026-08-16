#!/usr/bin/env bash


set -e

#Script Name: deploy.sh
#Description:pull latest code
#Author:Kalai
#Version:1.0"
#Created:2026-08-16
#Usage:./deploy.sh

PROJECT_DIR="$(pwd)"
IMAGE_NAME="myapp"
CONTAINER_NAME="myapp-container"

echo "starting deployment..."

if  [ ! -d"$PROJECT_DIR" ];
then
	echo"project directory does not exists"
	exit 1
fi

cd "$PROJECT_DIR"

echo "pulling latest code..."

if ! git pull origin main;
then
	echo"Git pull failed"
	exit 1
fi

echo "building docker image "

if ! docker build -t
	"$IMAGE_NAME" .;then
	echo "docker build failed"
	exit 1
fi

echo "Removing old container"

docker rm-f "$CONTAINER_NAME" 2>/dev/null || true 

echo "Starting new container..."

if ! docker run -d --name "$CONTIANER_NAME" "$IMAGE_NAME";
then
	echo "container failed to start"
	exit 1
fi

echo "checking container"

if docker ps --filter "name =$CONTAINER_NAME" --format "{{.Names}}" |grep -q
	"$CONTAINER_NAME" ;
then
	echo "Deployment successful"
else
	echo"Deployment failed"
        exit 1
fi
echo "Deployment completed"





