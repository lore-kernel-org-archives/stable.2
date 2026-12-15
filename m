Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350293;
	b=1in2mWzUuHv6ouevm/8NuERSjawvLtMikYqzyzCR2FJW7LmACyDzkyBSwydIGphIvWj7
	 9edh3UfwSMkgae3k48e6BHaZ+pak/nV3MEBnG2nbo/Cu/tigVCc1WgaiAw0dnZMihxAHK
	 omyuU8u9SVpmnW5/snQTgL1f4pOX3bn8P5oy9Lr8ZHz/9XWS5Wf9wqtP4zdhbaFSSioN1
	 7+bx0gvqQvVnSNvoxFQrHH8dnyages2XkJQDaz0okwfuaU4lneLx3fL6g3Ka/J4a+0uyn
	 BupWDjK6d3PDWfDwMQwBraGdHRpNBSwGO2xLfdSw5B/rqZ2+0vtLyYHuKM/0vqpzjlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350293;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=Z9QrjokmeB0cb1aEsl1/NlFX5K8smSbTTEdfc8Q77WE=;
	b=bwkPaLTrMcpIkRQgL7ZgjyGlOYlxPxBNXD0dbpGb1o1dO7BKZ8g4W2jROUYIOL8M6lhX
	 mjLqLUMJvMvJoNOiThF+NyrzCxGvhvQBndqYw1ej5TeC3o+a1kd95IUY/qVsuwIuMl+MJ
	 iLUJ3UKsWdsOXbyfqrq3kAMzcyAqPeXS3V+6u05DD7kGJ8CTmKULRIcSHEO8qTdZKqjop
	 KpCn5AJHFzkpnwocBkfaLyAwgyLrym3PId90UWxkpW/fe3C/muEZfh1WeXiPEy1hq6mLd
	 wZQ268n0zAZArradieuoseMnWjjLh8gvFKbBsd1qzEDOXiJwIJqQ37Kwa3fS1YhGUUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HIX9xHuP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.62
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010062.outbound.protection.outlook.com [52.101.46.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA2B606A31D;
	Tue, 15 Dec 2026 15:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HIX9xHuP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GDRUQamyDnvOUm42ZECjkYH9AIfETR9szZzgSs+Tu5ceGFBiMxqFqdxNo68cePEcWKp73ijhqTGgwAT0tvvdALgKfsU5sw0ETFZ7MEFKyy4b8WLN6S7MRxkDxgxLoEsgI9sUOdlqO3kTcuiLcwvBJ/1fQi3rYE3FJC1JfBam0NvaPB9aEUALvkfFyWXTVGVuY3nA5C3pVG0DQG5AAVAS18z0BfvEU/HtpEOXRGztogU5kvSDQGEyKb7DNFHBN3SjWayP57a24/OxpFL2Aob6BQcecjaZmUHkI64SMpdbFvUwjUxtA2daHfrFZuiBaOtq9sNeyKkxna+iZoytP24NRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z9QrjokmeB0cb1aEsl1/NlFX5K8smSbTTEdfc8Q77WE=;
 b=YbEmbJedxkh0+BMVCzBe78Yg3bokIn9V3xk6WIl1MngFK46BnrIAl4hTpQ8nhik2cgJrLRl7vVGpms0xUfAQfW2l6FB9LCtQNu2oFILgwFG0HLdV/MSIF5HgCzHGfJ0Xt/cqALysN90KudLZBiMmFZ/8zqjvjyBOHcjFyh4U580l91iXDXfH6KXSjPoI2dDPY2hRE+y8vaZAI9VSqhv7Ks+GW6mrr8PY+dZUsdQn1/NRsv6LppDNDahmVwkcPXvfAONg81ISYYvkzDzleWrC5kWYkJEQUDOMdbpxanp8jYOJSEnwQ0B65WWdlgi+PqiZXDThxpjIjp4WU3RonJykYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=hotmail.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z9QrjokmeB0cb1aEsl1/NlFX5K8smSbTTEdfc8Q77WE=;
 b=HIX9xHuPnngNKdxkwgtk4H0md9DhLwDOqXIA8gNtCQC/Vsn2VZSSpsNphcaRG5cGXz2Bdg/jb7mKR+HOG1BVeD5kh6kj6jj6mWwrElFtttQD28V/GyTZgHkXEGcX2m/OP9cTt7sh4m59dVzpRO4NUOa0/+SJdJvJs359CWFFUwM=
Received: from CH2PR14CA0045.namprd14.prod.outlook.com (2603:10b6:610:56::25)
 by CYXPR12MB9425.namprd12.prod.outlook.com (2603:10b6:930:dc::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:58:00 +0000
Received: from BN7PEPF0000009F.namprd04.prod.outlook.com
 (2603:10b6:610:56:cafe::80) by CH2PR14CA0045.outlook.office365.com
 (2603:10b6:610:56::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:58:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF0000009F.mail.protection.outlook.com (10.167.248.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:58:00 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 09:57:59 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Tue, 15 Dec 2026 09:57:43 -0600
Subject: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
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
Message-ID: <20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com>
X-B4-Tracking: v=1; b=H4sIAHdjIWsC/yXMywqDMBCF4VeRWXfApDSKryJdmDhTR/BCRiUgv
 ntju/w4nP8EpSik0BQnRDpEZZkzzKOAMHTzh1D6bLCldcaaF+7qMQ1BMK/9wow6CRp+cuWc56p
 myNc1Ekv6Zdv337r7kcJ2t+C6vrxdI9B4AAAA
X-Change-ID: 20261215-usb-xhci-handoff-smi-1f3f766bf78f
To: Mathias Nyman <mathias.nyman@intel.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: <linux-usb@vger.kernel.org>, Augusto Caringi <acaringi@redhat.com>,
	<rishabh.jain1198@gmail.com>, McKenna Fan <blue_sun@tuta.io>, Quinn Schive
	<quinnschive@hotmail.com>, Bruno Filipe <bmilreu@gmail.com>, Maciej Zonski
	<me@zonni.pl>, <stable@vger.kernel.org>, Philipp Plocke
	<philipp.plocke@delta4.net>, Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009F:EE_|CYXPR12MB9425:EE_
X-MS-Office365-Filtering-Correlation-Id: 740599a9-59a7-47e6-6211-08df5ac431c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|32650700020|23010399003|82310400026|36860700016|18002099003|261009223027099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	lt//GWIwdb4DYAfR7G16T4NTHzhAv54178C+IN7Dewljj8HJoIsxM6WGoDsQuO2PGthXpG+38DMjSa+SO2o/0b8Mqu/LdKWYy5s6v7Z51gADEKPK9Wk/IV0a0mWZpk6nf/4xQq/dcS6G60aELZvYBMWHqECQDY96d0dToHJsLDljJUCkIlbFm/I0HyPL+BhuikVjf+pWqoa4K32ZDXe0/CdMSkJEnoPi0fPCUK50hutMGRnaDhFEEFoDniytD9NORS8GYRe1gFk4c2QuznTjAR7DRKA3mhUP48NdFBHu2fy7D1FPUhyT/oQBi0zRjqUPnivvce0yHUdXy2yK4k2nO6jCYTg94TJFxma6V7RymQEFWzrCnLGuw3w/WE1THj9hwTe8cM5+mTqQrThK4Exkl0stVmLtOafKO8zLjsWQOICurmWqPA1dzjG8zE7hvgbsHlVoi3ZIq8QAo2hnE9i7ruPL680LskiQY7O9EyMN3B9Nei33XP/EQx8NPubT8e+nRuPINCYOZFV0B1H9Tc5GPd1adGQzyrdylhV2IpKvPgKhs5Np+8kKV/u1wnMA6rCgqN1DUXQOX66/YbVRsOwAChokWlq+IyzNVRApIqE4PElkuXvBtfecIVtW8yVSrv+LW9ySDJTXhmxqKK2rD6soU30dnWITy2NIVCh96uWNF7g=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(32650700020)(23010399003)(82310400026)(36860700016)(18002099003)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jNthmu8vRXuNuJSXN6JG9wtmVeVbeM0I6ixn3Xn8O+PXzQoAlkY9py8CD1EGlTw3xdWQNNJDayt/ZCbprxiONFQ4xC6JLhftLzC7Ro8lNKELxBxqe8xZN3koH1P67XUAs+MlEekYq9N3td2fuTybglKdsfTa7QthkKkYv8+J88PHaF/UDC7iUylzHkhF0FcA/E1ZMWmI4T79bqlhd3y4Q8AGakKXl9wZJBjrZbq2OnZK9de6ZwtOuCEpi+OzRGiUCWOSJCVI637GJj+C/j06hwNfRuw7nv9i7MFTZStY3fifXAGdWZ/WeYPqcUkg8xG/eEqx79oop3cyNmFFFVHB5ELm0hgxoPUvr6IGrkfJ4hmRcGeRYbW3OvwFP9hZUrx8OnWSdGyPY8Dd71BElNQOQYSnCpbB+2adH82Acm4L6HLGjRTaVo+jVDjFRtOUlQt/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:58:00.4583
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 740599a9-59a7-47e6-6211-08df5ac431c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9425

This has caused some unexplainable cases that the system warm
resets from S5.

This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

Cc: stable@vger.kernel.org
Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
Reported-by: Augusto Caringi <acaringi@redhat.com>
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/usb/host/pci-quirks.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b59..efcada0a0ea37 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1202,11 +1202,10 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			 && pdev->device == 0x0014)) {
 		val = (val | XHCI_HC_OS_OWNED) & ~XHCI_HC_BIOS_OWNED;
 		writel(val, base + ext_cap_offset);
-	} else {
-		/*
-		 * Perform the standard handoff and leave OS ownership set to
-		 * keep the BIOS at bay during subsequent suspends.
-		 */
+	}
+
+	/* If the BIOS owns the HC, signal that the OS wants it, and wait */
+	if (val & XHCI_HC_BIOS_OWNED) {
 		writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
 
 		/* Wait for 1 second with 10 microsecond polling interval */
@@ -1221,9 +1220,7 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			dev_warn(&pdev->dev,
 				 "xHCI BIOS handoff failed (BIOS bug ?) %08x\n",
 				 val);
-			writel((val | XHCI_HC_OS_OWNED) &
-			       ~XHCI_HC_BIOS_OWNED,
-			       base + ext_cap_offset);
+			writel(val & ~XHCI_HC_BIOS_OWNED, base + ext_cap_offset);
 		}
 	}
 

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-xhci-handoff-smi-1f3f766bf78f

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

