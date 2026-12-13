
# NOTE THIS RESOURCE CAN ONLY BE CREATED IN THE US EAST us-east 1

resource "aws_ecrpublic_repository" "public_ecr" {
  provider = aws.us_east_1

  repository_name = var.repository_name

  catalog_data {
    about_text        = var.about_text
    architectures     = var.architectures
    description       = var.description
    logo_image_blob   = filebase64(var.image)
    operating_systems = var.operating_systems
    usage_text        = var.usage_text
  }

  tags = var.tags
}
