provider "aws" {
    region = "us-west-2"
}

resource "aws_instance" "example" {

    ami = "ami-0bdd88bd06d16ba03"
    instance_type = "t2.micro"
    subnet_id = "subnet-08e03c96595840c3d"

  
}


resource "aws_s3_bucket" "example_bucket" {

    bucket = "my-unique-bucket-name-123456"

}


resource "dynamodb_table" "example_table" {

    name         = "eterraform-locks"
    billing_mode = "PAY_PER_REQUEST"
    hash_key     = "KeyID"

    attribute {
        name = "KeyID"
        type = "S"
    }
}

# execute the main.tf configuration before the backend configuration