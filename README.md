\# Flask Contact Management - DevOps Project



\## 1. Introduction



This project consists of developing and deploying a Flask-based contact management application using DevOps practices.



The main objective is to automate the application lifecycle through Docker containerization and a Continuous Integration and Continuous Deployment (CI/CD) pipeline using GitHub Actions.



The application allows users to manage contacts, while Docker Volumes ensure data persistence even when containers are removed or recreated.



\*\*GitHub Repository:\*\*  

https://github.com/CHAIMAAGS31/flask-contact-devops





\## 2. Technologies Used



The following technologies and tools were used:



\- \*\*Python 3.12:\*\* Programming language used to develop the application.

\- \*\*Flask:\*\* Python web framework used to build the contact management application.

\- \*\*Pytest:\*\* Testing framework used to verify application functionality.

\- \*\*Docker:\*\* Used to containerize the application.

\- \*\*Docker Volume:\*\* Used to preserve contact data.

\- \*\*Git:\*\* Version control system.

\- \*\*GitHub:\*\* Used to host the source code.

\- \*\*GitHub Actions:\*\* Used to automate the CI/CD pipeline.

\- \*\*GitHub Container Registry (GHCR):\*\* Used to publish and store the Docker image.

\- \*\*Self-hosted Runner:\*\* Used to execute the deployment job on the local Windows machine.





\## 3. CI/CD Pipeline Architecture



The CI/CD pipeline is implemented using GitHub Actions.



Whenever new code is pushed to the main branch, the following jobs are executed:



1\. \*\*Test:\*\* Installs Python dependencies and runs automated tests using Pytest.

2\. \*\*Build:\*\* Builds the Docker image of the Flask application.

3\. \*\*Publish:\*\* Publishes the Docker image to GitHub Container Registry (GHCR).

4\. \*\*Deploy:\*\* Pulls the published image and deploys the application using a self-hosted runner.



The jobs are executed in sequence to ensure that the application is tested and built before deployment.





\## 4. Docker Containerization and Data Persistence



The Flask application is packaged into a Docker image using a Dockerfile.



The container runs the application on port 5000.



To preserve contact data, a Docker named volume called `contacts\_data` is created and mounted to the `/data` directory inside the container.



The environment variable `CSV\_FILE` is configured to store the contacts in `/data/contacts.csv`.



This ensures that contact data remains available even if the container is removed and recreated.



\*\*Docker Volume:\*\* `contacts\_data`



\*\*Container Data Directory:\*\* `/data`



\*\*Application Port:\*\* `5000`





\## 5. Deployment



The deployment process is automated through the GitHub Actions workflow.



A self-hosted runner installed on a local Windows machine executes the deployment job.



The deployment process performs the following operations:



1\. Pulls the latest Docker image from GHCR.

2\. Ensures that the Docker volume `contacts\_data` exists.

3\. Removes the previous application container if it exists.

4\. Creates and starts a new container using the latest image.

5\. Reuses the existing Docker volume to preserve contact data.



The application is accessible locally at:



`http://localhost:5000`



\*\*Note:\*\* The self-hosted runner, Docker Desktop, internet connection, and local machine must be available for deployment to run.







\## 6. Testing and Validation



The application is tested using Pytest.



The test suite verifies the main functionalities of the Flask contact management application.



The tests are executed locally using:



```bash

python -m pytest -v

```



The same tests are also executed automatically in the GitHub Actions CI/CD pipeline.



All four application tests passed successfully.



The deployed application was also verified by checking that the contacts were displayed correctly and remained available after container recreation.





\## 7. Difficulties and Solutions



During the development and deployment process, we encountered several technical issues:



\### 1. Docker Hub 504 Gateway Timeout



\*\*Problem:\*\* A temporary gateway timeout occurred while downloading a Docker BuildKit image.



\*\*Solution:\*\* We retried the GitHub Actions workflow, and the build completed successfully.



\### 2. PowerShell Execution Policy Error



\*\*Problem:\*\* PowerShell prevented the execution of scripts on the self-hosted runner.



\*\*Solution:\*\* We configured the execution policy for the current user using `RemoteSigned`.



\### 3. GHCR Authentication Error



\*\*Problem:\*\* The deployment job encountered an authentication error when accessing the public Docker image.



\*\*Solution:\*\* We removed the unnecessary GHCR login step from the deployment job because the image was public.



After applying these solutions, the CI/CD pipeline completed successfully, including the deployment job.





\## 8. Project Screenshots



The following screenshots demonstrate the Docker configuration, data persistence, CI/CD pipeline, Docker image publication, and successful application deployment.



\### Docker Volume and Data Persistence



!\[Docker Volume List](screenshots/01-docker-volume-list.jpg)



!\[Docker Volume Details](screenshots/02-docker-volume-inspect.jpg)



!\[Docker Volume Mount](screenshots/04-docker-volume-mount.jpg)



!\[Container Recreation](screenshots/05-docker-container-recreation.jpg)



!\[Data Persistence Test](screenshots/06-docker-persistence-test.jpg)



\### GitHub Actions CI/CD



!\[GitHub Actions Success](screenshots/07-github-actions-success.jpg)



\### Docker Image Publication



!\[GHCR Public Package](screenshots/08-ghcr-public-package.jpg)



!\[GHCR Login Error](screenshots/10-error-ghcr-login.jpg)



\### Application Deployment



!\[Deployed Flask Application](screenshots/09-deployed-app.jpg)





