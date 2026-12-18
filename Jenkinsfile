// Declarative Jenkins pipeline.
// Runs on every push: set up Python, lint, test — and deploy only from main.
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Set up Python') {
            steps {
                sh '''
                    python3 -m venv .venv
                    . .venv/bin/activate
                    pip install --upgrade pip
                    pip install -r requirements.txt
                '''
            }
        }

        stage('Lint') {
            steps {
                sh '''
                    . .venv/bin/activate
                    flake8 app tests || true        # starts lenient; drop "|| true" once clean
                    shellcheck scripts/*.sh || true  # needs shellcheck installed on the agent
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    . .venv/bin/activate
                    pytest -q
                '''
            }
        }

        stage('Deploy') {
            when { branch 'main' }
            steps {
                // Set DEPLOY_HOST as a Jenkins credential/env var before enabling this.
                sh './scripts/deploy.sh'
            }
        }
    }

    post {
        success { echo 'Pipeline green.' }
        failure { echo 'Pipeline red — check the failing stage log above.' }
    }
}
