pipeline {
  agent any

  stages {
    stage('Checkout') {
      steps {
        git url: 'https://github.com/stiwar/people-rest.git',
            branch: 'feature/dockercompose'
      }
    }
    stage('Build') {
      steps {
        sh 'mvn clean package'
      }
    }
    stage('Deploy') {
      steps {
        withCredentials([
          usernamePassword(
            credentialsId: 'people-db-credentials',
            usernameVariable: 'DB_USERNAME',
            passwordVariable: 'DB_PASSWORD'
          ),
          string(
            credentialsId: 'people-db-name',
            variable: 'DB_NAME'
          )
        ]) {
          sh 'docker compose up -d --build'
        }
      }
    }
  }
}
