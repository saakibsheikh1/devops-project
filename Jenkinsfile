pipeline {
    agent any

    stages {
        stage('Terraform Format') {
            steps {
                sh '''
                    cd environments/test
                    terraform fmt -check
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                sh '''
                    cd environments/test
                    terraform init
                '''
            }
        }

        stage('Terraform Validate') {
            steps {
                sh '''
                    cd environments/test
                    terraform validate
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                    cd environments/test
                    terraform plan -out=tfplan
                '''
            }
        }

        stage('Terraform Apply') {
            steps {
                sh '''
                    cd environments/test
                    terraform apply -auto-approve tfplan
                '''
            }
        }
    }

    post {
        success {
            echo 'Terraform deployment completed successfully.'
        }

        failure {
            echo 'Terraform deployment failed.'
        }
    }
}
