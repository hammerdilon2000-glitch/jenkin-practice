pipeline {
    agent any

    stages {
        stage('Hello from GitHub') {
            steps {
                echo 'This pipeline was loaded from my GitHub repo!'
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
