resource "aws_security_group_rule" "nodes_ingress_temp_allow_np" {
  type              = "ingress"
  from_port         = 30080
  to_port           = 30080
  protocol          = "tcp"
  cidr_blocks       = ["10.0.0.0/16"]
  security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
  description       = "Allow np inbound from nodes"
}
resource "aws_security_group_rule" "nodes_ingress_temp_allow_kiali" {
  type              = "ingress"
  from_port         = 31000
  to_port           = 31000
  protocol          = "tcp"
  cidr_blocks       = ["10.0.0.0/16"]
  security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
  description       = "Allow kiali inbound from nodes"
}