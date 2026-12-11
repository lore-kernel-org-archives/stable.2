Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167401;
	b=JchacKqZPvmNwQ8Z4ppqV60MryHtBNGhD/ZzQ3cdlFTblb/BB77R3Nurs3REzFfEzDa3
	 w7AEsnXheQ/PYYZQHk3kwgTiD0gNquyhYl1BiR4+2mYkx8SEBtk2mA44+BBO+tDbzmJki
	 aNaCaz2Hqw7tRY5/adsspHaMt3pVIk9m0kYwwZxUvsX7bP5OzW9AoipYNapwq9n5yVYf/
	 AghfCMWNrJNFKX0YWbzFHXlFdT3WyNDJOVwknYSGOETeX97etMGFd2FYx+esT46MnkHbY
	 3ytGu15iNmYvggKUtcw90RSqPGQ64PNrjhmqIDuF0LS/m3cSFjvf6RBxq9F0QEzcGxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167401;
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
	bh=dUqZqF7vjSscWXEbCDc9Py8aY65B94a7ZgkolkPxX0Q=;
	b=2vKI2AP5+XfVOz6/ImaZqz5MmNal1nD1iYAmErk1DHaHJH6UU/CIEGqmHgphUZKFTQ44
	 KoKBZ4UWdwrcZHAKAgOrue+AC4qEHWt57Blzq8VX7aKOn6MHHVM5/Pva2UX6smIP+an+Y
	 uQfBGxnrlZQ6/aJN6tNDOpzWm7DHtR44OS3PkaryDashHAJoo9oQt+FY5VXnCbyETzeMG
	 O8f0ekK417CJFvbEUgkgwvYIntVOfo+ixACM92aVurQvpIzd8QB3xlFpjTwqd4piRVpyF
	 ousSnkCm2h8fy1htFUe9RB2SJuxv65XcgSvlCvTOYTDUYUj0W4UwklnV5K79Aqth/dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KDXYRWaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.41
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104F4606A32F;
	Sun, 13 Dec 2026 13:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KDXYRWaQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t76vKs5nl54iodFnAI6PDOAm7/173gkOYAtH7uXNaNzrQRMbO7Jaadj389V9RymDgLhVsQiIHjZ4Br5QGs3E2hsj765WQN8BRMtCcyCj5Og/JR78X6wEbHLqZtR65Fdx+9jt/wU28e+c0MzYcr3astPPKcG4M4XJUQWgrgBNh1YaHgDbqfwuI+52e+YJSBnlVzL2q8VxOQ9JPxXwD5lpm/dh7o1aw6M7BeFRtp1+U4oXoKjCCe2Ax19mv8dwXJcAYUW6EXyoUzN9z1lx4ALkjHM/SsFPBxqxrKVirmV4tkg3CdDIg58kkIh6PwYg/lrsg0Dv/pY+WHgrhKiZQDyD1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dUqZqF7vjSscWXEbCDc9Py8aY65B94a7ZgkolkPxX0Q=;
 b=NOULpipKrij8J4uYqsHTea3O65Z6jA0R2rKB2pdnIkVGqBd3H0rasAMOlcKeNoxuREGCXoW2zkrk/sZhFvtOna93RNjYWQQiX3Yoq1jNmMA0OxUXeXNtRHDub85885Npz5eEwZQ5BhBwiUtwbD8uubfQiPnnZmJeL8JRfHFyKml6+kXBnyVAv6DEZYE6pb1zZXSp5ATJXAyL4VBozSmtrL3k0+9xsKSBFlCa702E/fxEQQKO0wBMb3Wpxe3Zu8nFRgUotoxhDLRIf9QfAKQdF1x2DadX9BC/g4Ar42937Vo2NVu0EolMNCOsZg5qi5xzxYLyA+KGk5krL/BMJp57XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dUqZqF7vjSscWXEbCDc9Py8aY65B94a7ZgkolkPxX0Q=;
 b=KDXYRWaQ6MS1RhUn3CBDV7d2xcMq06poslCH8HleOnam+OBGE6JvzRBMm6/41t358Tn3cdpH3o0rE1gDHmKSWOsjuK6W7L3lqqLSxrW4/3RydYBDTslqb8yYvJ2NA/+g3MUSWJIjrwoBukvuapEv6HFbm21L9Jlxzl9TfBx92js=
Received: from CH0PR03CA0284.namprd03.prod.outlook.com (2603:10b6:610:e6::19)
 by MW4PR12MB7439.namprd12.prod.outlook.com (2603:10b6:303:22b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sun, 13 Dec
 2026 13:09:55 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::9f) by CH0PR03CA0284.outlook.office365.com
 (2603:10b6:610:e6::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:55 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:36:31 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH 3/3] thunderbolt: Defer DP tunnel creation while DPRX is pending
Date: Sat, 12 Dec 2026 00:05:55 +0530
Message-ID: <20261211183555.3905904-4-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|MW4PR12MB7439:EE_
X-MS-Office365-Filtering-Correlation-Id: 306c49e4-90fa-4f7e-7650-08df591a61b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Y5bxh75DTAYK6DyQfzvO/m7GqVLjme2kS8OLX55pWyNqHFplC+2MKOj8C/4KhlBGRn01lB0ANQ8Oyj7CCSp+7IwgnvmUbOEF1/TER4uXKrKDYJD34i6e3+5kPP1wYGgztgcOugiR1M95SRPZEYe+QG4HpVtiZQx8YsLElGQIcIYDPeUwHtVn1o9/B89Gw1OjvngV2aMcF+iyrD5ajI1Zdf8LXzeGVA7wqgCK+tuxy0AYO0k8EnvKXYx4oPViVhi8UOGw8PYTvQiTiRrza6KWDQxK7OCArvZvGI+KGypl4BKF80gX184mtGSaQRH2QR4ZawP3alv/S1w6ZaV4pVIJhe4UC78ho+ZSRZCo05Fh3aVDiWYk/GSGfiprtEG63PRjvbmmDYl8sGwiUBeBRBTZrI5Q4YbNUCvFxyKf2+d1vU7aKmcJt2qmAIIM8pI15qD2PjhSIXFzrNJ2Zjt12Q77cm9NH8oTHMrvKdqyulwIhwsznEZvvWZeGBXjnMwVc+tbNOBjT19gJnJ4NeqQF+Vv4kwnSbZ7sOcVkkBaViBSvSbmj0nIUlgvfZG1V7GR9TEydsMK/CK83ck1//n57D4F1BfT7q2ocJfZcczW66cRdfSnAy7dzua/7fiL2axFhrthrVS9iLU642wykFPnNcnRCwIGLFkujXG5Gyzq8wLg/HA1ZYdDXAcydeRMykFvE3zVkO7+TNPaSKS1+sASTmpSRg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yk1bMMcXUW19eUaOJdSZktmhu6n7bxtgpacMV4iVXgKHNncrJI2b57t9fNM1VTcUs+dUcEYX9UWx1SYoPLl2PyP2ZKjpn76HVahkKBGkJLHLRv08cwRwpKGUq785hqGeLyQeb6Ia9JmwER+ggHVKPSPQV9ebp6HfJIsFg61rg4HnU0+Dx5udqr1+wl/Wdm+TjzL0LkpvCJKF1Jn0OHc2xpyuqu/Wjibk6+rdEShD3gWsNB4qcfQZG28HV2GhLWGi/Il3gNr2IvP1juz5Itd1gaUwg/P7UbD9UCubOZWsW91u+zKxxPAPg6OAvjY1YTEb/5hybCw97LbWm1XUvBs7JjgZ/BNFkh4SE9hYFpmFN1orydMyM869uU2PwsNYlJ3lgVzhMyLqjgu4h3AoMQb7Zf8ncykCKaNpKJ+vUy69uHq8Px9rm9PMkEjWFoIqpW1O
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:55.2903
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 306c49e4-90fa-4f7e-7650-08df591a61b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7439

Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
activation asynchronously") we do not wait for the DPRX capabilities
read to complete anymore before the next DisplayPort tunnel is created.
However, until the read completes the tunnel consumes as much as it
reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
in the meantime may fail or end up with a reduced rate even though
there would be enough bandwidth once the first one has settled.

For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
is created while the first one still waits so there is only 10080 Mb/s
available and it is reduced to HBR x4. If the monitor ends up using
that tunnel it cannot be driven in its native 6016x3384 resolution.
Once the read has completed there is 18720 Mb/s available and the second
tunnel gets HBR2 x4.

Fix this by deferring DisplayPort tunnel creation as long as there is a
tunnel in the domain waiting for DPRX, and trying again from
tb_dp_tunnel_active() once it completes. If the DPRX negotiation fails
or the tunnel is torn down we already call tb_tunnel_dp().

If reading the consumed bandwidth of the tunnel fails we tear it down.
However, at that point the tunnel is still referenced by the DPRX work
so its HopIDs are reserved and pairing the adapters again would fail.
Handle this the same way as failed DPRX negotiation by calling
tb_dp_resource_unavailable() which removes the DP IN from the available
resources and pairs the remaining ones from tunnel_dp_work.

This applies to tunnels using bandwidth allocation mode too because the
graphics driver enables it only after it has read the DPRX
capabilities.

As a side effect a tunnel waiting for DPRX now delays the following
DisplayPort tunnels of the domain. In our testing this was between 80
ms and 3 seconds depending on whether the graphics driver was already
running. If the read never completes the delay is dprx_timeout (12
seconds by default, no limit if set to -1).

Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
Cc: stable@vger.kernel.org
Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/tb.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 9377f04e6efa..35c8c076199c 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -98,6 +98,7 @@ static void tb_dp_resource_unavailable(struct tb *tb, struct tb_port *port,
 static void tb_queue_dp_bandwidth_request(struct tb *tb, u64 route, u8 port,
 					  int retry, unsigned long delay);
 static void tb_dp_tunnel_active(struct tb_tunnel *tunnel);
+static void tb_tunnel_dp(struct tb *tb);
 
 static void tb_queue_hotplug(struct tb *tb, u64 route, u8 port, bool unplug)
 {
@@ -1951,7 +1952,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 		if (ret) {
 			tb_tunnel_warn(tunnel,
 				       "failed to read consumed bandwidth, tearing down\n");
-			tb_deactivate_and_free_tunnel(tunnel);
+			/*
+			 * This also retries the deferred DP INs once the
+			 * tunnel has released its HopIDs.
+			 */
+			tb_dp_resource_unavailable(tb, in,
+						   "failed to read consumed bandwidth");
 		} else {
 			tb_reclaim_usb3_bandwidth(tb, in, out);
 			/*
@@ -1971,6 +1977,11 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 			 * CL0s to work.
 			 */
 			tb_increase_tmu_accuracy(tunnel);
+			/*
+			 * This tunnel no longer reserves all bandwidth,
+			 * retry deferred DP INs.
+			 */
+			tb_tunnel_dp(tb);
 		}
 	} else {
 		struct tb_port *in = tunnel->src_port;
@@ -2085,6 +2096,24 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
 	pm_runtime_put_autosuspend(&in->sw->dev);
 }
 
+/*
+ * A DP tunnel keeps its initial bandwidth reservation until DPRX completes,
+ * so the next DP IN has to wait for it.
+ */
+static bool tb_has_dp_reserving_tunnel(struct tb *tb)
+{
+	struct tb_cm *tcm = tb_priv(tb);
+	struct tb_tunnel *tunnel;
+
+	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
+		if (tb_tunnel_is_dp(tunnel) && tunnel->dprx_started &&
+		    !tb_tunnel_is_active(tunnel))
+			return true;
+	}
+
+	return false;
+}
+
 static void tb_tunnel_dp(struct tb *tb)
 {
 	struct tb_cm *tcm = tb_priv(tb);
@@ -2112,6 +2141,11 @@ static void tb_tunnel_dp(struct tb *tb)
 			continue;
 		}
 
+		if (tb_has_dp_reserving_tunnel(tb)) {
+			tb_port_dbg(port, "DP tunnel negotiation in progress, deferring\n");
+			return;
+		}
+
 		in = port;
 		tb_port_dbg(in, "DP IN available\n");
 
-- 
2.34.1

