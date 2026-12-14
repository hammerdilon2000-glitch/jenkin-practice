pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {
        stage('Hello from GitHub') {
            steps {
                echo 'Version 1: I DID NOT CLICK THE BUILD NOW!!!!!!!!!!'
                sh 'ls -la'
            }
        }
    }

    post {
        always {
            echo "Build #${env.BUILD_NUMBER} of ${env.JOB_NAME} is done."
        }
    }
}
