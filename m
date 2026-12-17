Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510447;
	b=F3kBgXQzgIHipk0YNm6KQkf5Hl7UX2eWyLOtS1GyVz9q4iWI/sqyRHb+8096zq0hkoHr
	 S1sS3cZoJ7b00tdghXTq7FWaHSxI4nBRNUy32fAAkWe7SR3xGqylloRMs8+aPeSxtLaQP
	 mDsr75cbG6dllBe6sqrHR823yhrH1ALiihWUE3Zi3mSrhxNheWw6G4tZzb1cHY9+g7yo0
	 3F7WScTEwo+mOhoHqp1hOAkx6PKrFcUfHAdVPQgoNX7Dc74k8zrwhiZvQYGR8RzJT0BbR
	 aThsOcjeHoTZH4BMcA61IOngOuC3XjJoA95pihqTJfiMNpApBzH2A+R70VNuuQTZxKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510447;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=;
	b=a5xI/FwZTl6Og+om4kVUcUglsSFxeJ/XWKeVpK7ounzePGkNNkYapxGq3TSqcsw/I9Fe
	 GNEpQhLjGNQQP/9vk3ZU9tQAxhYgIGXaBB1AOMlalAqMkHe9YVxXQji5aqEbpYR6/uHpg
	 H5KgcC1o+Dmkv1k0W5b9yEZ4kFlNLqqJDTbxX+MHhTBVSuuAYZG6dYxHSkKeMkEviTRuI
	 zCxJTnV0hu24gM39C5KqC2tOCCOMly62y0gjPErxc2e+u4XiI324QzGJdRxdAnV7tXoo1
	 0nYnFqnkeT9gsokgCEZ6oK3NYLUAAYCkUgTs03XQYLPPBFz+nLoIXfvgSqgGM3qkrfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbaXSe63;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED809606A32C;
	Thu, 17 Dec 2026 12:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED809606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbaXSe63
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EB+F/zRd5feHNKyJvczf5f1SGOn9/9i5O8JlEouhTl1757iXlPrDKYeloWcZrd5Ouqo2WXGgLZunZHLOx6FTFS9cEZOMrSnPcLeRpi8xRTdiPsmHyDfZlZvkqlNQt1GMg1F2F5FP9C0URwz88FxDuj/Wbhl8Xm7E9POm8/etV3IPNY8FY0TT8FMKLh3w+tClL1PPIZHZTyyIapbkVJ5DOIaL8syzruKWaX2+iG4dasiuKKJpw2NB9vDsFtq5pAMlVqUQzpcNv5mW0HEAmy2SaOyfuzIc020OQ7D19StL7Qsh6acSz8/6WgTsC4Q/qSmka0z4ET8r8Wqw8PszTtXWrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=;
 b=RcUEJwqbpLCaDLJxR25uZK+01CMnUNWuQRrtAvRTzxOma0k/Il28EeLdtGJAw3zd0a8X77Ln3W9COIDSEubU62OoXYIpxZWE2mqc6ch+JT8/7hbTJEOMeSmikGKXzkmMCmBJA7HS+zoA7kusn34wJ/3jdIMHyBVIPWKaG3WjDbU0x6a+EgopMvA6e7PWJKTsxWdzQMo32yizph1qxTb+UXZG/+7uYK3rC6VgFwbwkxk90U9hicBQ7wWgvDe2MZKTVSpOLCAV4PT5IPq8CnUIn0zxEZmffYSuuZZ9zoHIbpz1BWjDEv8xyzwJWmXUWlVt/f+eeEv5Cnm/3kPKfK+Z3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=;
 b=zbaXSe63qGWlnHZrBhkYhgDgo2N/RqcQsctSDLXfEnsbvwyz2tQ6uFCZL9NT6D5ADZMDMoVZn+VuT6jIUpr9ilWCFTkPe5mKXQPqJAfGfnHcKZmm1zeEqEWh6wrFy9JilmJP91xMz7+a71z2vWTKHXLfscFPEKBWHL1lckgsywc=
Received: from CYZPR17CA0024.namprd17.prod.outlook.com (2603:10b6:930:8c::8)
 by MW6PR12MB8998.namprd12.prod.outlook.com (2603:10b6:303:249::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Thu, 17 Dec
 2026 12:27:23 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::9d) by CYZPR17CA0024.outlook.office365.com
 (2603:10b6:930:8c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 06:27:20 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 06:27:17 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>, "Shubhrajyoti
 Datta" <shubhrajyoti.datta@amd.com>, Daniel Borkmann <daniel@iogearbox.net>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on ndo_open failure
Date: Thu, 17 Dec 2026 17:57:04 +0530
Message-ID: <20261217122704.3807004-4-suraj.gupta2@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|MW6PR12MB8998:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a8f909e-cf22-4d6b-c9a6-08df5c39197c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|1800799024|36860700016|261009221727099003|5023799004|11063799006|261021121427099003|261009223027099003|261009223327099003|261009221227099003|261022105027099003|261009220027099003|261021123027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	m3OwWhHq7E11k0Z02fR+kQDbE7aEIHJbO+e+xtb7gYiZgFL3uAkSugnulJeqCUzY23/mwG9jMicFmifik2xRV4hhZdWObukfHk4I7NLxHlfZC9/HcFLxJ3NjGHK15NelmUBJR62Wbq61VcxRmn3LYb4pheG7L6NHHSH//5uBRnRNhcjEUaUVsmQSMPGqN0fWX38Ss1IRn/CF8J+CIA6Hp5ZfJWp2xUMBMsPGbBnV+YNaVT7ie9iONUZcpsp412BCp7WWIdQn4curUUlDTU+RY5Aw4wiMWuztrIGk1jQ7xr6kY/V6dEvuvtHCoNbLDi4GRcDiri6UJwtSUVVDxhpjNlYj0iD01tI0IQ89X2xXYjRi/FPQeJCLWp6ZJ9TW896yCBADWV2MFlMBJafY8FkV8bXqnulyiFrKVk+wkyQW0llahjcruBqk/TdLJv7kJECs+LImw2Ve9rbdi9d2eOKVm+sluLZeuZxFZTblaX5Q+A73Qv7fLU/5jbIDTMecWCH8LEgkwDFd8viPKiSDToqbw1Q+AXph9bw6ycGlEZ/C7rjSY7B2y0FPUJZ9h0rRD41NWNvGWokaPxEtpL4r3Lt3tEMYYUatjAe05xZOnq/oRBzHcz/44bDXBQic6/1PlikRRrCwL6v2iPO5umsM6tmE2k6Wjb8CpPFGpE3I9lOR0aGFU1Tnq9oKt8eBysSRi/yruZupZ8UbUv2pDA295wJ9Rw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(1800799024)(36860700016)(261009221727099003)(5023799004)(11063799006)(261021121427099003)(261009223027099003)(261009223327099003)(261009221227099003)(261022105027099003)(261009220027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lhZoH1acmexnxpk1Ysq60lCUk0Bx37GVhwh1GJVlssy7GKhLvRlPacc9QG9jkx9qA4nydEC+jg9bSU6lCBmm+r1B4rWP9jta2cslqaVcONs+uZCGnscpj8dIoledFaiWjz9ye6+eGbPs+xFkQ9mka9hwWn/YmfRfKmAaPaX1A+ta3y9sxJFD9iWnIAVA5ZPCEFSCOiKHAI5dt1y/cOF6fjfbKJR9IwxOr+fdwYbtsBQBqRJKazL8KE2PVNoOH3to8txbO+JuMCZmfQQsAaHRgVg/hG0S5pN4/c0Mjoxu2AdUNKll0lJXu/EfxQI7c86JSJhh3kTHbvbQF9ZbkEYSiLJi8aXVryAs9E7Oc1+7j+QmJ3VctndyyxadsAOVhbgOOvVvydd2+2IoC4mM0CZaEOBFbml+TIfbDTqXMC1X5X5afMKKa7WCbPdAQjxnsWPz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:21.9491
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a8f909e-cf22-4d6b-c9a6-08df5c39197c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8998

On the non-dmaengine path, axienet_device_reset() allocates the
descriptor rings and RX buffers and starts the DMA. When
phylink_fwnode_phy_connect() or axienet_init_legacy_dma() fails after
that, axienet_open() returns without stopping the DMA or freeing them.
The DMA keeps running on buffers the driver no longer tracks, and the
next open overwrites the ring pointers, leaking the old allocation.

On both paths, axienet_device_reset() also enables the MAC transmitter
and receiver and, when the core has an interrupt, its error interrupt.
No error path disables them again, so after a failed open the MAC keeps
receiving with nothing to service it.

Add an error label that undoes axienet_device_reset(): on the
non-dmaengine path stop the DMA and release the rings, then disable the
MAC transmitter, receiver and interrupts. The MAC is disabled last
because the core reset in axienet_dma_stop() enables the transmitter
and receiver again.

Fixes: 8a3b7a252dca ("drivers/net/ethernet/xilinx: added Xilinx AXI Ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index e43bbfd2b0fb..877bb3d891e7 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1748,7 +1748,7 @@ static int axienet_open(struct net_device *ndev)
 	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
 	if (ret) {
 		dev_err(lp->dev, "phylink_of_phy_connect() failed: %d\n", ret);
-		return ret;
+		goto err_reset;
 	}
 
 	phylink_start(lp->phylink);
@@ -1784,6 +1784,15 @@ static int axienet_open(struct net_device *ndev)
 	cancel_delayed_work_sync(&lp->stats_work);
 	phylink_stop(lp->phylink);
 	phylink_disconnect_phy(lp->phylink);
+err_reset:
+	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
+	if (!lp->use_dmaengine) {
+		axienet_dma_stop(lp);
+		axienet_dma_bd_release(ndev);
+	}
+	axienet_setoptions(ndev, lp->options &
+			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
+	axienet_iow(lp, XAE_IE_OFFSET, 0);
 	return ret;
 }
 
-- 
2.25.1

