pipeline {
    agent any

    environment {
        AWS_REGION = 'us-east-1'
        ECR_REPO = '408945636460.dkr.ecr.us-east-1.amazonaws.com/hello-world-app'
        IMAGE_TAG = 'latest'
        CLUSTER = 'hello-cluster'
        SERVICE = 'hello-service'
    }

    stages {
        stage('Clone') {
            steps {
                git branch: 'main', url: 'https://github.com/MounikaSaiKarri/docker-hello-world.git'
            }
        }

        stage('Build JAR') {
            steps {
                bat 'mvn clean package -DskipTests'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat "docker build -t hello-world-app ."
            }
        }

        stage('Push to ECR') {
            steps {
                withAWS(credentials: 'aws-ecr-credentials', region: 'us-east-1') {
                    bat "aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 408945636460.dkr.ecr.us-east-1.amazonaws.com"
                    bat "docker tag hello-world-app:latest 408945636460.dkr.ecr.us-east-1.amazonaws.com/hello-world-app:latest"
                    bat "docker push 408945636460.dkr.ecr.us-east-1.amazonaws.com/hello-world-app:latest"
                }
            }
        }

        stage('Deploy to ECS') {
            steps {
                withAWS(credentials: 'aws-ecr-credentials', region: 'us-east-1') {
                    bat "aws ecs update-service --cluster hello-cluster --service hello-service --force-new-deployment --region us-east-1"
                }
            }
        }
    }
}