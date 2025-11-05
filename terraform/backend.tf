terraform {
  backend "s3" {
    bucket = "my-unique-bucket-name-123456"
    region = "us-east-1"
    key    = "kumarreddy/terraform.tfstate"   
    dynamodb_table = "eterraform-locks" 
  }
}

# execute the backend configurationafter the execution of the main configuration.