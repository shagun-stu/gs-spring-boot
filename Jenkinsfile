pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build and Test') {
            steps {
                sh 'mvn -f complete/pom.xml clean verify'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t spring-boot-complete:latest .'
            }
        }
    }
}