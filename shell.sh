# Log in to your container registry
docker login

# -- Build and push the backend image --
# Replace 'your-username' with your actual Docker Hub username or registry path
cd backend
docker build -t your-username/book-app-backend:v1 .
docker push your-username/book-app-backend:v1
cd ..

# -- Build and push the frontend image --
cd frontend
docker build -t your-username/book-app-frontend:v1 .
docker push your-username/book-app-frontend:v1
cd ..
