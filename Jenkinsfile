pipeline {
    agent any

    // Polling: check GitHub every 2 minutes for new commits.
    // Turned off because the Multibranch job scans the repo itself.
    /*
    triggers {
        pollSCM('H/2 * * * *')
    }
    */

    stages {
        stage('Build') {
            steps {
                echo "Building branch: ${env.BRANCH_NAME}"
                echo 'New Login feature is here'
            }
        }
        stage('Test') {
            steps {
                echo "Testing ${env.BRANCH_NAME}..."
            }
        }
        stage('Deploy') {
            // Only deploy from main. Feature branches build and test only.
            when {
                branch 'main'
            }
            steps {
                echo "Deploying ${env.BRANCH_NAME} to PRODUCTION 🚀"
            }
        }
    }

    post {
        always {
            echo "Done: ${env.JOB_NAME} #${env.BUILD_NUMBER}"
        }
    }
}
