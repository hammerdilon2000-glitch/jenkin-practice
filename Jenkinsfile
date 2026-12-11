pipeline {
    agent any

    stages {
        stage('Hello from GitHub') {
            steps {
                echo 'Tito Rons change it from GitHub repo!!! DONE DONE DONE DONE'
                sh 'ls -la'
                sh 'cat README.md'
            }
        }
    }

    post {
        always {
            echo "Build #${env.BUILD_NUMBER} of ${env.JOB_NAME} is done."
        }
    }
}
