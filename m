Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245258;
	b=gWaBo1ai5Q5WCGj7oour4+rnVudXZJGyMeC+INAcQzCADd8Uj2/ZIClHPcuYqHV1tSVT
	 wQoCFxx1g8dQnK9uo9DpUxNTsftuwP5i8ieJonVrmMk1RH7YUtrQeLP4gWxbKL8+Mio9D
	 huxVM2FWvNKdKtI8RtYNwfCO1hnQvyFG3wWCjmTWgmmCMiJjLCc1WQKqJasInRUTHVeRX
	 lZJKubpKPAzjyObx/LWd9uFjBd9C5gWePKkDmiEtiSqVDRQXM7iGZnZ5gN4F1/UpCnIWn
	 eGniqbCrJ0JNmE1rBWsbJgIKSztXFKVc9riAGaLtro7A0SxQh2ctgQaMq4R9Hsq8gwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245258;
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
	bh=C+CB7fTIbUvpT8g/EvJCh9l15F+WfRT3mMVlHVv4vTI=;
	b=Pa4NArFGmfNv6Otlv8Vjo9faiSeY4A/b6P6wQu43peYDpeBDlezizR2ZfKFEZiM9NY1v
	 siLIAw3i3p7pOnJ6JvKLVlJRFGGvtDuSHB6+WKuLlGLDPMfMv1hQWyLD36mHAWvzvFKY3
	 N0vNwYtpIYnmkY1RNZv53No0AFVk8Bvm2/NOveeiJuxi2GRyFQbSJwFMKrx2V9S4L1E/K
	 nDPVJCzmHejrG1uoXn6b0raBM8dBhtWAgCmdgTIHrWLLoHMdWAKGS53XoHehphI909H8r
	 Dw46l+vPpQ0yRmrnWy1V2udaTR9Rah/yotgJhwsgxixkXpfj8384BkPLNIASAQ9DL4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tw5bGDPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013031.outbound.protection.outlook.com [40.93.201.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C476606A6A8;
	Mon, 14 Dec 2026 10:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C476606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tw5bGDPN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SDshvpQoubvprRrR7n65fs8Y+qABSwI0ao2dJd1eA2zWPIOOTSPuu+io23SeNxAfndAqbzq397z5YPBb723IEYyMuKdH6+3PdPI+V8C/3365jUGyPK4sEWoGkPf3bUyIgU8IG59mwJedTgQxydUwolXa1OxOBA8MQUSEzl0Fbp+hCu0n2IWIYdXEEQLP9B75eNPpElQK/usqatNZbD6sBjMfPBGSELLxGxKieyAzobhHLgNAVjPSuRC7wGornFEXp6c2m10suAZF5cHQw682iIY5aShJE8yu6MrsIZ6jhYT9zSCGzFUhScpvGZaEnzyskwVJe/e+FxvhHRg0BCL8Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C+CB7fTIbUvpT8g/EvJCh9l15F+WfRT3mMVlHVv4vTI=;
 b=lTq0nfO7u5BHatpeQd53gz+1U4OWCSpGNHXsalE24rafLGISoinXnvAQrSneXs19wKXNUFk9/qTP5O+iQsuKmuuHfYgIjXpRZjNPEVYpa5NROzGZFe+uFS3dzQ3ow9piJSbBtlUUGhf6t1JZxgMG8kXDnhE3ot8+lpf0Ff63cDd1Nv9MKVoW2/FprS/fDWdVoB20BD/HWw+/EhtIzPCMZF2aTWU5mOnvVVA07BZApRlH9h0XJCaUACID7pNKypAKt2au2Hq2RY3Q3/EUa68b1hjHQSrkQBobS3dPpvf1eTdMf33jfshl1NAtTvRhlIUNBDXUW3ivywBcAiXX+krpQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C+CB7fTIbUvpT8g/EvJCh9l15F+WfRT3mMVlHVv4vTI=;
 b=Tw5bGDPNU9IfCJWTsmlnXGdolqEZWQo9GwtlH/IpWpM2pPFSwhvcp0IjnMOgBlwawS7MjCr3LqtVOuACuSGcEcIBeNocqEjqFwDTZMQ4l2rjAYgpvrqMWn/xnxVnRRhbS3EIGS0y6M7zzSoWGV6AnPUr3SoppGooTFh+noCmuW4=
Received: from CH8P220CA0023.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:25d::27)
 by CHBPR12MB869915.namprd12.prod.outlook.com (2603:10b6:610:406::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 10:47:34 +0000
Received: from BL2PEPF000352D7.namprd02.prod.outlook.com
 (2603:10b6:610:25d:cafe::5a) by CH8P220CA0023.outlook.office365.com
 (2603:10b6:610:25d::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 10:47:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D7.mail.protection.outlook.com (10.167.254.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:47:33 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:47:30 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>, Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX is pending
Date: Mon, 14 Dec 2026 16:16:33 +0530
Message-ID: <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D7:EE_|CHBPR12MB869915:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c1546b6-20d5-4e8e-dee3-08df59cfa904
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|6133799003|22082099003|18002099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|261009221227099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gwe7inHRSIrfgEUuB7ISIhDcFQqzjxy8zUa58LFB/axpVlTTxJOCeH+nW7lZ+dRK9e7KgSq9/irSolltHPUUY8aTTdpg9SUVgVHaJLs5drAEZns7Rsqo+NoAO95NbFPYRYLa0s+ks/VnXPrQy289hFTyLpYI+zIk993mS+8Mwc1K/LFd90D7ESZcvkhkKVtIE7/WYCF2Kj3Z/FoV0euSlVCXzQ6GS3e2joZJDyHsxPoz2OFtazLyJ7IjFsGAXP3OOX9pIvgoASw/WwD/OsNMGSIrdpaxBgWvhMNq59RIDQ/zGt+E+hTIjjkz1uZnanXWV2MutU5DQ0xAL3YWQZE/mxZ0lTZJ9bX1D3CnipXb7cAoVGZ/iRE7AsjPJl6dlnnVvQXpJcDTz9E8GWxSJTXh1/uyU2fCwvtU6HSDyp7wvu+LKCzUcSR5E8hIiO0smhV0kYK0zvod08JbdwYe6b0R1Yx0x3NRrnZZ00SgtsaQA0Y3IOIsx1t7dM1/V6eVgyRI7Ru4d81TUikLma+tockbxxc+t+eo3Spr0YfIR64IdxnRt2dkolnoJSZvqQQ7ZwcVeClR1a+IpRjbs8sGnfBzseMpNZbN6mkpdo1TYaUNi7p28BrwSI6hsYpF8m802hSVq7fgHZfqnEtHt6ZN6TKGci35pxR9mJDX8whlR7W4AXXsihdRPD1eviswlBJ/kgqehtbYx6LMBRo8hTc8ZJunLg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009221227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2sz9M2mSDivmVscvSGUMAHeQLtJD6CBxSTLd8eICdNjI1yBEFnHT22pOMQ8pxB1WM6WppW/q1KlOjBh4c8jxHH+HTBIS071UE4xtTFuQMt0h6Eg3+xFALLuw+MzslbUgTJk2xPCtudsiWCXR+dWcnTbsK+DEMHScWna+IrA9251Q8nuEbUZQre7ny8OVHz0iaAbVfqmKac29roU3zZLUHncy4cigcXcgOi5S2Y7VwcI8FyRrzZATGe+iMV1rCzm+sOIe3hXYnGQoOU+YWCeY0p8giybHVkugjBHBFzA6pFO8/pLe4g+ohtjn6rwid2UaU/QOXrxlzU6Cpr4R+5cJLMmyFvq/aIdvCZroZFpKHtXTtivrcMxmrladCX/3krEIoKb3S4spXC7Zn8JwbBMaOKW/7IZuHYvs5OLfufixacG6WgL93l4V/vAn+cOTflLU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:47:33.8228
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c1546b6-20d5-4e8e-dee3-08df59cfa904
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D7.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB869915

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
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
---
 drivers/thunderbolt/tb.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 4807886af36b..e9531953fa1e 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -98,6 +98,7 @@ static void tb_dp_resource_unavailable(struct tb *tb, struct tb_port *port,
 static void tb_queue_dp_bandwidth_request(struct tb *tb, u64 route, u8 port,
 					  int retry, unsigned long delay);
 static void tb_dp_tunnel_active(struct tb_tunnel *tunnel);
+static void tb_tunnel_dp(struct tb *tb);
 
 static void tb_queue_hotplug(struct tb *tb, u64 route, u8 port, bool unplug)
 {
@@ -1958,7 +1959,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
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
@@ -1978,6 +1984,11 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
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
@@ -2092,6 +2103,24 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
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
@@ -2119,6 +2148,11 @@ static void tb_tunnel_dp(struct tb *tb)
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

