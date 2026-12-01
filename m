Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145487;
	b=s2eHk2H8hae4L/dYQ7Rj2QkcLJtkLzJPehiopA9EqFBJurBE6DQ05BWrYEragIMcgUXs
	 aqG2JGiAIiYIijNFl5XEDRywaW/PO/orQMpHFHnhSvJiHAChibaJIhd4qpd6pb4LZLPtP
	 Q1t9svz3spa40+RrqN0x/cnDMmsckuowGWNPG7t52FjqgQS+8TnZtwzwR9dGYxx4MXiDJ
	 fmZ5jzo1CV6n615ncja6NLcRDdmMhwSwesJCm90JzUAcldSCLwHlpdUjY76Tq3aXnkgpr
	 AVMJWwujnRF/YEU27Dshod8EdiR1IPxxVw8m4dZFSo98oOs+mBn3nAPAJJ6mLA9uBrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=W7U8hCVy/tdyjgpiDSj5931jUWdNO1Iw8RqRttPP3b4=;
	b=ryHVTEVJ3LMu62gpDZE9NKtRPle7e2FPjVZTJWCtKoKyheaMZWtGuhTvKPPozAxs1ClA
	 63n0o73SG1PGmB1x9f7F64kLlSd8eMd2F3nd5nILch78bVKzXcGIwUmirs/kowpIDUwCX
	 MV6USKdUeo8MKw2ra5RZ4tJWzSy3WHB0gSLgzS5+YF4A7BDYwTrTh9UNbysa60x3arb81
	 O9O+593RXy6gKcV/Wx8H3avpeXfprmV3Ah6cW0yGomJKibmgxZ+pZGgq6tsKpWthUEG54
	 zKjHuqyhdM2q5TqShCmXueCipl1Fw5oLvTHNC04QCmX7rTMDWsRjHlzjCQb8OQWmsrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uvFOkbSg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.8
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010008.outbound.protection.outlook.com [52.101.46.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ABE606A31A;
	Tue,  1 Dec 2026 17:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ABE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uvFOkbSg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/dvbKCw+g6l5ARooL0HcmZzHTg8bsL4v4qB0d2hRt0Eja5gk5U9ul+4UgEVR3FgOqFSV7mAipddEYLT/y3sibjwe5fwQFC01MiyVb8Gzme5zJ0n3PjfurMqsIqEwcRKphTdZCYeZmn5T9q2mL5UqfEnUMpHrHC1Axi92zyC8xTlW9gIArQqoph+awCjo+8sOFJqJQKKAhxEEXw8l0aqVFqQdWCTWQkF3y5eODJ/hVpFwOGM5fPoHl4ZpYOwebFDNQVgccv5YrDG4QIs6js44OjrexmhsHNPBBVqr5wFQ+Tt5/SbfdHCDPPCNW8xvyY2j6AlLeHAtr2vNai46eb73Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W7U8hCVy/tdyjgpiDSj5931jUWdNO1Iw8RqRttPP3b4=;
 b=vrB+WqBpVOBkJAMeDjcPsIgj2vs1bZbteoTZ1s+UH5AGWJ7f7XzUBPnO2ZRJCiiU2aPXaO7sGFbYzHQSnk45fsaiTTkPeXrWwUENzfHVc0sxcDJFfRXxP9miDgBzqogQR296yF6tr3dVxP1Zapmk3OPMTNjDHCLoUqaaZ5pY5tbsmfAZSFtqRSVn7zg+K+Bj+s9mMIAcWeJko0p6lVcG9WBzIVMiRTu7R/1anRDmz1urSn25/mzm0byBc+qkK/2FVaOM+lPUBpHWp9WPezOu+c6syGOWo8sMaYAa6fndtZIjoUxZXx9rumLlTVtGTpSx0/lKOyNA5Qjg8XZUG65U3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=synopsys.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W7U8hCVy/tdyjgpiDSj5931jUWdNO1Iw8RqRttPP3b4=;
 b=uvFOkbSgLhHbCGdns7lX2t1hbs2wm8zItesCL49cy48oQ/AzHxAYQFjBOWjkdI1R3sownDrEESStmeJCDbRBxXcxgyayCUZV1nrWDXvJC9eBSnX/HJRgUDHpC//Q8uqOZyE8mBS0eR/QbtbzRih7ODyjQoqMnIz7DpANR8z3RME=
Received: from CY5P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ed::10)
 by SA1PR12MB9248.namprd12.prod.outlook.com (2603:10b6:806:3a3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:18:01 +0000
Received: from MWH0EPF000D894C.namprd05.prod.outlook.com
 (2603:10b6:930:ed:cafe::28) by CY5P220CA0003.outlook.office365.com
 (2603:10b6:930:ed::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 17:18:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000D894C.mail.protection.outlook.com (10.167.249.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:18:01 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 11:18:00 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 11:17:59 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 11:17:57 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <Thinh.Nguyen@synopsys.com>, <gregkh@linuxfoundation.org>
CC: <linux-usb@vger.kernel.org>, <git@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v2] usb: dwc3: skip extcon lookup for fixed-role mode
Date: Tue, 1 Dec 2026 22:47:31 +0530
Message-ID: <20261201171731.730281-1-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.44.4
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894C:EE_|SA1PR12MB9248:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f9e3080-e84a-46cd-8c63-08df4fcf0d80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	N9XzXnmB/nov4ZulqtTjgiW4Hmzlw4Ljc7MhcoQ4fpx8vR2wYqScdcytleY9Q/M/bPwCvJ+sZiduseBaznO/J70sjoUg4Yg+2xAc812OdYQTl0zDLmECvP892DJ2MMV/Y/A56tGO9jpcTAW5nczqiVwbuuGg/IBJpfAyT5LuFvTifskXc79FZWHrGONYZKxkR1dbuWlFONM0EEjC7oQzMPU9lcM11cTNyFHndoWuBK4+npNS50Cr3tFegU2DR4fIPGCKnLL4RlQJjIESN7aRRL8Gss7DY9xMgHSh2WbAy1ogKkFhqxpqT5ehNQplVmYIc6CXYrUdaexeqgG/2HQdv9TY1ISQG7UmHsug2wj3u0aGB7zmlyjIo8JQGgRhsaoxqGOgilVbTnvDD6MFmaa8k5OBH3RD3hPGQqVQ/qrNyrzx+MEYxzkEm1nqgfrmxTZjDgK3BNDvZ7uoRCYIFtUNTrPU8p/Yhax3Jkt9MsMSLaQrQ86SLDqt5nuGBcHlTfD6hJqIxRZCe0WXyUwKcS7GnBUs/jYmQJieGtlr7WWEET9qjIq9SGzrlPQzxGFiDmdY00nUKioKKkIFpuPSZwsAqNE+uc+tr70ssYcUIFOclw2Ke26gQn3T3bkCJdD/w63WuCwFB3/ZxKGoZZ6Gz6krSD1Bar/agsQJPufz+nr3tiz7ikqsGpVm2rSf1BeK51qS+cjaW75ci79kXN0MNKRxRw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SLadanb8B8jHtYMT6jzhhLQXZlLNQh+vycO1Vma4rLHod18V0UfFzNN+/hEqzk1/ZP6E4pkXpnDJjKbNysTK+hePEr4GQWy76+BdBVKg/FycXb5l57lO6JUQ9gig2sajpWvpfmmUhgBR65fkIes8GGAYCBsJ6KBEPey/Vv0sspxGaHk8yaIiqG9m1tyV9w+u5Tzb0Sdkf+nm9b4sxGVAC9RQt7fJ6F3tHYiPO43EHXNCz8UtAnj8KZoUSQnQXFeu6bXaE/5ILMyA8al4UiTbkG3D8rPqTbm3eKJRsE/rhLteyBFAbHSJ3FrJM+xtmcA/XQUrVKKIrkf2b3CY55/i2Nf7ba4vtEaQw+0gFbC+eiGyTN+nO58gWaj8ReMyAaZTs72RSfAz8RRcKD6RvRtjz42HP7AbiHZZSHh7KlulFGn3Wng9qajHfktOIoUJ9K6K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:18:01.1848
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f9e3080-e84a-46cd-8c63-08df4fcf0d80
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9248

As a last resort dwc3_get_extcon() walks the OF graph from the "phys"
phandle and asks extcon for a device bound to the remote node.  A PHY
"port" node no longer implies an extcon provider though: it may link to
a Type-C controller for orientation switching.  There
extcon_find_edev_by_node() returns -EPROBE_DEFER, the same value it uses
for "not registered yet", so the probe defers forever.

An extcon is only consulted for role switching in OTG mode, so skip the
graph walk for a fixed role.  dwc->dr_mode is still the raw device tree
value here, as dwc3_get_dr_mode() runs later, so also account for the
roles GHWPARAMS0 and the Kconfig selection force.  Factor those out of
dwc3_get_dr_mode() into dwc3_get_forced_role() so both callers share
them.

Fixes: d182c2e1bc92 ("usb: dwc3: Don't switch OTG -> peripheral if extcon is present")
Cc: stable@vger.kernel.org
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
Changes for v2:
- Add CC stable kernel
- Trim commit and code comment description
- Create common wrapper for dwc3_get_dr_mode and reuse it to determine
  fixed role.
---
 drivers/usb/dwc3/core.c | 76 ++++++++++++++++++++++++++++-------------
 1 file changed, 53 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index f4aa6a01e500..9146d06e7ee1 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -46,6 +46,31 @@
 
 #define DWC3_DEFAULT_AUTOSUSPEND_DELAY	5000 /* ms */
 
+/**
+ * dwc3_get_forced_role - Role forced by the hardware and Kconfig
+ * @dwc: pointer to our context structure
+ *
+ * Return: the forced role, or USB_DR_MODE_OTG if the role is not forced.
+ */
+static enum usb_dr_mode dwc3_get_forced_role(struct dwc3 *dwc)
+{
+	unsigned int hw_mode = DWC3_GHWPARAMS0_MODE(dwc->hwparams.hwparams0);
+
+	switch (hw_mode) {
+	case DWC3_GHWPARAMS0_MODE_GADGET:
+		return USB_DR_MODE_PERIPHERAL;
+	case DWC3_GHWPARAMS0_MODE_HOST:
+		return USB_DR_MODE_HOST;
+	default:
+		if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
+			return USB_DR_MODE_HOST;
+		else if (IS_ENABLED(CONFIG_USB_DWC3_GADGET))
+			return USB_DR_MODE_PERIPHERAL;
+
+		return USB_DR_MODE_OTG;
+	}
+}
+
 /**
  * dwc3_get_dr_mode - Validates and sets dr_mode
  * @dwc: pointer to our context structure
@@ -59,31 +84,23 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
 	if (dwc->dr_mode == USB_DR_MODE_UNKNOWN)
 		dwc->dr_mode = USB_DR_MODE_OTG;
 
-	mode = dwc->dr_mode;
 	hw_mode = DWC3_GHWPARAMS0_MODE(dwc->hwparams.hwparams0);
 
-	switch (hw_mode) {
-	case DWC3_GHWPARAMS0_MODE_GADGET:
-		if (IS_ENABLED(CONFIG_USB_DWC3_HOST)) {
-			dev_err(dev,
-				"Controller does not support host mode.\n");
-			return -EINVAL;
-		}
-		mode = USB_DR_MODE_PERIPHERAL;
-		break;
-	case DWC3_GHWPARAMS0_MODE_HOST:
-		if (IS_ENABLED(CONFIG_USB_DWC3_GADGET)) {
-			dev_err(dev,
-				"Controller does not support device mode.\n");
-			return -EINVAL;
-		}
-		mode = USB_DR_MODE_HOST;
-		break;
-	default:
-		if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
-			mode = USB_DR_MODE_HOST;
-		else if (IS_ENABLED(CONFIG_USB_DWC3_GADGET))
-			mode = USB_DR_MODE_PERIPHERAL;
+	if (hw_mode == DWC3_GHWPARAMS0_MODE_GADGET &&
+	    IS_ENABLED(CONFIG_USB_DWC3_HOST)) {
+		dev_err(dev, "Controller does not support host mode.\n");
+		return -EINVAL;
+	}
+
+	if (hw_mode == DWC3_GHWPARAMS0_MODE_HOST &&
+	    IS_ENABLED(CONFIG_USB_DWC3_GADGET)) {
+		dev_err(dev, "Controller does not support device mode.\n");
+		return -EINVAL;
+	}
+
+	mode = dwc3_get_forced_role(dwc);
+	if (mode == USB_DR_MODE_OTG) {
+		mode = dwc->dr_mode;
 
 		/*
 		 * DWC_usb31 and DWC_usb3 v3.30a and higher do not support OTG
@@ -2003,6 +2020,15 @@ static void dwc3_check_params(struct dwc3 *dwc)
 	}
 }
 
+static bool dwc3_role_is_fixed(struct dwc3 *dwc)
+{
+	if (dwc->dr_mode == USB_DR_MODE_HOST ||
+	    dwc->dr_mode == USB_DR_MODE_PERIPHERAL)
+		return true;
+
+	return dwc3_get_forced_role(dwc) != USB_DR_MODE_OTG;
+}
+
 static struct extcon_dev *dwc3_get_extcon(struct dwc3 *dwc)
 {
 	struct device *dev = dwc->dev;
@@ -2032,6 +2058,10 @@ static struct extcon_dev *dwc3_get_extcon(struct dwc3 *dwc)
 	    device_property_read_bool(dev, "usb-role-switch"))
 		return NULL;
 
+	/* An extcon is only used for role switching in OTG mode */
+	if (dwc3_role_is_fixed(dwc))
+		return NULL;
+
 	/*
 	 * Try to get an extcon device from the USB PHY controller's "port"
 	 * node. Check if it has the "port" node first, to avoid printing the

base-commit: 3a8ea89f018971d8b595ebf61022871d991a0299
-- 
2.43.0

