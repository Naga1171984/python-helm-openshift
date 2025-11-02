pipeline {
  agent any
  environment {
    IMAGE = "myregistry.example.com/myuser/python-simple"
    IMAGE_TAG = "${env.BUILD_NUMBER ?: 'latest'}"
    DOCKER_CREDS = 'DOCKER_CREDS_ID'
    KUBE_TOKEN = credentials('OC_TOKEN_ID')
    OC_SERVER = 'https://api.openshift.example.com:6443'
    HELM_CHART_DIR = 'chart'
    NAMESPACE = 'myproject'
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Build image') {
      steps {
        script {
          docker.withRegistry('https://myregistry.example.com', DOCKER_CREDS) {
            def img = docker.build("${IMAGE}:${IMAGE_TAG}")
            img.push()
          }
        }
      }
    }
    stage('Deploy via Helm') {
      steps {
        sh '''
          oc login $OC_SERVER --token=$KUBE_TOKEN --insecure-skip-tls-verify=true
          oc project $NAMESPACE || oc new-project $NAMESPACE
          helm upgrade --install python-simple ${HELM_CHART_DIR} \
            --set image.repository=${IMAGE} \
            --set image.tag=${IMAGE_TAG} \
            -n ${NAMESPACE}
        '''
      }
    }
  }
}
