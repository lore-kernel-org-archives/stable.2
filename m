Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510441;
	b=VrU5aiVzMHUmou2YUOYovAhhgOR+m2V4VTakeozGSwSJMIKJOBJw2Lvr1/KhZCdRBEk6
	 4N0GF1aZOnCPvuyEAi8udakkEwmDiuFEJSNJ4jFJ7igW/437sWakgA8dX1a55bBWg+Qy+
	 QpqB8mi4RxZ/OuEM8WYimSRR87CwhBmH23ARg7AUJhz7PvNvN25ABJ7LRYFls5CQ7wrSm
	 yvyM31g8WTQgyCT/4xeQVPBHDkmcqW2EQvqpIMHzlZSPAI7plXv4/QWA89By8xHycIWWD
	 AtN35+D6+9aiiZuPQklLzITkcUqkn3DpTEv9vUEHph8dVmVlqyJtvCVZW2LUlOABcSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510441;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=XA4TL9g1PNKzUSNkSo8r84EYkY0x5XteV0tUd2q//lU=;
	b=ww9wNWke1yk7fSSgMHq9DT8FOrYY7iP0mnibD4ajfz1rwzp7i+HQnjT2RBDyNh0EHNCd
	 gnVKTc8fPoz6/GaU4I5y32EtuIGzmXCZckYPIEBSg/aIxSWyCAIBmcK/JHJovhGZvRMrp
	 1jNB0AXaYm+AIPc4JT57F0LkO1eXiYl2TOvxqi93NRhg7Ed/Hv+0NyRc6VphJaevh/PtD
	 cwP8N+HVYLX2ThLnE1ZBNFtHgjPd7iJA4X1Sa8O34hpsSJjtu34TGtpribytNgfUwc4E1
	 vfZ3BTOemeACMiOpIY28NK0KpSVwQzIJBFP0YP+tGui2W/AbcZaC+Ankv78PxzUXNBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=asV9hHJw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.66
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012066.outbound.protection.outlook.com [40.107.209.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CD7606A339;
	Thu, 17 Dec 2026 12:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CD7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=asV9hHJw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSMK3DGw6j1b/6knQx+S7EOFBPPWZL7bdT8L8VV241AlR+myKFZmnpqSaP57xqTlrW9+qo88aclDYBZSxDkWt0nWCy78BH7G0kwcB6SV8tj4RNHoZk/4wfljrYof1AXhp+7izXL26bTSD98VG0eXiaDbm+bHvAh7TfhFYoAdk8yisGMjIw90LygdbbZKFuAGH1ainugfITp9wfE6z3o8QMcA3vhjgw5cd7z7pvlasXWWw5FNlcmW5H+gH1T1k+4pKGXDP61PrErE37cGB8XfDELIpHefp0q001UJbPtJ4Ul2aQKsEZIZrmqZHjasEFcjlDFCw8LwbPgJxjJmG234hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XA4TL9g1PNKzUSNkSo8r84EYkY0x5XteV0tUd2q//lU=;
 b=qA7sWwopdhnTn6+7lPeT+vlwa1MTYSJKQn9ZOKgmQaEwVLbLKQEB8wVDHj/NWrFtWbdsRo6+VnK+untHYmDrDu/qkxYKhmQd6ScYp0Ca/+xkBa57Mh8q4j1XBeLZlQts+zJaugUgo/S7HbvI6+Da6nloLhpJSnJiHRC2iQ8AB8LcgsdgE9L98s70+j9khB9oT6pIkKDghQ+9eOm4vbhOGi85+BdAJIhtjIu8P0a1oOr7G/hn0r80qoi2Rr4i39C2llXhx5nQAWlIm64A6vc6d4hnoxwfioO2iN70Xl9D4xej35XjfopjNl815pbKwWAQPDzqRufdDJP7NqfXOGsEmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XA4TL9g1PNKzUSNkSo8r84EYkY0x5XteV0tUd2q//lU=;
 b=asV9hHJwLfkXtvU4zAprZY9RVoUFyxdJ1GS/vK5oZSnTnUyKGC4CmL/e5iuxXq/a1ZOyEaYc6ior+zV3WKMUT4VbIf1oHMT/E1UX97AyXeR6eedibUH0+kXSAu2xpaSABVccDMUYp//os1l1yt1JGdMUjr9mvebWI71nASy64K0=
Received: from CY8PR22CA0015.namprd22.prod.outlook.com (2603:10b6:930:45::14)
 by DS4PR12MB9563.namprd12.prod.outlook.com (2603:10b6:8:282::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 12:27:18 +0000
Received: from CY5PEPF00000E83.namprd05.prod.outlook.com
 (2603:10b6:930:45:cafe::7f) by CY8PR22CA0015.outlook.office365.com
 (2603:10b6:930:45::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E83.mail.protection.outlook.com (10.167.247.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:18 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 06:27:17 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 04:27:16 -0800
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 06:27:13 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>, "Shubhrajyoti
 Datta" <shubhrajyoti.datta@amd.com>, Daniel Borkmann <daniel@iogearbox.net>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH net v2 2/3] net: xilinx: axienet: Check device reset result in ndo_open
Date: Thu, 17 Dec 2026 17:57:03 +0530
Message-ID: <20261217122704.3807004-3-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E83:EE_|DS4PR12MB9563:EE_
X-MS-Office365-Filtering-Correlation-Id: 6039ac65-f32f-469b-e8ef-08df5c39172e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|56012099006|5023799004|11063799006|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Wd17ouTsebLphq1x5rDbRSyNRtV160l1oChvG4wG02tTwRwTS8XVGYoX/600mQXB0K7drAmFidEuR8FNutOPL/w6b79ZA/5/bebyGraDBgyanf2OTzkiFmn3L0eN7S52Chp3YqqjIjfWD9shxkNAP3svpyFlXvYzn/CM4e6I6uNk/QKS+Oxw4Xy9g93baxU0Co/OEmLOHc/HQug9zvaRNCAFMVSm1OWmR1uxd341kDX5gmlE8CX335pEmEOJxe9ISeTV9x+2iHpXvWhhwhkHqT9DQqwj+CTYbsynoSEZ1e8KddBXFJCGqnXoozz+Z/MBnron6Fj9n4raRHKvkwG/uDdYdv1/ISTy/cz2FjB594RbunjHEQVE0VWL+P602uyLuKFmOSGsKAgCYa4HCVbkxU7U7USgAW0S3n6p2tNpwDNNz7v3jHp3Ehls0dsTnVrVbJ8U/X594P/rxWAG4V2q6PEU97YlUEXM8NVHh5SoEgQw+Z+MGIowlRAN+iTndif6KnpRLYpnUlGOULPsp9izaljI3M5ekJog4lxpaOMVM9GUv/K2HtzhaytjBJIch0MLHaAfj7JbBT4vog4xAbB34Xp3NgIOVE0iq+I6QKdmH1HpXO2f49cqbiuCz3OBilIzSHZMLCRnH1LIGWa5k/trrDxNKYhnztwiWzIPZgWkQyVOiGVKRgmjFTU2Ccp1rgRAyq9cPEkBwcgpO8/mnd8+hw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(5023799004)(11063799006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QpdV7d8eOpteW3wc5LRg2Jm/tsdgPG7O8fY7+z7RbSN0ULRYjitFFyxUIxY54Evr/fVEVxpTc/GCJApKXk1N3Ogz1cGxMobGFWUm3Me6f3PIoLs1P4431eo3RjLtW2WgXb9D1NPzgJe8IJCz21JtuBmZKs4fcg6I0f2orrMi5RhrT1iHPu500HRFVbZfvUeN/7+33rO7lqPxZPzE4yI+QloGyKCVk0BMaOQDzPLMTQT9MAv2WXa5hKaIqCHf9n3a8z5eOGcfv0w0BeeICZYJsOaAVvqfWn5AKbGGUtMD6MezP1zTvBbZRL832sUJXEf1r6CYf4QepcGe3I99xtbC9JbcOXLk/nxAueoJGWhvjihoF4beAdcZiOueH7FVbR9wW4Gzj2M+U2YIJp03Q659pKJhsb95+PpdWRdlNfj3MXOP9zDEyJDSQoAjVXnzyAgC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:18.0856
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6039ac65-f32f-469b-e8ef-08df5c39172e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E83.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9563

axienet_open() stores the axienet_device_reset() return value in ret and
then overwrites it with the phylink_fwnode_phy_connect() result without
checking it. On the non-dmaengine path, a DMA reset or PhyRstCmplt
timeout, or a failed descriptor ring allocation, goes unnoticed. The
rings are then NULL, but open carries on and the first transmit
dereferences the NULL TX ring.

The check was dropped together with the MDIO re-enable in commit
253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC").
Restore it. axienet_device_reset() releases the rings itself when their
allocation fails, so there is nothing to unwind.

Fixes: 253761a0e61b ("net: xilinx: axiethernet: Enable dynamic MDIO MDC")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 9b0897954dca..e43bbfd2b0fb 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1740,6 +1740,10 @@ static int axienet_open(struct net_device *ndev)
 	axienet_lock_mii(lp);
 	ret = axienet_device_reset(ndev);
 	axienet_unlock_mii(lp);
+	if (ret) {
+		dev_err(lp->dev, "axienet_device_reset() failed: %d\n", ret);
+		return ret;
+	}
 
 	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
 	if (ret) {
-- 
2.25.1

