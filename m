Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858562;
	b=NKh6WKGcp0cNdoXQKbvZuAhlECyEOZBWRCjHFrHU/2YLDSOgPYzSXssx6ICwKIfYAdMo
	 sec85u+SFQ+CyA0t7YluyM0H/H9JSHGYLvnxB0ixi3KYnJSITP0Qpt+nrgSRBNedDh9Bc
	 almQTe/InSYj4pGj5pXtXNyTAQODzcsh0SBdEJ4zTL+5WaRbm7YV2oPj7fCXDr7rXGpst
	 mkwkcg3m0lebsyrYhewGMb/RsIs/iFg94fnwNCserxCZos9KAgH3If39m8IRECmvmptj1
	 x30Wltm9BjH6TMQl8FjWT08pSZdt0VMsCMF3YNnJr5qBu7aGBgHVGrkodrSBry0KeGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858562;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=yeI3CU6JzIPbHCJQ28gMQeTOSAlLm5fvWBrpag7n0+U=;
	b=y2tRsYIOJhyrlnyosdkZOjdntSef7ukC3BwRe/74jj2D5gqIu/shiHEdBSNH79UxBh3D
	 4OpQlDMtd4NrmyMhMK5A1IsS35bT8cRsxozAfKR/7469jD/pQOpI09btHPRjeuvuTBf3z
	 24q/7VSBg5cYxvReTJYlfiioKu2NtUhI6FPuS8e69s7JTi2xYwBw7PtrF7ieNaWyTjkRH
	 GM79cpu11OfkjCUiH+GIGAlyk2CQRuanBxGKoxQSAuPBGf8hQtPhkyKX9llTlKS2YnxWP
	 74sT8AhCZ7Vb0AXZOG+SaiX6yYBCyKyeLyKNmlj1HzgJ3rCxx0BUF3WimZGZYE4KC2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UfkK+Bog;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.57
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011057.outbound.protection.outlook.com [52.101.62.57])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24EF606A336;
	Mon, 21 Dec 2026 13:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24EF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UfkK+Bog
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJJZ57z+x5LMRZzEFDeFpfIXkm0vRd5L3zZexCY3Stlypcc+VrNNHf+A9VWG9dhS3FzBWPZYBfcyTi+jmm+T46R4yD24ER+TW9UCS4w4463VOAHxB/gV6CMgikIAzS8s77kgrt5H5AnYHm3kJa/M8opo3BA1QD03bOvMyihyPGrIb0LmXs9BEBL+O2bIj2qyIVxGHTZhDnbs2LMTukeHygIL4/kaQG9W3lgLtcRCJqJXdi4kWRk2gfH/77DEJkflB/dZTN6PyilL+4CRMCknDYTn3sYZDaWRpnwaRpH4mwyMcPo1UYPTZif6NywuYinUxuD4mBKIP3jUfnqkgEpWgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yeI3CU6JzIPbHCJQ28gMQeTOSAlLm5fvWBrpag7n0+U=;
 b=Px5vFCEGptKpLzscMBxeVJlL4ovlKgP7CvGepdAHClwOynsUFzSUPM3NZIVuNG1n3W59/3/0S1xyYywV3gJyN13WnKWZ11m2Hpu0A0xNg7Al8iE3u7D2DbsPkOSPH+24dN1/fGt0KHbF0ymWiGGedzU9tPeG6/SuMGnipp0yo3NrIfjzMSkKIpCEtOK3NQmfiAtMZCgTUWsjEHru5XQHfQRkN+t6/4qFN1DJd65Z12GmX0b6gxsD4zIUXrC54VCxoQXCQCw3JpT4yILxMOetre3k8edhprr2Jb0t+qdu6EwbGp2Uqn87Bz14yX+Rz0vND4ydfHRFhvbuvRBL+YwVDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yeI3CU6JzIPbHCJQ28gMQeTOSAlLm5fvWBrpag7n0+U=;
 b=UfkK+BogYEI5DcIJPiVmvkI9WYWI5lcheN3Wd+MTGm44IUURf1fQ45F55AUja7bgfsO5OuQTXKo5TwT5m18duBiZjjDr+J1eOZDHVzWUJFN6T5NvThKHgIAZwJRuJ0hqZdLevfZtDm1ZHMoM9vsOozFfnqCdkjBJAf2KwRbAWAo=
Received: from CH2PR16CA0014.namprd16.prod.outlook.com (2603:10b6:610:50::24)
 by DM4PR12MB6495.namprd12.prod.outlook.com (2603:10b6:8:bc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 13:09:17 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::4e) by CH2PR16CA0014.outlook.office365.com
 (2603:10b6:610:50::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:09:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:09:16 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:09:14 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:09:12 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 07:09:09 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Date: Mon, 21 Dec 2026 18:39:03 +0530
Subject: [PATCH 1/2] i3c: dw: drain RX FIFO data for out-of-range response
 TIDs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-msft_tid_crash-v1-1-a1a62a0a3c2d@amd.com>
References: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
In-Reply-To: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>, Vitor Soares
	<vitor.soares@synopsys.com>, <meaganlloyd@linux.microsoft.com>,
	<git@amd.com>, Shubham Patil <shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|DM4PR12MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fd017bc-f104-43f0-b7fd-08df5f639e21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|56012099006|11063799006|6133799003|22082099003|18002099003|261022113327099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3jTHYkOXy+g0uoBzo7kzTZLpGDGW30frUlBzs4DvP0Aw78S0qwtF4FPgFdjr6eLdJX40gWMgS7CQ0mHF1/+huuG4/Mkqyz9nb8Fwzd4WSKA0/uRt3srmypVT+oaV4ZBzwAppIs+Ejw9fvaW0MpnV3lv6DISMyAA7iw+PLNCHxHMwRJpws1/bAwUVeLymXcWDaTwV66FPJ9XxP6h+NgFfJQd7BTEpF8IbrwsqFcS0KnykhkNFIrgv97w3lxdW70Q9pMwHk0/jeeqd2gwaQFY+b9EKPVyxKy6hVIau0x9FkowhKHWxM6T5OVc5ZAHEK4/2KKM2FPajnYIq/aJNzxiqE6Ura+Xy6KkOX+ujExfKHzXZ4d4IQfz/L20cX8ro41ZSvScZLn94xNsKMyj7+ZZQcjzrsz7Mv2zQD/LbGI8P33nrADl1poXsKUuGz80ZxY5R2GYWTu2zjvd2tfyRKReNvuCkMZ6jRXl8RXYrCZechYc08WhRxbvVIMhZj2DY6gdz+QZ6z7aIs+15rfae8YTIc6Xb6w2jCg67Iors86Pwm5IsFHQL8w5Y3E1NV9TbL9fG3uKIaV5l7Hl4V0ntrybqVp9pY6+1rBVSLLDGG8eRw82KVtoT9avp973zDUZ6NjN9PdoyiyVaxoF4Y8C11rZIs3X5AZezznr8l52mQZOQPEErGvccq/6zQJ8NaFRfI5f3nRDf2VBaEh80wNF+yulwFA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022113327099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	esbDvmY630hDJkHRad+N3nOQ8FnzzUJnygl+WNA5m8xcxCOK0E2l4ItQB9E3mLgSY1P7TI+8N9pM01D0xL1c2OCIMgUv5qnrd+Hz1uaM1V2+rQveLS+rpuMIi/jbh0b6WWdGcYJ0igFdwfQgbhPOAh2NQ8EfkzPsrAmeOhDm0NMwAYTZQF1YqE1e7kz67KCDKtQ2VK+LxRkgCUYFGcxNTzvEmo5NwfBwBDx6vc+ZvB4Pk+buJOHItFSFWslEDFHQ4vROMRst6o9/ax85j6/Au08s5MKXK6EIkeeqmrSrxv8fXqWyuRYNysrsIVZED3e4IRCwG3lDzn4BDybUe4O4c/NAT1llzcTSYBJ0idrfNv/iiYWGTYgTvHJWowH4EgwMsuwtZeLUmmNhKX8GKx23w0owTZRm4QAcXLvlCED5VkKtPPNrwsAMon8hbNs5Z17Z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:09:16.8715
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fd017bc-f104-43f0-b7fd-08df5f639e21
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6495

When a response has a TID outside the current transfer's command
array, dw_i3c_master_end_xfer_locked() skips the response. If the
response carries data, its payload remains at the head of the RX FIFO.
A later valid response in the same batch can then read those bytes
before the error path resets the FIFO.

Discard the payload of an out-of-range response when it reports a
nonzero length and no hardware error. Keep the RX FIFO aligned for
subsequent responses and retain the existing transfer error handling.

Fixes: c117307d6000 ("i3c: dw: check the response TID against the command count")
Cc: stable@vger.kernel.org
Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
 drivers/i3c/master/dw-i3c-master.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 9e65268948af797134bd3e2b7f0f6c2183131af8..44249489bc0e9e721d6d9735ba20e11d3c26fadc 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -378,6 +378,16 @@ static void dw_i3c_master_read_rx_fifo(struct dw_i3c_master *master,
 	i3c_readl_fifo(master->regs + RX_TX_DATA_PORT, bytes, nbytes);
 }
 
+static void dw_i3c_master_drain_rx_fifo(struct dw_i3c_master *master,
+					int nbytes)
+{
+	int nwords = DIV_ROUND_UP(nbytes, 4);
+	int i;
+
+	for (i = 0; i < nwords; i++)
+		readl(master->regs + RX_TX_DATA_PORT);
+}
+
 static void dw_i3c_master_read_ibi_fifo(struct dw_i3c_master *master,
 					u8 *bytes, int nbytes)
 {
@@ -482,21 +492,28 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	for (i = 0; i < nresp; i++) {
 		struct dw_i3c_cmd *cmd;
 		u32 resp, tid, len;
+		u8 error;
 
 		resp = readl(master->regs + RESPONSE_QUEUE_PORT);
 
 		tid = RESPONSE_PORT_TID(resp);
+		len = RESPONSE_PORT_DATA_LEN(resp);
+		error = RESPONSE_PORT_ERR_STATUS(resp);
+
 		if (tid >= xfer->ncmds) {
-			dev_err_ratelimited(&master->base.dev,
-					    "response tid=%u, ncmds=%u\n",
-					    tid, xfer->ncmds);
+			dev_warn_ratelimited(&master->base.dev,
+					     "discarding response for TID %u, transfer has %u command(s)\n",
+					     tid, xfer->ncmds);
+
+			if (len && !error)
+				dw_i3c_master_drain_rx_fifo(master, len);
+
 			ret = -EIO;
 			continue;
 		}
 
 		cmd = &xfer->cmds[tid];
-		len = RESPONSE_PORT_DATA_LEN(resp);
-		cmd->error = RESPONSE_PORT_ERR_STATUS(resp);
+		cmd->error = error;
 		if (len && !cmd->error && (!cmd->rx_buf || len > cmd->rx_len)) {
 			dev_err_ratelimited(&master->base.dev,
 					    "response len=%u, rx_len=%u\n",

-- 
2.34.1

