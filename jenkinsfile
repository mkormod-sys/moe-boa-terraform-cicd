pipeline {
    agent any
    triggers {
        githubPush()    // 🔥 Trigger Jenkins on every push to repo
    }
 
    stages {
        stage('Hello') {
            steps {
                echo 'Hello World'
                sh 'ls -a'
            }
        }
        stage('branch test'){
            when { branch 'dev' }
            steps {
                echo "hello world new"
               // git url: 'https://github.com/mkormod-sys/moe-boa-terraform-cicd.git', branch: 'dev'
                sh 'ls -a'
            }
        }
        stage('terraform test'){
            when {
                 expression { env.BRANCH_NAME == 'dev' || env.GIT_BRANCH == 'origin/dev' }
            }   
            steps {
                echo "hello world new data"
            // git url: 'https://github.com/mkormod-sys/moe-boa-terraform-cicd.git', branch: 'dev'
                sh 'terraform init'
                sh 'terraform plan'
            }
        }
    }
}