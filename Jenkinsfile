pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                script {
                    checkout scm
                }
            }
        }
        stage('Build and Test') {
            steps {
                script {
                    sh 'mvn -f complete/pom.xml clean verify'
                }
            }
        }
        stage('Build Docker') {
            steps {
                script {
                    sh 'docker build -t spring-boot-complete:latest .'
                }
            }
        }
    }
}