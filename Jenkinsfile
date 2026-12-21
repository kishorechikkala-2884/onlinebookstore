pipeline{
    agent any
    stages {
        stage ('checkout') {
            steps {
                echo "checkout scmGit(branches: [[name: '*/master']], extensions: [], userRemoteConfigs: [[credentialsId: 'docker-jenkins', url: 'https://github.com/kishorechikkala-2884/onlinebookstore.git']])"
            }
        }
        stage ('validate') {
            steps {
                echo "validating kishor in process"
                sh "mvn validate"
            }
        }
        stage ('compile') {
            steps {
                sh "mvn compile"
            }
        }    
        stage ('test') {
            steps {
                sh "mvn test"
            }
        }    
        stage ('package') {
            steps {
                sh "mvn package"
            }
        }    
        stage ('install') {
            steps {
                sh "mvn install"
            }
        }
    }
}
