pipeline {
    agent any

    environment {
        IMAGE = "practice-web:${env.BRANCH_NAME}-${env.BUILD_NUMBER}"
    }

    stages {
        stage('Build image') {
            steps {
                echo "Building image ${IMAGE}"
                sh "docker build -t ${IMAGE} ."
            }
        }
        stage('Test image') {
            steps {
                // Check that our page is inside the image
                sh "docker run --rm ${IMAGE} grep -q 'Hello from my Jenkins pipeline' /usr/share/nginx/html/index.html"
                // Make sure no stray EOF marker ended up in the page
                sh "! docker run --rm ${IMAGE} grep -q 'EOF' /usr/share/nginx/html/index.html"
                echo 'Test passed: page found inside the image'
            }
        }
        stage('Deploy') {
            // Only main gets deployed
            when {
                branch 'main'
            }
            steps {
                sh 'docker rm -f practice-web || true'
                sh "docker run -d --name practice-web -p 8081:80 ${IMAGE}"
                echo 'Deployed! Open http://localhost:8081'
            }
        }
    }

    post {
        always {
            sh 'docker images practice-web'
        }
    }
}
