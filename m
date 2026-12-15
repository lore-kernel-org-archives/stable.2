Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331097;
	b=Bgt9KvhdRoYFk1BMME1CfL54+5S8Zckf+cKsBWDd6bxW9RGeuf5mlQ/swb8sOUOPJzYd
	 0kp+Lmf5qBYnkRkGz8RGtksIR2blW8ZpXZOlQJ/GlOl1r4sWaYmtR6ojIz4JJnjiK2KxF
	 dxWMQHqtDIhyRT1eBgyJNLJc8FRqTzsri3qy+ij4HlpRylSIbMny6V94Mg//mSUijlF0I
	 CpaB2Y7OWcIZ2XZXsDWikeduWnjvkkVocAE1dd3uB0MeMsp41xi/yIp3G8b68dJ7I7DKI
	 IVGDHzRQUnyLH49Voc0R7mlKq2UkkjxYzEXFqkbHwU4CXlgzkibrc7F6tf2Xz3wd08A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331097;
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
	bh=l3KsNPzrIl5YWkn78OVpntVdwUekIUeiFVHydlKC0R8=;
	b=O2tqQasKpid8XjDN77DZk7drNmSrIHnSHe4ODU8kLRbaPSZ24u4E9xuYySbovxHUgtFY
	 iEtz0BCk2tBaASNkgUP6+7YZyLt1w51uy/FPDA6cMXJt4nWpbYXnA+3/Nd/pWRbkmdVZP
	 Rw/lpfonmvs6dJbkxcpHoCptzVeoFDnN8BI4eak3Us7iK06HBv0f2a7bM2HDI42ZkTWPe
	 dlJ+QglL0dMZ3AKJ5N970TeJW6jPeAaOd7fsX523lLd/SCnwrreHq7HAqLIG7VqH6DJH1
	 0NBpOvyZvTNHWmIDTFGn2jkphO8MsZk5DBUO2E0W9M6FtU5IfkNZn4XFlybmD+6r25A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xZ0rs44v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.39
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012039.outbound.protection.outlook.com [40.107.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC31606A321;
	Tue, 15 Dec 2026 10:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC31606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xZ0rs44v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFmrg/uDIfJukh9otsW8e9eo129Ef2XiKO98RFKl8ZcNZripDaM3qTLcfxY7qCUV2gH9qxRdMDxW4OvPWBkpz5Sch/QwGU1ECE92Ex/ITbcYSRAlFUti5gmRU6Zw+PKkOa9Dox1wsoq29Cz1eY+HhZRvLPd+NyLrbmX0xEt9AJcddguU/x2ktUuOtl42Y7zrp/W1Cg+MeOUXbywzSwtDggVdZIs3F1ehUivEvDjbXp2QvqRj20RXry9jpwGQLfUByXQ7MDxFg+4BkEWkPjshV/aXBwczt49rAXjp1VQQRc4BD3dJJxlSxoZfVIVhSs1E2tfs6SAEJNwDT8Ba4DKiPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l3KsNPzrIl5YWkn78OVpntVdwUekIUeiFVHydlKC0R8=;
 b=fCt3DAhAfMl1Bi2eTtjFY9gtHoQ2KeahyzAC+7MV4eB+9CBrqE+00p2p6CnstzFAOI9LVN8ulR8+GAQCtD9sW7UMSj4FpXp64bNJPvCzU+kLgZR4KNeYRHQuMyJA7li9mXvWfWTxh66sJ+lsZElUien0rMYUmzo89/bs8+HcnBKPGG3nbhZmKa1H36yt9vYe+pXpqth5hK0zfB0Yyb2jSwBdopgBxwnQxev2W6f6gd/FXtchixKHPtSeI9r1mq6lpQoKGNK69eC67TstPl7sKt1fOh68A3wEcHBcYpGUYZSJLElSbzsUUqLmjcafrRe2mtG7ZhzVhYYBo2aU0YcuvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l3KsNPzrIl5YWkn78OVpntVdwUekIUeiFVHydlKC0R8=;
 b=xZ0rs44v0Bwx7v0qomSfavvQVxyDjFtfWWsUbp+VCnNdP9ISLq8BhYrAfGctSHKG5x8qeOXnoW07kywllka5umCLsVN0QSuBR/GFDoI9SLHSp08QDF5fSpXQ4feqaWyOMEMOHVxD25JqWXmU6PudtiLbyhBYQnQQNk+H+zvVxGg=
Received: from MN0PR02CA0007.namprd02.prod.outlook.com (2603:10b6:208:530::15)
 by MN0PR12MB6320.namprd12.prod.outlook.com (2603:10b6:208:3d3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 10:38:12 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:208:530:cafe::3d) by MN0PR02CA0007.outlook.office365.com
 (2603:10b6:208:530::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:38:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:38:12 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:38:09 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v3 5/5] thunderbolt: Defer DP tunnel creation while DPRX is pending
Date: Tue, 15 Dec 2026 16:07:28 +0530
Message-ID: <20261215103728.2585571-6-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|MN0PR12MB6320:EE_
X-MS-Office365-Filtering-Correlation-Id: 45f84f4f-065d-4dc4-69f0-08df5a9784ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|260925021311599003|56012099006|260925022911599003|260925021911599003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022075727099003|261009221727099003|261021121427099003|261009223327099003|261026121527099003|261022105027099003|261021123027099003|5023799004|11063799006|261009220027099003|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	6XRIQh5PATrBS7aUDvVwf8x+Sraw4ggdQKmmTp2VdVUUXzsYEP4jp6r4nm3AEDXKY6P9Gj1e0d7m0t/3eRH/TLcbNzCk5cFnWgxKSe/gA2fb+P7jGqD4iGgY+i+BcrcPifI6FWJjRg5VdoLrPkoqZv/7r6wTV7VVgMSodrqht7YoFxPlzY6Bvd3kmCsjVJ/7kiWiL7UI5RFR83pluJd2WSr4YcCJELamlVttIuz5yoU+Ewuq9vcVnkZGQ0c/vOudrducQGjrvfZNouajn5zkudAwo+qzDySBguO7MDZJKtHsoznIs9cMPJd3H3rpNFZKrkaeMxIbfU7gPJxJk7f6pxisIWjvqsBEPAtNpqRm8OzVpIYyoHCl/mQQJxhNAWvedlrEAf9eygUI3zdm8rcyH4JFdj7lD26So0jsDi2/I21eYi9FlFi09GulsjR6foWAIO1/oiMxv7yJQ4N/FOZtg56F0nBKbxWr21ek56mHUz+gHKwUgSAgQOrXBlWbmVXjkAy+qq+vZy3tG1EbYZ3Stj7o0qqAoieTAsZXd3ZxLkhu0PnLUwgCtRmZRv/s1zdHOlLx7QPlNBjZUnkrZ7bNTDisIJdiqNkAclkX2IyGOVA0AEa9jpHmBh6qNp0xajabxo3Px3s7mCCy10OOSJkw4UDGcUWiej0SGlaIynPxrT8cRdbOeeaw5p5XGTq+WhzNKXbLOaVKw0g3nqBm39pgAw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(260925021311599003)(56012099006)(260925022911599003)(260925021911599003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022075727099003)(261009221727099003)(261021121427099003)(261009223327099003)(261026121527099003)(261022105027099003)(261021123027099003)(5023799004)(11063799006)(261009220027099003)(261009221227099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XIzC2tbal0IJdXjHfjqfTiPwnrVCxwFEn8H+KxSr2DM5MCQc8lTtPM0voKoLEU1gzRJ0vqhPmfZ2C8RVuFcKKaTOZpctQ/a84O5ctVUxNDq98wTDlfjrcuVbWGnSYfzgoTSpFo+anPxUntgz31NwwF0kx5BgA3UrRnT9/cKsJETtxD8GGBuy2beqDWcS3B285iZ3lmIrx0z8ht3zSGdzpPd+L0pNrH2GiJ3QuCurCDxRKl0cI2+RNQJM4hwfk9glvckISr9Kz8wGyhaVn8p+8dV/Cg6alA6oZ5zbi90nWTyFZ6NDlNlwXyJmMJjD0VCCC9AKVg2XFx3L2QAoJXjoPGJUkt8DVJlSPfg1kFzDbV1aYDxZyIKEZnzFbdBwzPMSX9TVHpLxI/Tur8mh5pINCGPlRtsdprqqnoc67U5F8pp7ilz55+czsMmlzxrtLMV/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:38:12.6064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45f84f4f-065d-4dc4-69f0-08df5a9784ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6320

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

Fix this by deferring DisplayPort tunnel creation as long as the
activation of a DisplayPort tunnel in the domain is in progress, that
is it waits for DPRX. Once it completes tb_dp_tunnel_active() queues
tunnel_dp_work to pair the remaining adapters. With Thunderbolt 1
routers the callback can run while the domain is frozen, so the work is
used instead of calling tb_tunnel_dp() directly: it does nothing in
that state and is queued again from tb_complete(). If the DPRX
negotiation fails or the tunnel is torn down the work is queued
already.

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
 drivers/thunderbolt/tb.c     | 33 ++++++++++++++++++++++++++++++++-
 drivers/thunderbolt/tunnel.h | 15 +++++++++++++++
 2 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 1452343854d9..7d61874154b2 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -1931,6 +1931,7 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 	struct tb_port *in = tunnel->src_port;
 	struct tb_port *out = tunnel->dst_port;
 	struct tb *tb = tunnel->tb;
+	struct tb_cm *tcm = tb_priv(tb);
 
 	/*
 	 * If the DPRX read was canceled the tunnel is already being torn
@@ -1953,7 +1954,9 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 		if (ret) {
 			tb_tunnel_warn(tunnel,
 				       "failed to read consumed bandwidth, tearing down\n");
-			tb_deactivate_and_free_tunnel(tunnel);
+			/* This also pairs the DP INs that were deferred */
+			tb_dp_resource_unavailable(tb, in,
+						   "failed to read consumed bandwidth");
 		} else {
 			tb_reclaim_usb3_bandwidth(tb, in, out);
 			/*
@@ -1973,6 +1976,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 			 * CL0s to work.
 			 */
 			tb_increase_tmu_accuracy(tunnel);
+			/*
+			 * This tunnel no longer reserves all bandwidth so
+			 * pair the DP INs that were deferred. The work does
+			 * nothing if the domain is frozen.
+			 */
+			queue_delayed_work(tb->wq, &tcm->tunnel_dp_work, 0);
 		}
 	} else {
 		struct tb_port *in = tunnel->src_port;
@@ -2087,6 +2096,23 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
 	pm_runtime_put_autosuspend(&in->sw->dev);
 }
 
+/*
+ * A DP tunnel keeps its initial bandwidth reservation until DPRX completes,
+ * so the next DP IN has to wait for it.
+ */
+static bool tb_dp_activation_in_progress(struct tb *tb)
+{
+	struct tb_cm *tcm = tb_priv(tb);
+	struct tb_tunnel *tunnel;
+
+	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
+		if (tb_tunnel_is_dp(tunnel) && tb_tunnel_is_activating(tunnel))
+			return true;
+	}
+
+	return false;
+}
+
 static void tb_tunnel_dp(struct tb *tb)
 {
 	struct tb_cm *tcm = tb_priv(tb);
@@ -2114,6 +2140,11 @@ static void tb_tunnel_dp(struct tb *tb)
 			continue;
 		}
 
+		if (tb_dp_activation_in_progress(tb)) {
+			tb_port_dbg(port, "DP tunnel activation in progress, deferring\n");
+			return;
+		}
+
 		in = port;
 		tb_port_dbg(in, "DP IN available\n");
 
diff --git a/drivers/thunderbolt/tunnel.h b/drivers/thunderbolt/tunnel.h
index 5dedf742b14d..0c483f2ce9d1 100644
--- a/drivers/thunderbolt/tunnel.h
+++ b/drivers/thunderbolt/tunnel.h
@@ -151,6 +151,21 @@ static inline bool tb_tunnel_is_active(const struct tb_tunnel *tunnel)
 	return tunnel->state == TB_TUNNEL_ACTIVE;
 }
 
+/**
+ * tb_tunnel_is_activating() - Is tunnel activation in progress
+ * @tunnel: Tunnel to check
+ *
+ * Return: %true if tb_tunnel_activate() has been called for @tunnel but
+ * it is not fully activated yet.
+ *
+ * For DP tunnels this is the case until the DPRX capabilities read has
+ * completed.
+ */
+static inline bool tb_tunnel_is_activating(const struct tb_tunnel *tunnel)
+{
+	return tunnel->state == TB_TUNNEL_ACTIVATING;
+}
+
 bool tb_tunnel_is_invalid(struct tb_tunnel *tunnel);
 bool tb_tunnel_port_on_path(const struct tb_tunnel *tunnel,
 			    const struct tb_port *port);
-- 
2.34.1

