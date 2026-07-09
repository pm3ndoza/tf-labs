locals {
  enabled_addons = [
    "vpc-cni",
    "coredns",
    "kube-proxy",
    "ebs-csi-driver",
    "karpenter"
  ]
}
