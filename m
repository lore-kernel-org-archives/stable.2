Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798697065;
	b=GBURxCXv5C5X1HkzPKsDcC5OpARxdGqdqotUg2S8XMLhmuORjhNzjbxfS9W+h1RtvipS
	 4Co4EmN6t0m3yTAZqTracp79q+gr20ql6SENHkdXC05hBlE+wqEZgQiCen6u2eSA6B7Lh
	 HR+QiCoG/PPqyxXRrvpEdGJv5umZV0nh6BTMgODyVYnHMB4ZzXCp2qVenp0rwZtEAo7KB
	 0tW19Q27HmBQhm+umN5D6JPyrjJc0cLuy5ar3d9wpnxnzYqakdO0mpB/8K6gsSpqEoOiB
	 BrjcJ7RV5acp2ctJud3B/hzkBWU75ZGXbTtCxwslZ4laSyJSI0794pJ97XfC7pqICig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697065;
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
	bh=TOrohN472UGk0kzP66nwditGcaWmMD93Omur2nVrKKM=;
	b=2qw3rH8uuzwvgcQNS7Tto06+xaQyfwDlBRl1peOBZlbwKyxNy7KRnLh8TWyh8a9zYcCh
	 448o9LPozfkh2vVnxoT24kAuQ3GdGyehXabJD2Ax3yAD0VfI++McopAyP1X29OHFI4n2Y
	 tTtY0Op3kqGsEGX1GaIh+A3KYTOOASgSXxsKXNC7a+z0cfxK5VymKIcVKqjGKxshQLFUe
	 gV3tw5/9u8Uer8wJE5rXNmO2wSVNTnCeY4AVk1dp+U2QLsWP2wf86cG31AJeO0baJIysQ
	 zXhflEz1nQM2I12tuyV3SfXAv7xzmsRH5VglUoEudPHYv+alEe9InaQK2pvYWHB7MhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t8EsJjnZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D33A606A684;
	Thu, 31 Dec 2026 06:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D33A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t8EsJjnZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZI0LuAJQhrZFZArPRSETheZjkjszUuhsH2aAnGUTy7xUFgudS4iwef6Kn9pLMawQ6SWj9fe6hsFdKti/S2VDSDLdI4w+qnSK9qfunZ1tJvjiAuGjnisK9+Wr0XG1M3G6cduJBwb6dlWWPXFVvq7jW3fZCp4EAKNAnC7HRXgX5JtJyj2vFu3XaUX8s4AFn9lYi4D8v1jMK+PscCt77cD820Lg5rysTTFkQBi4T+LAmkqqK2QyxLzaKuSZPmrsBDIh4Md49s770726tsQwufvmUhDMzxW3eiiF9A8TkCyfJOTLHGrvzk3pwxZKBekUpbW6D9tiHSNg3HkkAn/Xl2Mj8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TOrohN472UGk0kzP66nwditGcaWmMD93Omur2nVrKKM=;
 b=H5PbplG6a/dMi/agfrOW2rZNWlVNsfy1yIrkibY7M4SXledUYTgK1o+wz/8tZCAVwFMDK34GLufBEA4XRK229ZPRa8WTqRQC/AaAKcbv+cJAx0zEgGkWgY71/VAQQQUgpE5hbRn0cuNR4W/IvDeXvRhMVGgPucwxx8iMeJpFQMP4izRyY1bs9sdOpw3NIl4m45zxNlTfGEzl1m9SO1L4DVlBfRiucPUvco4ap0KxH5vCn9J502rl3yo4rj0SfeBBlEz5AFxWyAZnOMw6zcrJtu1x2zBiZLjBHrQcqXCQYclXNxs+iVKtf5IPpyvpzWUmEzxi4paGQ32XkYW9KGeJjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TOrohN472UGk0kzP66nwditGcaWmMD93Omur2nVrKKM=;
 b=t8EsJjnZd2eFvE+CgsuT4ha+uUH4wcy/hmPoVhI8uk+4iOjC4AnvBrmuhmSZpc5/22fLwZYx9FNbQk8j2L5KrKi7l9asnnH9dq7KjX56FGq+umvUtPafDleCsSMlGz2HyiMQB4CPwpPZtpwJy+tWgfiCkepHnquZruVzlNCddko=
Received: from BN0PR02CA0037.namprd02.prod.outlook.com (2603:10b6:408:e5::12)
 by DS4PR12MB599680.namprd12.prod.outlook.com (2603:10b6:8:507::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 06:04:19 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:408:e5:cafe::79) by BN0PR02CA0037.outlook.office365.com
 (2603:10b6:408:e5::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 06:04:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 06:04:18 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 00:04:16 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 22:04:16 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 31 Dec 2026 00:04:13 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Date: Thu, 31 Dec 2026 11:34:05 +0530
Subject: [PATCH v2 2/2] i3c: dw: discard stale responses left by an
 abandoned transfer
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
Message-ID: <20261231-msft_tid_crash-v2-2-4c8d21d81b7d@amd.com>
References: <20261231-msft_tid_crash-v2-0-4c8d21d81b7d@amd.com>
In-Reply-To: <20261231-msft_tid_crash-v2-0-4c8d21d81b7d@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>,
	<meaganlloyd@linux.microsoft.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|DS4PR12MB599680:EE_
X-MS-Office365-Filtering-Correlation-Id: e035e575-c615-43a7-6bcf-08df6703e822
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|261223233116899003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261026140227099003|261028144727099003|261026121527099003|261022113327099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	f+FJ9rSwaTvU/IL/GlK9gae0Qn/fiOhtlsNYvdfA7w4DzK9PKbkoEC8zW+ZNeAP9Cpy/XNDlN8yjJMT9KdY31R61yxQ5hwcR7eVdWLXgaHVstx6hhfhulPbjHHOr8nhx+yXQqp3zj7qTaNxFJw3k/+1sygvLNEn4Oix+s3lQjbau0DdpgE0tzPMmmdJMG2QUNiVLFTbCIj0sGHLfc7a4uV1hjpuwqQXzRpI5Eh1YBW+lhmFHjjPCJ1sO3L27F9YaK47ZSp8oZHXd7mNUV0oHznjyMmyRHtyF0231U7IiLL57tDb4RAMSmePnIRlhi5RF1Uw7oM9oTv4AWxCa3dzvSPg2c+JIxmon+fXCb4dA1Gk/AgJUYsqy8kftFz3YWt74mzyh3zK9CtpfIERo8j6SBcmVrn4GAcOoBsgXIDkhRZL0kN/tSm6khQQYvstVCFJ8AICMw3HeSq3y8ppJRf3kBhZzfl87a8dfxdi8g7nwZrnaZ5iTKuy0Zts4PC25tnkjEp8pYfTpNNG6z7rCxIoy4PsjZUy+nz2xD1VVgkfoV+FAryJ28dSYOrKXB/ysVeczR0noP+GwNmID0SyzeUEstyoP6HWH1EYnw6YHd93dzVn++Dq7Ud16P5wvDFAmR33pgX8PVkCv4jaZeiEYvVyHNf2HEDqe0BdHa/Zw1LD2PZGk2r4nFR9vyTBZu1w7UOmN0SkPu0z6JqaMOFsZhJ9QVw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022113327099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NEXsK+hSHO9yKqbGHy4LaBI5ud/5iiKrKhbzXEJPDsVYpT8uYkT4YY/4yXl8vUUyOMlOXCxF2d9sq9WhFN28GjVLll52Y+n6PHPktil4Un6mZddpdEgt897C3b2YmCfbYggD3GW5/lzYAuBFFrzxl1tXrQJT5LOkJTa9ARPcvhF7OSRZb9Eeo+oAoSrYxzn2OzEfJrQm4ojH7HeLKDkZwSXXKslyVsBXhhbCh7nFsRClEr/cJrz68D19EgubYfcKwhXj1yOZOKGDQLWJCLxWD96w3v52HKpmbl+eJp7AcCjIPPjvVsCQxzHRuteba7qcN+IFtHDy28xYYuQ0Cb9wOWMOg5K2c3lR0I7Bp5uFdUqDjWlkrD0aJTo25x+46YGNPxY3HqzeZzKfeatq85mJkKxxRkk4xQ5hkmOyk0bs14UW6OOkAXvQbcyVvH+6sC/1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:04:18.6634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e035e575-c615-43a7-6bcf-08df6703e822
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB599680

A command already fetched by the controller can finish after its
transfer times out and the queues are reset. Its response can be
mistaken for a response to the next transfer, which reuses the same
TIDs. If it arrives with no active transfer, it can leave the
response-ready interrupt asserted.

After an active transfer times out, wait for the controller to go idle
before submitting new commands. Fail pending transfers with -ETIMEDOUT
if the controller stays busy. Reset the RX FIFO and response queue when
stale responses are found before submission or with no active transfer.

Read INTR_STATUS under xferqueue.lock to serialize it with stale
response cleanup. Log stale responses against the platform device that
owns the IRQ. Move DEV_CTRL_RESUME into the common queue-reset path
so both timeout and interrupt error recovery resume the controller.

Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
Cc: stable@vger.kernel.org
Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
 drivers/i3c/master/dw-i3c-master.c | 62 +++++++++++++++++++++++++++++++++-----
 drivers/i3c/master/dw-i3c-master.h |  1 +
 2 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 3904e7824efd29240d8fa3b0ca2296cea400c8f3..2c067028685bc6024a494aba6ec6f68d3141e68e 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -161,6 +161,7 @@
 #define DATA_BUFFER_STATUS_LEVEL_TX(x)	((x) & GENMASK(7, 0))
 
 #define PRESENT_STATE			0x54
+#define PRESENT_STATE_CONTROLLER_IDLE	BIT(28)
 #define CCC_DEVICE_STATUS		0x58
 #define DEVICE_ADDR_TABLE_POINTER	0x5c
 #define DEVICE_ADDR_TABLE_DEPTH(x)	FIELD_GET(GENMASK(31, 16), (x))
@@ -236,6 +237,7 @@
 #define I3C_BUS_THIGH_MAX_NS		41
 
 #define XFER_TIMEOUT (msecs_to_jiffies(1000))
+#define XFER_IDLE_TIMEOUT_US 1000 /* 1 ms */
 #define RPM_AUTOSUSPEND_TIMEOUT 1000 /* ms */
 
 /* Timing values to configure 12.5MHz frequency */
@@ -400,15 +402,53 @@ dw_i3c_master_alloc_xfer(struct dw_i3c_master *master, unsigned int ncmds)
 	return xfer;
 }
 
+static void dw_i3c_master_drain_resp_queue(struct dw_i3c_master *master)
+{
+	u32 nresp, status;
+
+	nresp = QUEUE_STATUS_LEVEL_RESP(readl(master->regs +
+					      QUEUE_STATUS_LEVEL));
+	if (!nresp)
+		return;
+
+	dev_warn_ratelimited(master->dev,
+			     "discarding %u stale response(s) left by an earlier transfer\n",
+			     nresp);
+
+	writel(RESET_CTRL_RX_FIFO | RESET_CTRL_RESP_QUEUE,
+	       master->regs + RESET_CTRL);
+	readl_poll_timeout_atomic(master->regs + RESET_CTRL, status,
+				  !status, 10, 1000000);
+}
+
 static void dw_i3c_master_start_xfer_locked(struct dw_i3c_master *master)
 {
 	struct dw_i3c_xfer *xfer = master->xferqueue.cur;
+	u32 thld_ctrl, status;
 	unsigned int i;
-	u32 thld_ctrl;
 
 	if (!xfer)
 		return;
 
+	/* The old command may still be running after the queue reset. */
+	if (master->xferqueue.wait_for_idle &&
+	    readl_poll_timeout_atomic(master->regs + PRESENT_STATE, status,
+				      status & PRESENT_STATE_CONTROLLER_IDLE,
+				      10, XFER_IDLE_TIMEOUT_US)) {
+		master->xferqueue.cur = NULL;
+		while (xfer) {
+			list_del_init(&xfer->node);
+			xfer->ret = -ETIMEDOUT;
+			complete(&xfer->comp);
+			xfer = list_first_entry_or_null(&master->xferqueue.list,
+							struct dw_i3c_xfer, node);
+		}
+		return;
+	}
+	master->xferqueue.wait_for_idle = false;
+
+	dw_i3c_master_drain_resp_queue(master);
+
 	for (i = 0; i < xfer->ncmds; i++) {
 		struct dw_i3c_cmd *cmd = &xfer->cmds[i];
 
@@ -455,6 +495,9 @@ static void dw_i3c_master_dequeue_xfer_locked(struct dw_i3c_master *master,
 
 		readl_poll_timeout_atomic(master->regs + RESET_CTRL, status,
 					  !status, 10, 1000000);
+
+		writel(readl(master->regs + DEVICE_CTRL) | DEV_CTRL_RESUME,
+		       master->regs + DEVICE_CTRL);
 	} else {
 		list_del_init(&xfer->node);
 	}
@@ -464,6 +507,11 @@ static void dw_i3c_master_dequeue_xfer(struct dw_i3c_master *master,
 				       struct dw_i3c_xfer *xfer)
 {
 	guard(spinlock_irqsave)(&master->xferqueue.lock);
+
+	/* Only an active transfer timed out by its caller needs this check. */
+	if (master->xferqueue.cur == xfer)
+		master->xferqueue.wait_for_idle = true;
+
 	dw_i3c_master_dequeue_xfer_locked(master, xfer);
 }
 
@@ -473,8 +521,10 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	int i, ret = 0;
 	u32 nresp;
 
-	if (!xfer)
+	if (!xfer) {
+		dw_i3c_master_drain_resp_queue(master);
 		return;
+	}
 
 	nresp = readl(master->regs + QUEUE_STATUS_LEVEL);
 	nresp = QUEUE_STATUS_LEVEL_RESP(nresp);
@@ -537,11 +587,8 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	xfer->ret = ret;
 	complete(&xfer->comp);
 
-	if (ret < 0) {
+	if (ret < 0)
 		dw_i3c_master_dequeue_xfer_locked(master, xfer);
-		writel(readl(master->regs + DEVICE_CTRL) | DEV_CTRL_RESUME,
-		       master->regs + DEVICE_CTRL);
-	}
 
 	xfer = list_first_entry_or_null(&master->xferqueue.list,
 					struct dw_i3c_xfer,
@@ -1541,14 +1588,15 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
 	struct dw_i3c_master *master = dev_id;
 	u32 status;
 
+	spin_lock(&master->xferqueue.lock);
 	status = readl(master->regs + INTR_STATUS);
 
 	if (!(status & readl(master->regs + INTR_STATUS_EN))) {
 		writel(INTR_ALL, master->regs + INTR_STATUS);
+		spin_unlock(&master->xferqueue.lock);
 		return IRQ_NONE;
 	}
 
-	spin_lock(&master->xferqueue.lock);
 	if (status & INTR_MASTER_MASK)
 		dw_i3c_master_end_xfer_locked(master, status);
 	if (status & INTR_TRANSFER_ERR_STAT)
diff --git a/drivers/i3c/master/dw-i3c-master.h b/drivers/i3c/master/dw-i3c-master.h
index e23554bfc5e4945ae98396d8744a927ea9bbbf90..e7c28506a5cd88030c6dcc0b484630e619cfd838 100644
--- a/drivers/i3c/master/dw-i3c-master.h
+++ b/drivers/i3c/master/dw-i3c-master.h
@@ -34,6 +34,7 @@ struct dw_i3c_master {
 		struct list_head list;
 		struct dw_i3c_xfer *cur;
 		spinlock_t lock;
+		bool wait_for_idle;
 	} xferqueue;
 	struct dw_i3c_master_caps caps;
 	void __iomem *regs;

-- 
2.34.1

