pipeline{
    agent any

    environment {
        ENV = "${env.BRANCH_NAME}"
        TF_WIREDIR = "environments/${env.BRANCH_NAME}" 
    }

    stages{
        stage('Checkout'){
            steps{
                git branch: "${env.BRANCH_NAME}", url: 'https://github.com/saboorss2018-blip/infrastructure-pipeline-.git '  
            }
        }    

        stage('Terraform Init'){
            steps{
                dir("${TF_WIREDIR}"){
                    sh 'terraform init' 
                }
            }
        }

        stage('Terraform Plan'){
            steps{
                dir("${TF_WIREDIR}"){
                    sh 'terraform plan -out=tfplan'
                    sh 'terraform show -no-color tfplan > plan.txt'
                    sh 'cat tfplan.txt'
                }
            }
        }

        stage('Approval'){
            steps{
                input message: "Approve the plan?", ok: "Deploy"
            }
        }

        stage('Terraform Apply'){
            steps{
                dir("${TF_WIREDIR}"){
                    sh 'terraform apply tfplan'
                }
            }
        }
    }
}               