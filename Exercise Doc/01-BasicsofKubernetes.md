# Basics of Kubernetes

[Kubernetes](https://kubernetes.io/), also known as K8s, is an open source system for automating deployment, scaling, and management of containerized applications in different kinds of environments like physical, virtual, and cloud-native computing foundations.

## What is Kubernetes?

Kubernetes is a container orchestration tool that enables developers and DevOps teams to manage containers at scale. It ensures that your application runs reliably, is always available, and can scale seamlessly to meet user demands.

Key Features:
- **Automated container deployment and management**
- **Load balancing and service discovery**
- **Self-healing capabilities** (restarts failed containers, replaces unresponsive instances)
- **Automated scaling** (both horizontal and vertical scaling)
- **Rolling updates and rollbacks** to ensure zero-downtime deployments
- **Persistent storage orchestration** (works with local storage, cloud providers, and network storage)

---

## Installations for Kubernetes

Here's how you can set up Kubernetes and `kubectl` (the Kubernetes CLI) on macOS, Linux, and Windows.

### macOS Installation
- **Install Homebrew** (if not already installed):
  ```bash
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  ```
- **Install kubectl**:
  ```bash
  brew install kubectl
  ```
- **Install Minikube** (a local Kubernetes cluster):
  ```bash
  brew install minikube
  ```
- **Start Minikube**:
  ```bash
  minikube start
  ```

You’ve got three separate issues mixed together:

1) Wrong binaries / paths on Apple Silicon

You installed Homebrew to /usr/local (Intel path). On M1/M2, the native Homebrew lives in /opt/homebrew.

Minikube warned it’s the amd64 binary; you want arm64.

Your kubectl is the one bundled with Docker Desktop (/Applications/Docker.app/...), not the Homebrew one.

Fix (quick + safe)

A. Use the arm64 minikube you downloaded

# replace minikube with the arm64 binary you downloaded
chmod +x ~/Downloads/minikube-darwin-arm64
sudo mv ~/Downloads/minikube-darwin-arm64 /usr/local/bin/minikube
# verify it's arm64:
file /usr/local/bin/minikube


B. Point kubectl to Homebrew’s kubernetes-cli (or keep Docker’s and accept it)

# if you want Homebrew kubectl to win:
brew link --overwrite kubernetes-cli
# verify which one you’ll use
which kubectl
kubectl version --client


Tip: If you want a fully clean Apple-Silicon setup later, install native Homebrew too:

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"


Then reinstall minikube and kubernetes-cli from /opt/homebrew.

2) Minikube driver problem (Parallels vs Docker)

Minikube auto-picked the parallels driver and failed (exit status 255). Since you have Docker Desktop, just use the docker driver.

# make sure Docker Desktop is running first
open -a Docker

# start minikube with Docker driver
minikube delete -p minikube || true
minikube start --driver=docker

# (optional) pin a specific K8s version that’s well supported
# minikube start --driver=docker --kubernetes-version=v1.30.0


If you ever want to make that default:

minikube config set driver docker

3) kubectl “localhost:8080 refused”

That means there’s no current cluster context. After minikube starts, set/use the context:

# ensure kubeconfig is set to minikube’s cluster
minikube update-context
# or explicitly
kubectl config use-context minikube

# sanity checks
minikube status
kubectl cluster-info
kubectl get nodes -o wide
kubectl get pods -A

Quick end-to-end checklist

Replace minikube binary with arm64 (or reinstall via /opt/homebrew).

Ensure Docker Desktop is running.

minikube start --driver=docker

minikube update-context (or kubectl config use-context minikube)

Test:

kubectl create deployment hello --image=nginx
kubectl expose deployment hello --type=NodePort --port=80
minikube service hello --url


That should get you from “connection refused” to a working local cluster fast. If anything errors, paste the output of:

minikube status
minikube logs --file=logs.txt
kubectl config get-contexts
which kubectl && kubectl version --client
file /usr/local/bin/minikube


### Linux Installation
- **Install kubectl**:
  ```bash
  curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
  chmod +x kubectl
  sudo mv kubectl /usr/local/bin/
  ```
  Verify the installation:
  ```bash
  kubectl version --client
  ```
- **Install Minikube**:
  ```bash
  curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
  sudo install minikube-linux-amd64 /usr/local/bin/minikube
  ```
- **Start Minikube**:
  ```bash
  minikube start
  ```

### Windows Installation
- **Install kubectl**:
  - Download the `kubectl` binary from the [Kubernetes Releases Page](https://kubernetes.io/releases/download/).
  - Add the binary to your system's PATH.
  - Verify installation:
    ```cmd
    kubectl version --client
    ```

- **Install Minikube**:
  - Download the Minikube installer for Windows from the [official website](https://minikube.sigs.k8s.io/docs/start/).
  - Run the installer and follow the on-screen instructions.
  - Start Minikube:
    ```cmd
    minikube start
    ```

### Common Configuration Across All Platforms
- Verify your cluster is running:
  ```bash
  kubectl cluster-info
  ```
- Test with a sample pod:
  ```bash
  kubectl run hello-world --image=nginx --port=80
  kubectl get pods
  ```
- Access Minikube’s dashboard:
  ```bash
  kubectl get pods
  ```

For detailed platform-specific instructions, visit:
- [Install kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl/)
- [Install Minikube](https://minikube.sigs.k8s.io/docs/start/)

---

## Kubernetes vs Docker

| **Feature**           | **Kubernetes**                              | **Docker (Standalone)**                     |
|-----------------------|--------------------------------------------|--------------------------------------------|
| **Purpose**            | Orchestrates containers across multiple hosts | Manages containers on a single host         |
| **Scaling**            | Scales applications dynamically across clusters | Requires manual setup or Docker Swarm       |
| **Resilience**         | Self-healing, fault tolerance, and replication | Limited to container restart on failure     |
| **Networking**         | Built-in service discovery and load balancing | Networking managed per container or Swarm   |
| **Ecosystem**          | Integrates with a variety of tools (e.g., Helm, Prometheus) | Limited to Docker ecosystem                |
| **Use Case**           | Enterprise-grade applications requiring high availability | Local development and small-scale apps      |

> **Note**: Kubernetes and Docker are not mutually exclusive. Docker is often used as the container runtime within Kubernetes clusters.

Let's see an example: Now assume that you've containerized the application using Docker and deployed it on AWS.

![docker-example](https://www.freecodecamp.org/news/content/images/2020/07/food-suggestion-application-single-instance.svg)

If the application goes down for any reason, the users lose access to your service immediately.

To solve this issue, you can make multiple copies or replicas of the same application and make it highly available.

![scaling-example](https://www.freecodecamp.org/news/content/images/2020/07/food-suggestion-application-multi-instance.svg)

Even if one of the instances goes down, the other two will be available to the users. Assume you application becomes a huge success and you need 50 replicas of your application running continuously. Even if there is a sudden rise in the user count, the server needs to be scaled up automatically.

You just tell your needs to Kubernetes and it will do the rest of the heavy lifting for you.

![example-kubernetes](https://www.freecodecamp.org/news/content/images/2020/07/kube-representation.svg)

Source: [The Kubernetes Handbook – Learn Kubernetes for Beginners](https://www.freecodecamp.org/news/the-kubernetes-handbook/)

## Main Use Cases of Kubernetes

- **Microservices Architecture**
  - Simplifies deploying, managing, and scaling multiple independent services.
  - Use Case: Companies like Netflix use Kubernetes to orchestrate thousands of microservices.

- **Continuous Deployment (CD) and Integration (CI)**
  - Automates rolling updates, rollbacks, and seamless integration with CI/CD pipelines.
  - Tools like Jenkins, ArgoCD, and GitOps methodologies thrive with Kubernetes.

- **Hybrid and Multi-Cloud Deployments**
  - Kubernetes abstracts the underlying infrastructure, making it easier to run workloads across on-premise and multiple cloud providers.
  - Use Case: Retail companies using both AWS and GCP for redundancy.

- **Big Data and AI/ML Workloads**
  - Kubernetes supports distributed computing frameworks like Apache Spark and TensorFlow, allowing seamless scaling for data pipelines and training models.

- **Edge Computing and IoT**
  - Applications running on edge devices can use Kubernetes for deployment and management of containerized workloads.

---

## Applications of Kubernetes

- **E-Commerce Platforms**: Handles traffic spikes during sales events.
- **Video Streaming Services**: Ensures availability and scalability for millions of users.
- **Healthcare Systems**: Orchestrates secure and scalable apps for patient data management.
- **Gaming Backends**: Maintains multiplayer game server availability under varying loads.

## Alternatives to Kubernetes
Kubernetes faces competition from various alternatives, including both open-source solutions and platform-specific offerings. Some notable contenders include:

- Apache Mesos
- HashiCorp Nomad
- Docker Swarm
- Amazon ECS

While each of these orchestrators comes with its own set of advantages and drawbacks, Kubernetes stands out as the most widely adopted and popular choice in the field.





## Learning objectives

- Be able to understand what is Kubernetes
- Be able to understand the Kubernetes' basic vocabulary
- Be able to use the Kubernetes' basic commands
- Be able to create, monitor, and deplor a Kubernetes cluster
- Know the differences between stateless and statefull applications

## Get started 

- [Introduction to Kubernetes (DataCamp Course)](https://app.datacamp.com/learn/courses/introduction-to-kubernetes)
- [6 interactive labs on the basic k8s modules](https://kubernetes.io/docs/tutorials/kubernetes-basics/).


Once you finish with the modules, move on to the next chapter! You will explore how to interact with Kubernetes through their Python client. 

For extra practice, feel free to try [these exercises](https://github.com/datamindedacademy/kubernetes_academy_course) prepared by DataMinded, a Leuven based data engineering consulting company.

or, check out this [small Demo to show how to deploy on Kubernetes](https://github.com/GraphtyLove/kubernetes-demo?tab=readme-ov-file).

## Additional Resources

- [Kubernetes Official Docs](https://kubernetes.io/docs/)
- [Kubernetes Tutorial (GeeksforGeeks)](https://www.geeksforgeeks.org/kubernetes-tutorial/)
- [Kubernates Playground Sandbox (GitHub Codespaces)](https://playground.kcdlahore.org/)
- [Kubernetes Basics by Kubernetes.io](https://kubernetes.io/docs/tutorials/kubernetes-basics/)
- [Katacoda Kubernetes Playground](https://www.katacoda.com/courses/kubernetes)
- [Awesome Kubernetes](https://github.com/ramitsurana/awesome-kubernetes)
- [Kubernetes Examples](https://github.com/kubernetes/examples)