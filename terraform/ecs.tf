# -------------------------
# ECS Cluster
# -------------------------
resource "aws_ecs_cluster" "main" {
  name = "simpletime-cluster"
}

# -------------------------
# Task Definition
# -------------------------
resource "aws_ecs_task_definition" "app" {
  family                   = "simpletime-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = data.aws_iam_role.ecs_execution_role.arn

  container_definitions = jsonencode([
    {
      name  = "simpletime"
      image = "hashmi437/simple-time-service:latest"

      portMappings = [
        {
          containerPort = 8080
          protocol      = "tcp"
        }
      ]

      essential = true
    }
  ])
}

# -------------------------
# ECS Service
# -------------------------
resource "aws_ecs_service" "app" {
  name            = "simpletime-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count   = 2
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = [
      aws_subnet.private_1.id,
      aws_subnet.private_2.id
    ]
    security_groups = [aws_security_group.ecs_sg.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.app_tg.arn
    container_name   = "simpletime"
    container_port   = 8080
  }

  depends_on = [
    aws_lb_listener.http_listener
  ]
}
