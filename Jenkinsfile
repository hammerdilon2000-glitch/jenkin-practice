pipeline {
    agent any

    environment {
        IMAGE = "practice-web:${env.BRANCH_NAME}-${env.BUILD_NUMBER}"
    }

    stages {
        stage('Build image') {
            steps {
                echo "Building image ${IMAGE}"
                // Pass the image name into the Dockerfile's BUILD_INFO
                sh "docker build --build-arg BUILD_INFO=${IMAGE} -t ${IMAGE} ."
            }
        }
        stage('Test image') {
            steps {
                // Check that our page is inside the image
                sh "docker run --rm ${IMAGE} grep -q 'Hello from my Jenkins pipeline' /usr/share/nginx/html/index.html"
                // Make sure no stray EOF marker ended up in the page
                sh "! docker run --rm ${IMAGE} grep -q 'EOF' /usr/share/nginx/html/index.html"
                // Check that version.txt names this exact build
                sh "docker run --rm ${IMAGE} grep -q '${IMAGE}' /usr/share/nginx/html/version.txt"
                echo 'Test passed: page and version.txt look good'
            }
        }
        stage('Deploy') {
            // Only main gets deployed
            when {
                branch 'main'
            }
            steps {
                sh 'docker rm -f practice-web || true'
                sh "docker run -d --restart unless-stopped --name practice-web -p 8081:80 ${IMAGE}"
                echo 'Deployed! Open http://localhost:8081'
            }
        }
    }

    post {
        always {
            sh 'docker images practice-web'
        }
        failure {
            echo "❌ Build failed, nothing was deployed. Removing broken image ${IMAGE}"
            // || true: don't fail again if the image was never built
            sh "docker rmi ${IMAGE} || true"
        }
    }
}
