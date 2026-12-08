pipeline {
    agent any

    environment {
        HARBOR  = '192.168.4.171:80'
        REPO    = 'jenkins/maven-docker'
        TAG     = "${BUILD_NUMBER}"
        APP_DIR = '.'
    }

//    triggers {
//        pollSCM('H/5 * * * *')      // 每 5 分钟检查一次有没有新提交
//    }

    options {
        timeout(time: 20, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm          // 现在能用了:任务类型是 from SCM
            }
        }

        stage('Build') {
            steps {
                sh """
                    cd ${APP_DIR}
                    mvn -B clean package -DskipTests
                """
            }
        }

        stage('Image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'harbor-cred',
                    usernameVariable: 'HARBOR_USER',
                    passwordVariable: 'HARBOR_PASS'
                )]) {
                    sh """
                        cd ${APP_DIR}
                        echo "\$HARBOR_PASS" | docker login -u "\$HARBOR_USER" --password-stdin ${HARBOR}
                        docker build -t ${HARBOR}/${REPO}:${TAG} .
                        docker push ${HARBOR}/${REPO}:${TAG}
                    """
                }
            }
        }
	stage('Deploy') {
	    steps {
        	sh """
            		ssh -o StrictHostKeyChecking=no root@192.168.4.176 '
                	docker pull ${HARBOR}/${REPO}:${TAG}
                	docker stop demo-java 2>/dev/null || true
                	docker rm   demo-java 2>/dev/null || true
                	docker run -d --name demo-java --restart unless-stopped \
                    	-p 8081:8080 ${HARBOR}/${REPO}:${TAG}
            		'
        	"""
    	    }
	}	
    }

    post {
        success { echo "✅ 已推送 ${HARBOR}/${REPO}:${TAG}" }
        failure { echo "❌ 失败,往上翻找第一个 ERROR" }
    }
}
