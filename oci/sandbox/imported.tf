# Network

import {
  to = module.vcn.oci_core_vcn.vcn
  id = "ocid1.vcn.oc1.iad.amaaaaaawrjyqsqaxiow76zirdxaa3w73erxw7d6salrjmyfohmqfyihhx5a"
}

import {
  to = module.vcn.oci_core_default_security_list.lockdown[0]
  id = "ocid1.securitylist.oc1.iad.aaaaaaaawaiy2odrkmyq43j47rtb4p2ajqr5qz4my745osugxr3kkta6p3gq"
}

import {
  to = module.vcn.oci_core_internet_gateway.ig[0]
  id = "ocid1.internetgateway.oc1.iad.aaaaaaaaq3u36y75g6mtjfo5iril52pbridyh7oviplzhbovarnkn7sjmlta"
}

import {
  to = module.vcn.oci_core_nat_gateway.nat_gateway[0]
  id = "ocid1.natgateway.oc1.iad.aaaaaaaahiguwox3p5giykgjf5sxnqpfyqfomxcu26lpcemdtkxohjdb3c7q"
}

import {
  to = module.vcn.oci_core_service_gateway.service_gateway[0]
  id = "ocid1.servicegateway.oc1.iad.aaaaaaaa2gtrc2t7l7cu7fqoqurvgpnqbboje3xsknlrvyluqqynh2xik7gq"
}

import {
  to = module.vcn.oci_core_route_table.ig[0]
  id = "ocid1.routetable.oc1.iad.aaaaaaaajrpwwlcpotwb5ge4wyluvwwg6lzspiswxut2z7ra22c3kbwyxdba"
}

import {
  to = module.vcn.oci_core_route_table.nat[0]
  id = "ocid1.routetable.oc1.iad.aaaaaaaaqzzix3fsftrsppzo2l6ftca6e4xllmscsvazkub6kw3nndkqxola"
}

import {
  to = module.vcn.oci_core_route_table.service_gw[0]
  id = "ocid1.routetable.oc1.iad.aaaaaaaa3agqwtifpvmpawlqjg63qf4fljzudh7le3wpuu6xy6eevfnd4fra"
}

import {
  to = oci_core_security_list.private_subnet_sl
  id = "ocid1.securitylist.oc1.iad.aaaaaaaalv62oebjj3egof7kpivljaog4f4iel7ddnd6tbtf3tnuje5birnq"
}

import {
  to = oci_core_security_list.public_subnet_sl
  id = "ocid1.securitylist.oc1.iad.aaaaaaaaes53mxarcdu66hvhkydmehn5ijkdsd34dexg44lc2nllvzxge6ca"
}

import {
  to = oci_core_subnet.vcn_private_subnet
  id = "ocid1.subnet.oc1.iad.aaaaaaaahvk3e26t4c5lux2bdssozs4rwpbxhks6d3ybwocol3lsadegipqa"
}

import {
  to = oci_core_subnet.vcn_public_subnet
  id = "ocid1.subnet.oc1.iad.aaaaaaaa3rxdaoahh2c3lcom7yjca2pv4iehwdsnybygowo5fyghyicom7mq"
}

import {
  to = oci_core_network_security_group.k8s_apiserver
  id = "ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa"
}

import {
  to = oci_core_network_security_group.k8s_nodes
  id = "ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q"
}

# Network security group rules

import {
  to = oci_core_network_security_group_security_rule.ingress_apiserver_workers
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/BCF1A3"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_apiserver_controlplane
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/8B5A1E"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_apiserver_home
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/8F89FD"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_apiserver_path_discovery
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/3B68C0"
}

import {
  to = oci_core_network_security_group_security_rule.egress_oke
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/5FBD06"
}

import {
  to = oci_core_network_security_group_security_rule.egress_services_icmp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/351DA0"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workers_tcp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/96A9AA"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workers_icmp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaajquh4wb2brvg3urylzgqmtxcob3kg5csx33ao62gznvnofeooaoa/securityRules/414588"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_worker_nodes
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/18FE18"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_controlplane
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/91E2A7"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_icmp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/419474"
}

import {
  to = oci_core_network_security_group_security_rule.ingress_loadbalancer_tcp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/9DB6CB"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workernodes
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/B2A5C0"
}

import {
  to = oci_core_network_security_group_security_rule.egress_icmp
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/7AF3EC"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workers_oke
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/779615"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workers_kubeapi
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/EEB833"
}

import {
  to = oci_core_network_security_group_security_rule.egress_workers_controlplane
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/3260E9"
}

import {
  to = oci_core_network_security_group_security_rule.egress_internet
  id = "networkSecurityGroups/ocid1.networksecuritygroup.oc1.iad.aaaaaaaaarlbo4eq7r4yrvyttkhi5rmlbkyjwwpwmo3jttywrvky4ctz3e3q/securityRules/92E50F"
}

# OKE

import {
  to = oci_containerengine_cluster.k8s_cluster
  id = "ocid1.cluster.oc1.iad.aaaaaaaax2ulxgekqrabf4obt63p3s2icebtsvacyzzekuivsckohnyqw6ia"
}

import {
  to = oci_containerengine_node_pool.k8s_arm_node_pool
  id = "ocid1.nodepool.oc1.iad.aaaaaaaap2gxdttgxisgag36xupwwnga7vsj43ub6kdcuop3nnq4lyxlh2wa"
}

# IAM

import {
  to = oci_identity_tag_namespace.oke
  id = "ocid1.tagnamespace.oc1..aaaaaaaaop6bioqnur2lomb7oxm6ocn4cov5frvof7flyjnne2owcbfivjca"
}

import {
  to = oci_identity_tag.oke_node
  id = "tagNamespaces/ocid1.tagnamespace.oc1..aaaaaaaaop6bioqnur2lomb7oxm6ocn4cov5frvof7flyjnne2owcbfivjca/tags/node"
}

import {
  to = oci_identity_dynamic_group.oke_nodes
  id = "ocid1.dynamicgroup.oc1..aaaaaaaasb7zdyibru7vbblpyxlgxdgwyri65sor2enpj5cvzdynqmqr5zcq"
}

import {
  to = oci_identity_policy.cnpg_backups_bucket_access
  id = "ocid1.policy.oc1..aaaaaaaabjw2tvvulgeu4r6jpdqtsjf7kyes64gohmrk5f26vwgm6sr3i62a"
}

import {
  to = oci_identity_policy.grafana_policy
  id = "ocid1.policy.oc1..aaaaaaaavjwoxphs7tf5yruhypypbx7tmkicjhjaiseksq7pj2k3oma6yjxa"
}

import {
  to = oci_identity_policy.group_wishlist_uploads_bucket_access
  id = "ocid1.policy.oc1..aaaaaaaar7tdcgspanmbesvckxequ3qz3t6ou37x2q3c2mrwmvtm35ilgkdq"
}

import {
  to = oci_identity_policy.objectstorage_lifecycle_service
  id = "ocid1.policy.oc1..aaaaaaaakpuqpf4fjbqs3x5xhwy2zkxcpambc6xojb6s7xysc67myenrgfla"
}

import {
  to = oci_identity_policy.oke_backups_bucket_access
  id = "ocid1.policy.oc1..aaaaaaaarl4yk2hs2kxtq7amf4p64xtnwb3nx3ex2en5mszu7jhopfnoj47a"
}

import {
  to = oci_identity_policy.autoscaler_manage_nodepools
  id = "ocid1.policy.oc1..aaaaaaaambsoms3rvrjpcme7utssl67pwwnzxv7q5mlv33tzwzbyjph6n2iq"
}

import {
  to = oci_identity_user.cnpg_backups
  id = "ocid1.user.oc1..aaaaaaaay5zawd2ignwg3nbbahbctlvy5ehai5cyqo2vkntrshrn2nusuxpq"
}

import {
  to = oci_identity_group.cnpg_backups
  id = "ocid1.group.oc1..aaaaaaaatdtbi455cbqmk6mdoo4ue72tgjdz3asespbux7folqnjyemjrszq"
}

import {
  to = oci_identity_user_group_membership.cnpg_backups
  id = "ocid1.groupmembership.oc1..aaaaaaaamk36ncpkipzilujkaf3pbtev3hm34zlemfqikwik6qxnxucqrxhq"
}

import {
  to = oci_identity_user.group_wishlist_uploads
  id = "ocid1.user.oc1..aaaaaaaaaxd7riq2p7h5pswpu5hxozwzalrthdz3vzy74hqseebntgu5npoq"
}

import {
  to = oci_identity_group.group_wishlist_uploads
  id = "ocid1.group.oc1..aaaaaaaa7z7w5soc7w4ei6ctieg5zwqz2gynne5a5skbfnhg6ftnwcw6dzja"
}

import {
  to = oci_identity_user_group_membership.group_wishlist_uploads
  id = "ocid1.groupmembership.oc1..aaaaaaaauujssq6mlnoeydll5jf4okzabgaua77kbkine3xshx4sapqjnlbq"
}

# Object Storage

import {
  to = oci_objectstorage_bucket.backups
  id = "n/idgzqxyicvo1/b/benkonicek-backups-us-ashburn-1"
}

import {
  to = oci_objectstorage_object_lifecycle_policy.backups_lifecycle
  id = "n/idgzqxyicvo1/b/benkonicek-backups-us-ashburn-1/l"
}

import {
  to = oci_objectstorage_bucket.cnpg_backups
  id = "n/idgzqxyicvo1/b/sandbox-oci-bk-cnpg-backups"
}

import {
  to = oci_objectstorage_bucket.group_wishlist_uploads
  id = "n/idgzqxyicvo1/b/sandbox-oci-bk-group-wishlist-uploads"
}

import {
  to = oci_objectstorage_object_lifecycle_policy.group_wishlist_uploads_lifecycle
  id = "n/idgzqxyicvo1/b/sandbox-oci-bk-group-wishlist-uploads/l"
}

import {
    to = onepassword_item.cnpg_backups_oci
    id = "vaults/kizqh3o5utg2qd3sntzcpjqblm/items/uspti3pvycdfb6pkbqsbmxaaeu"
}
import {
    to = onepassword_item.group_wishlist_uploads_oci
    id = "vaults/kizqh3o5utg2qd3sntzcpjqblm/items/lfmy335pqoulf66mgqv2w2ddfq"
}
