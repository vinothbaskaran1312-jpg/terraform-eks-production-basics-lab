pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        AWS_REGION            = 'ap-south-1'
        AWS_ACCESS_KEY_ID     = credentials('aws-access-key-id')
        AWS_SECRET_ACCESS_KEY = credentials('aws-secret-access-key')
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform format check') {
            steps {
                sh '''
                    terraform -chdir=environments/dev fmt -check -recursive
                    terraform -chdir=environments/prod fmt -check -recursive
                '''
            }
        }

        stage('Terraform initialization') {
            steps {
                sh '''
                    terraform -chdir=environments/dev init -input=false
                    terraform -chdir=environments/prod init -input=false
                '''
            }
        }

        stage('Terraform validation') {
            steps {
                sh '''
                    terraform -chdir=environments/dev validate
                    terraform -chdir=environments/prod validate
                '''
            }
        }

        stage('Terraform plan') {
            steps {
                sh '''
                    terraform -chdir=environments/dev plan \
                      -input=false \
                      -lock-timeout=60s \
                      -no-color

                    terraform -chdir=environments/prod plan \
                      -input=false \
                      -lock-timeout=60s \
                      -no-color
                '''
            }
        }
    }

    post {
        always {
            echo 'Terraform validation pipeline completed.'
        }
    }
}