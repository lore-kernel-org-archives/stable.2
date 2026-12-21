Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842814;
	b=PBfIdf8pugk1UutYXt7sII8AsSL03YdbQuwIYRmJWgtz6/1lJScU3pXWeG8WySiycn7d
	 rGsLdGnXaLHzbEvDKlWI5D4b2jrGNlZ+RJpHqzFFig4ikH8lIJVf6dv8usOh/r8qhKhsw
	 tzUYSJHsntOVJiwhjN2yRTkYRjwhJumZDOo71juKN+T/mpcmYz7hn+XPo4xxrduIntEBN
	 Ny/vnls/Ed9v23YWCmgzE82v7NVx9688496NnCbPVs9SVIeWwU3bbIzF+a//KvnnM2d9x
	 IJIjPZHWXJ2sggwNxIqXsuLCsE9JpLv0I2Eq5pRJXZyF545jmU3DOW5dJopSsq0Bhdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=U4FQP4OoA4Sq5NUh588NpbYDZtao06Hw4K9qmPU1/VQ=;
	b=TO9rVL5FRbFLewzwKfUZ6Q/EUTz72wnZAvQrLG3/MiSolpYfIvyNzLKgDavBBZHiUYTD
	 ozaXxKSpRGzuPOkI5p1jZ6d2MYDXxrEtZo3M4vPCRtquqrbIUvH6fCima6xNnu919I2du
	 lHIleVwwmxoMUB8WfbC4haXiGRpHReGfu7rAnNw2uJqgs+WD46ebkDBwuZN+DNVfx8/Qr
	 5nAcqRnDEASB2Dy1zAdoEXdL0dXUIfAafRIAcOoDUNGkPk5qEqIsqOF/nKAaUVDU/FOuC
	 Ata1x6OezdnkJ7SSbR+bncXSY3tIz7JOcODGDUK54yDYBfgH4xY3phtKRYxdssOtxqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hc0CtAx9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010057.outbound.protection.outlook.com [52.101.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA946606A31A;
	Mon, 21 Dec 2026 08:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA946606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hc0CtAx9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rx81Y8JKRRbxEgfqryh1z43sF6YAJqLT4d/SIJY63Vhi+N5Ict6u5OJmgDbF6rgEK6PeB9zsab8nn9WNZTQn/xPd0E8P4xI6TnUPOTKHtbFYRC2ajx8KeCsTTqCeG8CPFAvYtj9JE7wArd2wwCPPA4QwguBDYrTRba0AcWiMkCpp4GYEJs3zRk9r0Bf5NdxrtDvPsVDVz1egNhwO+2LUn0H5TKgzGFlVPvvpUb5DksIaES6zVg4HX48OTkL3osNDwaE7qvNIm1g779tUIG9wp/JnKRaabf7NWs8TZjQVyVO+rycHUOrlPeI+k3wJyvTEoLFzpkihtO3aSuFoGk35ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U4FQP4OoA4Sq5NUh588NpbYDZtao06Hw4K9qmPU1/VQ=;
 b=shgVkrXGY/MPgj5VgBJcdYiANfuyU5muU6oIoObx9uJrwbFdYSDbdRUbiMwUiS1CbTK8flRJWm9ljaq3YcQfdDgH9X6opMJl6pEaTA65Y5jgiwhweX7+hx8iK5vrLft2uURIB4LJUoGokDDuxm/pYwHwm0waaZkzkXgeJ5PMu1MQq//WtK18t/UnLsRezmNGkUOeu0dX/aAe3VQsTCtG6jtdwCWInlAmgtGJuDzr9a9LVWWbdA4geNuGkYTb7DxIm1CzP9DvmBZVHVz51SkIvoxl9uijdc+fV1cbmvHpJRr5y7oQumLlp4Z7CpMiu8qXK+eI3Bz9rCJe6vsk7wWxVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U4FQP4OoA4Sq5NUh588NpbYDZtao06Hw4K9qmPU1/VQ=;
 b=Hc0CtAx9urFn/vJb99lOr4ZoXkNzbY7aZ3BD8TC/J1Jkh1ypQ/RsvECHKXWW6q5YeWqau5h2KbP8yFd67RZbl/wfJtBHsqdtLXyC9Uq0z7H06eIttcTJ4RR+ulLYH3ueOJjEYpXoT14Ymx4eQT1S/noSV4EsGSRma9rotgp7Gt8=
Received: from PH2PEPF0000385B.namprd17.prod.outlook.com (2603:10b6:518:1::69)
 by CH2PR12MB4213.namprd12.prod.outlook.com (2603:10b6:610:a4::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 21 Dec
 2026 08:46:49 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2a01:111:f403:f910::) by PH2PEPF0000385B.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:46:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:46:48 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:45 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>, Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v4 1/6] thunderbolt: Fix HopID leak in tb_path_alloc() error path
Date: Mon, 21 Dec 2026 14:16:24 +0530
Message-ID: <20261221084645.3177287-1-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|CH2PR12MB4213:EE_
X-MS-Office365-Filtering-Correlation-Id: 63a468b4-969a-494d-b2fd-08df5f3ef374
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	onc9UaDNUaz7qh0BZRPOmMO1FQ4OfB7o3Q9h2Y9nbsrydfyFJx4CR7ppqPx6+ceVj/jv3zSqRIYQ2gJSZmBjnhH6n6MiJaGrRpzZVX1q+1uMK6qSdX3Mdv6GbafvVYTKEBmFzQu88jJuOjmQdwOaDlR6KEL5XUSsaXayalK2NHnLkW+eiS10Qc53fEH90NNkGYAFJv87kxfv8TaacB46xd1GLg0sIz08PU56I0ZZlohGkGxymD2Ex/GppN4vKCpZkepXFrOsOC+GhlPXU5Oq/la+qGBQtCCne35f19WyHkUHG1MyWFTSM0WAGdBZutYeZahFCQjrYrMSRKGA6opd+NRuuO3IygBIdtCrIQ7GJntPGbmVjXVLjG17/v1G7LZRdrJ5IoB7YLlUXi8zcBCaAURzUV5Crj871Eyks20NnBIxnpEkedo9bCDEg6xIt1pU63GT7BLLk78r5bvytlXddTi8rsRPsH/69+eidG5tqpoktcNRaDqMxqQio5WsVANr5R/XKmssQxML6G6yD25Vzylkh1thm3YolIOeEVxoseJFhajPgROjxa2zB6PFB211AWrbBXOxmQE6sSiNeXX27dww4zqlp1kLo3BKZ+LueEm1uFNaokEgFDyKhvhhaug8+FvgT5lgcBpzq9GgzXXzZ/F3J89qUmW+gNAqXf8eFCMxjNMzrG9tGZ0HPzgwpRPC+8k0QCivg1yjMbv6OI9yIA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pp/ghhu3ED6SwTBGuO5srR5rqQL/NSL3uruWY67ERKs2ypvaBYON+fdD4Ojhnnnu14VTKMjA1dLFSENt3rm/PiKOifbw0YPftz755ZckMxBcIzZWgsiaLcsuxOWRLjkUbwYdcxBmSluPo9LyQVVDmgI8gOvGB8DA+9SaHE/6THPzJV2FPNs9ItvMwb6sEk+6VortsN38kYXvYw3GMF5LByfbOFt0KUwT+z8snhCwfafAzGcWDTebqewP8QLLRXBr1+XNUBuTe554g2MllNO/lpWq5mIoP7e/LHWGEBwc8TnRXpV1tgwfxAyCfZT8dp+rptChRrlfiIWpYHFdCF5HW34g8ZteBJZA8jZpZ9BviNqRW/M5bxb2wsPTY7rQk14OlIe+AHNn8aZrD7zGxCAgvqGzM44zVyUgItEU2yiYFKoPEi7iz/T75W67Z9rFGGXk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:46:48.6123
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63a468b4-969a-494d-b2fd-08df5f3ef374
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4213

tb_path_alloc() allocates the input HopID of a hop first and stores it
to path->hops[] only after the output HopID of the same hop has been
allocated too. If that fails tb_path_free() does not know about the
input HopID so it is leaked along with the router reference taken for
it.

This can happen when DPRX negotiation of a DisplayPort tunnel fails and
tb_dp_resource_unavailable() pairs the DP OUT with another DP IN while
the existing tunnel still has the HopIDs of the DP OUT reserved. After
that the leaked HopID of the lane adapter is the one the host router
picks for the next path over the same link, so creating a second
DisplayPort tunnel to that router always fails:

  thunderbolt 0000:c6:00.2: 0:6 <-> 2:10 (DP): not active, tearing down
  thunderbolt 0000:c6:00.2: 2:10: could not allocate DP tunnel
  ...
  thunderbolt 0000:c6:00.2: 2:11: DP OUT resource available after hotplug
  thunderbolt 0000:c6:00.2: 2:11: could not allocate DP tunnel

Commit 9e291fb1ad0d ("thunderbolt: Delay re-pairing DP IN/OUT if DPRX
negotiation fails") avoids the failing allocation in this particular
case but the leak is still there for any caller that asks for a HopID
that is in use.

Fix this by filling in the input side of the hop right after its HopID
has been allocated so that tb_path_free() releases it.

Fixes: 8c7acaaf020f ("thunderbolt: Extend tunnel creation to more than 2 adjacent switches")
Cc: stable@vger.kernel.org
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/path.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/thunderbolt/path.c b/drivers/thunderbolt/path.c
index 89d3046498ce9..c795597ec8a2f 100644
--- a/drivers/thunderbolt/path.c
+++ b/drivers/thunderbolt/path.c
@@ -276,6 +276,11 @@ struct tb_path *tb_path_alloc(struct tb *tb, struct tb_port *src, int src_hopid,
 			goto err;
 		in_hopid = ret;
 
+		/* Record it now so that tb_path_free() releases it on error */
+		path->hops[i].in_hop_index = in_hopid;
+		path->hops[i].in_port = in_port;
+		path->hops[i].in_counter_index = -1;
+
 		out_port = tb_next_port_on_path(src, dst, in_port);
 		if (!out_port)
 			goto err;
@@ -312,9 +317,6 @@ struct tb_path *tb_path_alloc(struct tb *tb, struct tb_port *src, int src_hopid,
 			goto err;
 		out_hopid = ret;
 
-		path->hops[i].in_hop_index = in_hopid;
-		path->hops[i].in_port = in_port;
-		path->hops[i].in_counter_index = -1;
 		path->hops[i].out_port = out_port;
 		path->hops[i].next_hop_index = out_hopid;
 
-- 
2.34.1

