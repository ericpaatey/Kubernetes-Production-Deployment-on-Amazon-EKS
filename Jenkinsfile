pipeline {

    agent any

    environment {

        AWS_REGION = 'us-east-1'

        IMAGE_NAME = 'eks-production-app'

        ECR_REPO = 'your-ecr-repo'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Image') {

            steps {

                sh '''
                docker build -t $IMAGE_NAME .
                '''
            }
        }

        stage('Push Image') {

            steps {

                sh '''
                aws ecr get-login-password \
                --region $AWS_REGION | \
                docker login \
                --username AWS \
                --password-stdin $ECR_REPO

                docker tag $IMAGE_NAME:latest \
                $ECR_REPO/$IMAGE_NAME:latest

                docker push \
                $ECR_REPO/$IMAGE_NAME:latest
                '''
            }
        }

        stage('Helm Deploy') {

            steps {

                sh '''
                helm upgrade \
                --install app \
                helm/app-chart
                '''
            }
        }
    }
}