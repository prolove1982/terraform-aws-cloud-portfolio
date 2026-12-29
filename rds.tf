resource "aws_db_subnet_group" "flask_db_subnet_group" {
  name       = "flask-db-subnet-group"
  subnet_ids = [aws_subnet.private1.id, aws_subnet.private2.id]

  tags = {
    Name = "Flask-DB-Subnet-Group"
  }
}

resource "aws_security_group" "rds_sg" {
  name        = "Flask-RDS-Security-Group"
  description = "Allow MySQL access from Flask EC2 instances"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Allow MySQL traffic from Flask"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.cidr_block_allowed]
  }

  tags = {
    Name = "Flask-RDS-SG"
  }
}

resource "aws_db_instance" "flask_db" {
  identifier                  = "flask-mysql-db"
  allocated_storage           = 20
  storage_type                = "gp3"
  engine                      = "mysql"
  engine_version              = "8.4"
  instance_class              = "db.t3.micro"
  engine_lifecycle_support    = "open-source-rds-extended-support-disabled"
  username                    = "dbadmin"
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.flask_db_subnet_group.name
  vpc_security_group_ids      = [aws_security_group.rds_sg.id]
  skip_final_snapshot         = true
  publicly_accessible         = false
  backup_retention_period     = 0
  deletion_protection         = false

  tags = {
    Name = "Flask-DB-Instance"
  }
}
