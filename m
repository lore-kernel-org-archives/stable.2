Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331087;
	b=I4ERXnmjl2r8CWyQBGyzGHJHtnrzeg58SAJC4K2srK7hriOiXaRhTKPjN30ULzcELMJh
	 8WRFZgZGx8EnTuZawBhr1mz3m5gBbVcOnJnbb9T4PFBH5z2h5wS3ZC/JeOiK2PmNHebK7
	 h0lviHxIpubRvYPIYIOMWHN1wXxh9Q6gTfppnTXLEPp9Dvw3e67TzH8J4uafJqKsh2os0
	 MTijI7kZLWfk+2yRUn4kAc2UKcEYl4TEXIvK+0d2BpVmvQ3gxTovRgtIvWOsSpvyLS7V6
	 NlhRknS/w7TGMJRqw1L3Rrp9qti6vLH3aB6/IwTBQwohOhkQV2ieWjH1GQR0okuCciw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331087;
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
	b=dgc0qx7VQCknrhpoyEks5/mAbRXtzBGs43LKd0fLeeqWiqZ3GEkFcXmcGNB5ykS7irui
	 +pWmiaT8pO2o1e9H2gRBsOTDoucfk1MJKbCCTPBxWpHMIvryYPbwUYbraxdCKg/7QYaYv
	 oGjCaLRXWiIkJE0iYIwZINDK/nLCKkpf6fUXOXwf3bW5VjgWZudsahzF39zqfxyqviphu
	 jHuBJFEFPj0ltbdTJn6i8p7hz61ih4pV/axX1nwLtR5Czhw4FlUWxho9HHxQW3ZpNJ68H
	 Fl6HqyaCcKHg8z93SnuTlz925cY7SL/K4cNQNC+Ve3/YOHA3Hq1RaiG9bbiQP8s55Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jbn6iSZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.3
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010003.outbound.protection.outlook.com [52.101.61.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB83E606A321;
	Tue, 15 Dec 2026 10:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB83E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jbn6iSZ0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BNsXLOwD3LCF17OQGMAxWPnNru0Vu9mwjp4Hn8UCKPs0jjdhK0MXVZDTxUMskdtiaCcmNDHDGube7SnPMXbDGbtkreNNVO3kqkZtmBG7QFDDe8DJf30WFCJ0/QF/HjfoxP6d454B7KLlaoPKjfBbCuSVdEHSV+Y1sjqtZaUuHGx30IhaTHOjCdM9G7h49wwjf86lIjXs1O8nxqmYCvHckbNMlSSlC53L1W+G2docR44yVspSk+kxZIpp+ApmTuTRG/sfeeQvxsipMAP8JOv5ddj/Y+JuSte8nqNs5ojlNOiKum6GOhPjgTyJws8G9Td8SWF8NuFPkY+QxLqXKQqj8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idsDUT9L04SlI+Fh4Zy25t11i0icSM0ZcaMPVEwmVKk=;
 b=Kl41HV9zbHSG2r/ywk7U9VbOt8QH4iWnLVq/jsYsByyiuGTr5UC9sdciVXkRIvRCNOJ9lye1/ubDSLOSyNkpQj10hpreAjTTeUaH/PkFdLCR41Bbrav2ZQyy8YrOubM2+MWLE+Cw1Wzzd5QloAW1wDvwcBo8OSpIy9dpITG0IGTqRNvhOiOq+JCkKHNvjAGg7jvx6VN0+Yp6xyurmtsO+tpvi68MKxLVXmth6r87CtwqLbeGlZjFjC9f4Grvh9LoxDI9y96cP8QW/J3lcZghEj//c/kNNzhf0ikLI+LdaHq9dCXioAbd8TwbokzJ6WgLhvBKFZ4uvo6Q9WykLSpWAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=idsDUT9L04SlI+Fh4Zy25t11i0icSM0ZcaMPVEwmVKk=;
 b=jbn6iSZ0Wb2wzEjvTrU3g5PwEdT9CtvNedLJlalrFSiH0Sm63+U83OER7gQhih+bn35oApNLEmIKoh/Uidap3seZKO9yOA6drTw30+09p4p3lGoQKCv0pcJ1mPvZ+dQupjBMGno/a1KQ67Puo7PYgDftm3DeuQAPiO4K5Bvqzro=
Received: from MW4P222CA0010.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::15)
 by DS0PR12MB8480.namprd12.prod.outlook.com (2603:10b6:8:159::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:38:02 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::59) by MW4P222CA0010.outlook.office365.com
 (2603:10b6:303:114::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 10:38:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:38:02 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:37:59 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>, Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v3 1/5] thunderbolt: Fix HopID leak in tb_path_alloc() error path
Date: Tue, 15 Dec 2026 16:07:24 +0530
Message-ID: <20261215103728.2585571-2-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|DS0PR12MB8480:EE_
X-MS-Office365-Filtering-Correlation-Id: a57e8b16-2f5a-409d-bbbc-08df5a977ef6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|3023799007|22082099003|18002099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	C20ECzgHA2M3WEBJG3OVsHs+5XVrDdTKtgkTxyKFqlcetl2gv9Q7g+/ETgxdPrtHH0hLviWkIM00NwgbZf+mrrjrFxmlqR1bF4gef9YUq6YG9LM4taRfuAh43ww46M5y+Ys9pVNAEN9g7wUPbrCHQsePtw6ahcmWvZzSa+x7dYENhupjXOj2nNgQEjw4ryKZF79cZ3fGacyprpu76j0k2Sy2wya33C6JbEabajtmUV6JiF6ZrAMTrgjYJpJnrSsOJEnL4POFqD1Bd+7MOB/OV9gu9jA/XLPuUK5AdLONzzYtwoKH5vOCLElBu93UO/rpmsHaoGJI0piQeCHlDSh6+cDAnaZVFDssiRaZZKLWAde7AtiyG+bB7QeDKioMTOVBtjIGrBVEp0QCfDar2Ikj/d7QIfkNxpR3A7C3uyW/LxKviJvA6NAujW6XQFGVPry1/uzUh+wqIPfOgDQoEqTb2RLq2p0dpLMIdBme+ZVsJhog5VOWxL+cWJlR/zwp6Iafc8ot3ZXN9Qh2Y+jl5XXl1lChGFcOOvoCtIg9nXuHRj0w+ceyBFWL2gdP3u7lkgpcZMWl+ffzUoIRYaVi/rJB4k+48c8fUhSqUYhZCjmfZ0TZyQW+StNMW35f0iApvA6SZfJD2JnRYSm3J8rz1klVwDrXwzfEY3xuzv8b9D5gyixuupZA9LTCY9ZN6JbukDdKBABaoqhpOJ/YY1rhPHzAYQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HuFhXTxMwXueohZFJjTfIRU66Makt6YM7hONf4ZAMfL0R1jKgBpfAb4UMbQVKhjIcSJvKwu6vK5rvXurSUU/P367sRkGrP/FM171wnTyngoGLKPL796iHFXblXBRljrOdacOmO192hYBQFOrodCYO0vInus6PEpA9WliDnPhT1IsK1vpNNef9TQ5VYYw+29WVbW7+dz+nhJa9TuCxXPbew2F0wsOCfA1m33Hfigbj0R/95Y4vPvXYA/Xyp4xSXM5EAdStU2poinDqOUYbbRLd0qQCGieLEE8nN/mgNbBySC+I1Rcy/L9ZZQKlGZvPEx3ZTNvjfjk66jRYuf1YAqj2P0b+h4GgMuA3K5cPLEvnovUI7RkLVDdKo5Yg26U0DKlqL2AESNAYKthupj+WaxRM6NUl3DdG01x3SFHh7GF3sZCH+/B0E43Pt/rZ11sJGSY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:38:02.5262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a57e8b16-2f5a-409d-bbbc-08df5a977ef6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8480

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

