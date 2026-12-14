Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245253;
	b=GN0A2oPktLlgN7tlIZFR2bG+ZvfT0dUVTbAHnFANo6ksrq6qbC0FEsK9xjasVZ+3z+xh
	 NpnpcYQOGpWP6rbKoRitKLOOlf4HBkAUzRA/t2Tmnyf8fatn4URJavmqnSZBxdow0v2pz
	 9XNAXS45ksqdl7WJcveFYFhWgBHmsnP0Ruz2RuHRj3Tm/7AbOzo7tPZ0QmyzjlRs2A6os
	 1Ysy0kTYXHB+hyj8oH+OKVWojhRExsxneNFpTho6czsmW+/A3pTfajwnFossuaRp4Q7Vf
	 pgwD6j0WIGqP0Qc8QIaD1O0QAieABzsZxjSORf8+62LEu7dLYWX7DqiTsEpbURpkZFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245253;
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
	bh=idsDUT9L04SlI+Fh4Zy25t11i0icSM0ZcaMPVEwmVKk=;
	b=dncUH0gQ4XU4KIBFSU4GDKDj+vAeAiP/zI4zpDZigpTTiyDwSpm1DenXevnYvzLI8aJB
	 pPEnUHMhy4UFZi3C0croEKcHjqbJT/oPG7n5JQVguSoIFjEmxq4NzznIshdnO1K6On3LT
	 PMBY8a2DTZ1qIK9eXYIJch9NWgG8oxH+lZSiGWpu1P9LSgLjZQg8eSesLGQ2CGnXfRNj5
	 iz5YjEont1eIHCYUZpRarJBuyASGl/jF9b2+jzi3ANFkR6xwIwLKHyTWzTIvkoNdPB4s6
	 I2K/i+kWuou6XbqnT+KbGhrNvweS+HlI5zNQa39pu7t3yJhtFfuYekm4isotVwUhqmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dMvpNgma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.60
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011060.outbound.protection.outlook.com [40.93.194.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F38606A6B3;
	Mon, 14 Dec 2026 10:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F38606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dMvpNgma
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yRkfvmKBeTX4glORdGLGFjVKEW7L+e5rgu1yVK2HIHWBhtrQHGDo1CwCNtLl8OnwHlkHGAGmyssftVGPB4eQ5Nd4MdxThMKLJPHYJkE8W+NnlStsTUkqA8H+wshhkNWmhVRHg0XSUhC5UFlLboSuEA0bjBAi1Z25BKEkMV/NFPBM2o0jilpwEzx5MkHHaLTtlr6micblTFvj7EBJpgU0j2cyNT3SQBUVy8LaDj8tNMR21kQO21YwYM6GGjBtrb11BN/n2oSq+E6ne/EeYrseIfMB80vx5Vj92lq2bjndYiCk9Hji9BsIGhko6anAcxCbpHN6ZWte2xp7vGnqjmhkng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idsDUT9L04SlI+Fh4Zy25t11i0icSM0ZcaMPVEwmVKk=;
 b=vFFoucOsxUyPFxxaOwOOD1+xCUKsVu/gWQGxgALlOHK0NDjz0ophCdeH746h0v1mDXZNks5NbCVWp0ZiDBEOnBhwwn7y+BLnx0iO2oa/Yxj+4/fPGKaPlMJ7n17bscRk8JGQTi/k8ToBqL0u25iNDZ4d0bkVDN4lLkalpjkXqv8rdrO1xmfH1Y9zYgJGYGB2ZVfZIZBcl2YPcsRjklONYMDANdWgMDKEDxNAuSP5EEq5mX69DN0NszitRz/u5+5s6cjmpGqWtBMOGMB3hDmpgi6gi7QgBKjy5MERpKv2ohI6Yequ7ZKY76SXIO02widb9UUQ80nFHHBgWzTB8ahjGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=idsDUT9L04SlI+Fh4Zy25t11i0icSM0ZcaMPVEwmVKk=;
 b=dMvpNgmaI8KtoJwWTdLbCmY9i9XDHAD3E8iurAfucaSH2kCT1ruFnP56exxR6L9ERCoNOqd26U0+onG+P1KLb2uvUIMc7YU74DPlOFom+x1XvNUpLeYAXvN9BCKN7bX6oM1J82A0M6+h80/vrMfkLJCZihsIywSUt8Ik1kYwXQ0=
Received: from CH0P223CA0020.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::10)
 by BY5PR12MB4260.namprd12.prod.outlook.com (2603:10b6:a03:206::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 10:47:25 +0000
Received: from BL2PEPF000352D5.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::40) by CH0P223CA0020.outlook.office365.com
 (2603:10b6:610:116::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 10:47:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D5.mail.protection.outlook.com (10.167.254.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:47:25 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:47:22 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>, Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v2 1/4] thunderbolt: Fix HopID leak in tb_path_alloc() error path
Date: Mon, 14 Dec 2026 16:16:30 +0530
Message-ID: <20261214104633.2490836-2-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D5:EE_|BY5PR12MB4260:EE_
X-MS-Office365-Filtering-Correlation-Id: a896b2fa-b6e5-470c-0e32-08df59cfa3ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|261028144727099003|10067099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	z8bfaBeh4TG9rFeUElN9r1JddC+bI6tQEy9kOc3Qmtk/bTGbHDWfVp1LpTUkiaiUbMaHVC2SbTH2DniSWqZ1j+g5+d+nLLygXwFM6Wt/hbIVgCIlDucgt5u3wfLTcm15heQWckdan4H8ydMEuc09XIk3E+GIWyxGUijBuDgxR3uFGgvAV4bZ8bs/UWHG3Avebzb/lP4bmrt6AStnX8bCbbveOw9vsVD+oxxagnAddQCGsj22KNLURK1bITsfD/LORoKiIWTLP4znNMm0u1C2FniA43susg7S37xXkIzs7I6HcD6W7vdNyD1hO3oSfxfLp5Ild95vQ9NhTP/2MUJO5atnpSd+XLainbF/Sfg2Mbyb2VwXjm+IRIgOvGf/5yTLs7OT2nk91bfQiSzsVi5Op7DLX+y2wSJZ4qThw5hh8/La/TwqRcL8sHg97nq0ISSzlZRclZaZRKAPTueOIb38iM65pVDyr76qOUaszPgMM0FLVZxy30cV11bMi3WxeEaoXi389Q3GQiDVUtEBQpqB+9L+wqwwhbJjeV5B+eYM1Otz6f5rEd+LDfeGHtueLu8MNM2qT6L+XzI5lwEgTOXbYWlE0+rouCFrwjGUxWARXQ8E1y+DlrEoaHH/Lrfy4bZCMmHnHW8gGwSqjzZlXt2zEnriUHZHJE9MGH9Pv18B6H41kpJVyHPB0Dg3mqua+GiWMcaFxP+z4BXU1qWE2XLMKw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yiyV6+mcBES6p3e+oWwVt16vXEZ9kKT/yId3f1W/gBH9cJmYpT8g9cXhCAzK3PjIPOFB7SqQFVZNiJZjFi5C2TSuaq/gMUE+1ZPvFAsxCnTtE7xn8J4qfkEaTjOIPN3qLIPfjID9w1vWhi/HDIdYoOLM35+EeMzBsiIRPMqW6Ut9GcsQRCPZqmM/i1eAc4aINhgq0tBqTWHET0oO+UAqL5yDmS82jLl0FraBNLxoW25nwwLzHB4BIPQ+nhJ9z7+JkLpdvG0rIgFrTP5TJ8s348yoo0H6V6WsIBEpTtrH4oSMWW9/5x9lkBb+JXrAS4lpzJAaVMtDO0S3bXylvFqumEBKjZT+TSRr31T0+Q1HLXvQzibnl/GvQKjUw8mBJc6kza6zWl/nn7Tr20Gi6xrUmRN/fNDq25JN5Zje3hwdzIJH7gZcThrcFy00QwYFHtir
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:47:25.2577
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a896b2fa-b6e5-470c-0e32-08df59cfa3ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4260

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
index 89d3046498ce..c795597ec8a2 100644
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

