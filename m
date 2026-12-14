Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245255;
	b=IoIQyuGx4PN0wh1T8u4T2v+iIfVlTpL2tRWw9TM5IW/WJCxJZV/vKIO7gR3lSYSlV3ar
	 ch5NdDtlyhAviwC1SFoVlHytgwj6MRCXtKRVItCH+zn1f9KFrNEMUVmWQYFbxNC9h5dVw
	 jYKStG/DNQXuhKfQoyqlKaJXGsaKM123fO5ulT79UzGzC5ToyEOQ+QKFhI15hX8U99x9B
	 mTETEHGqyX9SVaCp58Z59vDU2FFUlzsPOfh8I3quuUxmYXhRM+5DvIHYekPgeqslZhB/k
	 nOBQ5+J7oGTAaKzjm+U8c25ckas/mPghUyDO17prBmXDmNo0HzJfB+dVuQZQ+Y5X7DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245255;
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
	bh=EVZjNsXFbKPTo540+cRfABo+f+dHNdDuuKaFqNGit2w=;
	b=gl4ZgeLaMllHOQd0CgbSvRXHqLVo9l0TNU8cJo6Xj6LeSrSB8nSjGxB597sTt5W4uySI
	 PPkHaKtbCEZuud1tMeSrBWoMfxsfsL/7upUUo+7pVTJnHGl5fqUfaOZl1OoKAuZcAEqrb
	 KHJPrc9I+kVaxq0OqkCFbGZLYAWpjvfC8D8H2xoIH/zEekBO8g5VOEwUGDIswJ1sjW/em
	 synVZabaTaPWzyuSYDXU2Lfj+r1Lx7+aVVp9lNFeDVH5H6dFzLIANonnKDjlRwpXl2ONs
	 X59dl5joZ1TaedqO65iDU0mVuZZaEpHJ1pGpz8aGx6ZeWflZNkCDFtDuR/ZgIrOFQ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vLoejl7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.34
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010034.outbound.protection.outlook.com [40.93.198.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B72606A6A4;
	Mon, 14 Dec 2026 10:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B72606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vLoejl7t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2cmK0L3gfODpqlVYpaGzm05/dsUNlTOoNIKCO8hVmuGUjMW8sj+CzMdcG3L1RX44qYubSjprwi5CnzNNvINTj+qc6U/iGNPlfQh0L1m5gH4BRN3DimB4T+lhVmoS+gnmXkpqovgdlnA0aSbHb6eBGCCLZyfBOcmrtykiEwh2dgLzJtKbkw60fmhdXtxNgOmkLZT0rL7+q9T90SHZ5c8wB/zC1HoTefci+6pOe3F7XJqlLrompOw4NbSHWK9nrEgOF800eUR5MsI1GD5ENnqJyX3pk2IrmnzsP04GvUcXW8QgJzdHoZ7f51MVKHC+yYm0dy7k9uOtpLoLzcQZLooCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EVZjNsXFbKPTo540+cRfABo+f+dHNdDuuKaFqNGit2w=;
 b=d+vJEf8epRBC4v14oEThiQDlNz+2FZyoT47j20Sh25fZMykT0Nl4wAaPy/5J3GBMGgv3Yny3FdQIdCJPrnpA3DGfKs13yAaZCIybpW/ao7XMd9wWJQRFD6fCIQFTj0uVmVjmWc/liOKlxBR36hoTEGEWoPRsCyI/mP1cb2kwdEQaivzVoZe0oLwcoT0j/hf7cQgupC2DkWM5PlnS5VJ42AHPelRPfLG+qND8EiKKxreMXqA4ryqGrDW+rQePJevEXa0NY1lcsE5IRmbfzWDEefMZ+qR5lag8sfkMmSRA7AjVkdE/XYntPjyHBKPaTU0u47EwImXp9tgsEEdeU8g0KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EVZjNsXFbKPTo540+cRfABo+f+dHNdDuuKaFqNGit2w=;
 b=vLoejl7t/3CsCw/eX5WytJMerYUG275QTlWAMdBctWCEMJmCPCJNqOcQ3JUQWYhGgLXwRPLgMJddWNc9dOqzxFQ1l8dNZGaw9kpzeZNAh15sqLix8qpnTQPP9o9rKBlQ5FqlKFeyu9vxW1A9nNpmBW+Y6AySC5bSALa9+wl3ZUc=
Received: from CH2PR15CA0008.namprd15.prod.outlook.com (2603:10b6:610:51::18)
 by AT6PR12MB717548.namprd12.prod.outlook.com (2603:10b6:170:10f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 10:47:31 +0000
Received: from BL2PEPF000352D6.namprd02.prod.outlook.com
 (2603:10b6:610:51:cafe::13) by CH2PR15CA0008.outlook.office365.com
 (2603:10b6:610:51::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 10:47:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D6.mail.protection.outlook.com (10.167.254.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:47:31 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:47:28 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while the domain is frozen
Date: Mon, 14 Dec 2026 16:16:32 +0530
Message-ID: <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D6:EE_|AT6PR12MB717548:EE_
X-MS-Office365-Filtering-Correlation-Id: 047de073-a052-4175-e596-08df59cfa793
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DoQHGYsQ2auIpLTfkXh7CMXE3tIVcl9i4hyV9cVjJWnGOlC/QkuQGuCy8SsxE1qYEWhZnglkf4Po9nl0SsSbevLaB9Qe80NuRciwR7EBPRSzYhhJk2CPTcxFKNM5+7sBO2ltduw6UIkwE867GGMIZEAuSEVsz/7Y4ugYYqX1nOOZ0an4uOQjCSR/5jGZcWqrhe/vmmG7w1x0RLz42WHBXEki5RpX2WkRUvOEnbM4cpzkhjkfhGg83pxzZ/yxaKmo2m8+gQgZF+ziRDB7HIPyym/tZtLitq66p74p/EUmTctzP4NpME2710C8TLtxzrF9qa2kI0YEaOyiCtrffdOFO1UMxoFTp02SfHLR6quFTiYy8A/axuvC7GvRgy596of8/6gtAXv70o3q6rfWktQK5IJz8yLNQFskLbCU/SnF/f/i37ezj7VY5dDsnv0962Sy6PINpeZyP+VjdjaO6RzX1qqQulsG5KcKzwEzSr2e6Lvks/ZYa+BEneKknzcM2lFSvtnETZ3RHnhP1KsNVmSO5Hw9CzcY+vCf+WW/jevZJGLhzTttv1Qvgdmz6u5GN2J2gyqu0FZasWCVLlrZOU0nt+rgDhmxR3ZL0KXXL/zL9ApUolGI7ImCc4ropMtGphtQG3SZ9YIVwy3lXaGXN13tmptFOH73Fi1HvrpEYYu5bT6ttksRwQN5BFd5pZXp80CFuCHjMJyy6+ZiAvPpq63B0w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Vodjjs6kvCsjU/wLbT3VJ+wagXUZodGqUucyKQD1wv7a3jHyV2YP70yv8z2m7n1fbHgu7yAsIEqGwZoNyUsZm+G8Rfei4eo5b1RVhl+19RwMK+ROMnWRfRWeruFiNVKyxvquDwOO16AMXGAb135Dy/r+Nw393MxhQvoXDu5NW/tafn8Giz4NjOvcyzy9iqkXDl/nTS1/IRu0M1vlRgX4a360IPtspCADYkWKRSKRkTZX49h5KffMzgOv3TvENWoLTiHjdxD5cP0xrJh/SzvleuWrSVRymyySCOu4SWjSNIti+hPySjZsS1Fecipu1b1WoCObhcpcq+UDQqBmtzbl1zT9Tgofj40S+JhYfpzurYgCz+f4xnyvLvxB71fEKhldZtnY5SXqJtqkMSjZ7cqqwaboqR9m4FUxUrvwYnpQ9AThgE/kT6j36iZ/qmpJ0aHX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:47:31.4049
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 047de073-a052-4175-e596-08df59cfa793
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB717548

tb_freeze_noirq() clears hotplug_active and the control channel is
stopped right after it but the DPRX work of a DisplayPort tunnel is not
canceled. If the router of the DP IN adapter is USB4 or Titan Ridge the
work keeps polling because reading the adapter fails. For the rest it
marks the tunnel active and calls tb_dp_tunnel_active() right away, so
the callback can run while the domain is frozen and every access to the
adapters fails.

With Thunderbolt 2 and Thunderbolt 3 routers before Titan Ridge reading
the consumed bandwidth then fails and we tear down a tunnel that works
fine.

Fix this by returning early from tb_dp_tunnel_active() if hotplug is
not active, the same way tb_handle_hotplug() and tb_tunnel_dp_work() do.
The tunnel is up at this point so it is left as is. After resume from
hibernation the DisplayPort tunnels are set up again anyway.

Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
Cc: stable@vger.kernel.org
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
---
 drivers/thunderbolt/tb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 9377f04e6efa..4807886af36b 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -1929,6 +1929,7 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 	struct tb_port *in = tunnel->src_port;
 	struct tb_port *out = tunnel->dst_port;
 	struct tb *tb = tunnel->tb;
+	struct tb_cm *tcm = tb_priv(tb);
 
 	/*
 	 * If the DPRX read was canceled the tunnel is already being torn
@@ -1940,6 +1941,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
 		return;
 	}
 
+	/* tb_freeze_noirq() does not cancel the DPRX work */
+	if (!tcm->hotplug_active) {
+		tb_tunnel_dbg(tunnel, "domain is frozen, leaving as is\n");
+		return;
+	}
+
 	if (tb_tunnel_is_active(tunnel)) {
 		int consumed_up, consumed_down, ret;
 
-- 
2.34.1

