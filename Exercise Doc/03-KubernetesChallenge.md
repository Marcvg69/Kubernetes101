# Kubernetes 101

- Type of Challenge: `Learning and consolidation`
- Duration: `3 days`
- Deadline: `xx/xx/20xx`
- Participant(s): `solo`

## Learning objectives

- Understand how to use Kubernetes resources (Pods, Deployments, Services, ConfigMaps, Secrets).
- Learn to troubleshoot common deployment issues.
- Apply concepts like scaling and inter-service communication.
- Gain experience using `kubectl` and Python to interact with Kubernetes.

All using Kubernetes!

## Mission

Today your mission will be to understand the core concepts of Kubernetes, the architecture of the system, the problems it solves, and the model that it uses to handle containerized deployments and scaling.

Also, make sure you do not forget to learn about the tooling (kubectl, kubeadm, minikube, etc...)

*Hand-on practice is the best way to learn this kind of tool!*

Your goal is to deploy one of your previous projects using Kubernetes. 

You are tasked with deploying a simple web application using Kubernetes. The application consists of two components:
1. A front-end web application 
2. A back-end REST API powered by FastAPI

## Technical requirements

- Deploy both components in a Kubernetes cluster.
- Use ConfigMaps and Secrets to manage configuration and sensitive data.
- Set up a service to enable communication between the front-end and back-end components.
- Ensure scalability by configuring replicas for both components.


## Sample Roadmap
- Step 1: Set Up the Cluster
    -   Ensure access to a Kubernetes cluster (e.g., Minikube, Docker Desktop, or cloud provider).
    - Verify kubectl is configured correctly using kubectl cluster-info.

- Step 2: Create the Back-End Deployment

    - Write a FastAPI app as your back-end for your deployment.
    - Create a Dockerfile for the FastAPI app and build/push the image to a registry.
    - Create a Kubernetes Deployment YAML file for the back-end.
    -Apply the Deployment YAML file using kubectl apply.

- Step 3: Create the Front-End Deployment
    - Write a simple Streamlit app to interact with the back-end API.
    - Create a Dockerfile for the Streamlit app and build/push the image to a registry.
    - Create a Kubernetes Deployment YAML file for the front-end.
    - Apply the Deployment YAML file using kubectl apply.

- Step 4: Configure Services

    - Create a Service for the back-end to expose it within the cluster.
    - Create a Service for the front-end to expose it to external users.
    - Apply both Service YAML files using kubectl apply.
- Step 5: Use ConfigMaps and Secrets
    - Create a ConfigMap to manage environment variables for the FastAPI app.
    - Create a Secret to store sensitive data (e.g., API keys).
    - Update the FastAPI Deployment to use the ConfigMap and Secret.

- Step 6: Test and Troubleshoot
    - Use kubectl to check the status of deployments and services (kubectl get pods and kubectl get services).
    - Access the front-end service and ensure it interacts correctly with the back-end.
    - Debug issues by checking logs using kubectl logs.


## Deliverables

1. Publish your source code on the GitHub repository.
2. Pimp up the README file:
   - Description
   - Installation
   - Usage
   - (Visuals)
   - (Contributors)
   - (Timeline)
   - (Personal situation)


## You got this!

![Boats shiping boats](https://starecat.com/content/wp-content/uploads/this-is-a-ship-shipping-ship-shipping-shipping-ships.jpg)
