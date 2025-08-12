# Jenkins Master Setup

## Creating EKS Cluster on Master Maxchine
```bash
eksctl create cluster --name=jenkins-automation-cluster \
                    --region=us-east-1 \
                    --version=1.33 \
                    --without-nodegroup
```
## Associate IAM OIDC Provider

```bash
eksctl utils associate-iam-oidc-provider \
  --region us-east-1 \
  --cluster jenkins-automation-cluster \
  --approve
```
## Creating Node Groups

```bash
eksctl create nodegroup --cluster=jenkins-automation-cluster \
                     --region=us-east-1 \
                     --name=jenkins-automation-nodegroup \
                     --node-type=t2.large \
                     --nodes=2 \
                     --nodes-min=2 \
                     --nodes-max=2 \
                     --node-volume-size=29 \
                     --ssh-access \
                     --ssh-public-key=eks-key.pub
```

Install and configure SonarQube (Master machine)

```bash 
docker run -itd --name SonarQube-Server -p 9000:9000 sonarqube
```

## Installing Trivy on Master Node

sudo apt update -y
sudo apt-get install wget apt-transport-https gnupg lsb-release -y ## Installing Dependencies
### Add Trivy GPG Key and Repository.
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" | sudo tee -a /etc/apt/sources.list.d/trivy.list
sudo apt update
sudo apt install trivy

## Email Notifications

1. Go to Manage Jenkins Click on Credentials, click on global, create username password credentials. enter email into username and app passowrd (Gmail App Password) into password.
2- Go to Manage jenkins -> System -> Extended Email Notifications and enter smtp.gmail.com into smtp server, 465 port and choose credentials and use SSL.


### Jenkins Plugin Configuration 

1. Install OWASP, SonarQube Scanner, Docker, Pipeline stage view, Blue Ocean Plugin in Jenkins Master

2. Manage Jenkins -> Tools
    2.1. Add Dependency check - > Add OWASP 

### Confugation of SonarQube into Jenkins

Administration -> Users -> Administration -> Generate Token 
Enter Name and expiry and generate 

Now Create Credential into Jenkins
Manage Jenkins -> Credentials -> Global Credential 
Choose Secret Text, Paste Token of Sonaq into secret and give ID SonaqQube

Now SonarQube Token Integrate into Jenkins
Tools -> Search SonarQube Scanner Installation -> Click on Add SonarQube Scanner 
Choose Sonarqube, click install automatically and save

### Configure Github into jenkins
Go to Github Account -> Settings -> Developer Settings -> Personal Access Token -> Generate New Token -> Token Claasic
Now Create Credentials into Jenkins 

### Integrate SonarQube into Jenkins
Go to system -> Sonarqube Installation -> Add SonarQube 
Enter Name, URL of Sonarqube, Coose credentials

### Create Webhook into SonarQube
go to Sonarqube portal -> Configuration -> Create Webhook
Enter Name
Enter Jenkins Webhook URL (Ex. http://100.25.162.27:8080/sonarqube-webhook)
