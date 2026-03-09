FROM python:latest

WORKDIR /usr/src

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Install pytest directly
RUN pip install --no-cache-dir pytest

# Copy the rest of the code
COPY . .

# Run the tests when the container starts
CMD ["pytest", "app/test_main.py"]
