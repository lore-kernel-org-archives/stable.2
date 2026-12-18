Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591936;
	b=C8WxolN13zVkTmdbROeJW8/zYyeu25KDghskQGHf6usb8hwgTU8HE87AgPuXGbeslbr2
	 qbc7ahaqe5E4Urg2ZaHY+VxllzpBQxi+HCFCGhoR7TQXajyZXNjR/GvzD3HFhg8Eft8wc
	 ApnuiP2KsqPhdZy9R27ejYLnFb/8pTKWKxTCnyYUdsoVFWGv8GhfCUDsaw/v/7XSA8ejR
	 kA0d8vgTslPdfvpPsozL09WBcOUUXzv3Em0DUHm9OL9wE953GC6NUqxhMTzeaiNUcaFsa
	 sM5GvNn+e+ex5UULNQl5ofZYNLlnJsTxofSoIUC4b8jzvC9mEp5qowX/g/liHxg4aKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591936;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=T75btNuUHgFxJKQTQiXPrmZsFO2tNXlxLkWI2nmrBBk=;
	b=S5uCeK+pEoihgKLs19fkGgYa5pdcLNzoQT4phoNbH1sKttw0RrLunHEIilPEH72BHzB0
	 3D0odb7wMSZLImAwH4U4yhrA72NtRiWmfPRBeZ6SO9SdLMN07Wyc5gKOAgXsUJtoOUK66
	 jXUlDsSMITXtNxVJ2BrRRrHaR0E6ePYM7fu5+e/rxq0UKsE+MLdA5u5WX358PCNSBJe93
	 iHD17S2q93PSavvtys80/NgxAZ1V5+iPIAk0CX3Iar7+eKyJZxQQvE5XNDFPuBZjMvZvO
	 NCsGE/2+lGpzWFucPFbGJnxmr3N9JrDV2quFjRFEgdSnn8U80HXHtsv4Wf5fgmOQKmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dc6t7amx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.25
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013025.outbound.protection.outlook.com [40.107.162.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439D3606A698;
	Fri, 18 Dec 2026 11:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439D3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dc6t7amx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VORkVCk4w/tW0GmOV/o83qs5VvunsKU4pgzxpR+Nr8YZKH2l7npsQvGAALuMTVrA60WXr6hDxPwod27sdXu4hpNx9tKu60YIqL2IQkZKDjCtE0oPv8rts3seUto5qC/Xs/UmxLbxM09l3LmzMwE4fjI7lV3G+bedmr2Id77j1iBzOYmHZDBdElZFMIZnR0wSVQndvi1iLjVdYkZFoz8NVfAKjxSHcJJuXIB/tDG8YG9wSO72dTtlSdTBwH5uJIr1qT4nQZseUiNLzQYGDpZLrSj//+WkJxsKG7Tgt6X1OwsAVvJb/OdVCbGBiW/KE8GHr42dwnHksnnj5U9yTAUjgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T75btNuUHgFxJKQTQiXPrmZsFO2tNXlxLkWI2nmrBBk=;
 b=hqfjp09qouOxMoiV1fsdmcvWFFEmR68TjG4mlKEIlMhc1BH0h7OeR/x/SsZOXOFgf/PiFqniail5t8Q/Sz28XSIbm1gyJp3jhpOdbqJhKAFGPkfXEkKHtJcK471bPbANUMa0njXR8kG+edFE3AjtQeId2E0e2+4EBO7QTZx7vebCL0tJumDqtmhKZRIQ9crmfCqsNFzTVaL86AQ9z7EgaRx3tm9mxXHv3Fo/2eI2phwaXrp8nvTDN92fYx5C3b9VXVYpeE89BXbBmeQXAQ1NVWDAIvbGcdcl5RZ3dPKOTHPkgXEYlqIp+zZraokSZPBuSs7SYmyZnKJGRnl1RLln8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T75btNuUHgFxJKQTQiXPrmZsFO2tNXlxLkWI2nmrBBk=;
 b=dc6t7amxtQPkKlSIjInIZbd9+HU5YNb047liTW7noyaEdNaCK+NQ20VMuNekmnZfu530GRYQ5axPp2kFPCiTT2RADoLFUH9K+8czgwEbxb51FYTZ34Zy582ZC5+J3cDCDn/ariNxEbdcFD/YqX74g8Bf5Rrfa9KQ2ERTKapPLtbExrpGdxET1sMrfaWDkppLO8cVaiCfqgtEBJFwXXheqYA5E0EQ+RdpGAGcswoxtGAoWOBMvKNoFA/T9FNgLEiR0I9YWd8/mHo1DepmCU0qaIxbx2NNuBRXgm1kGzt+5+XkdBlCaldU0AD+DPwjOwz8FvQkRUpbVmOe/nRNYtMpvg==
Received: from AM6PR10CA0055.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::44)
 by MRWPR10MB9627.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:501:9c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Fri, 18 Dec
 2026 11:05:29 +0000
Received: from AMS1EPF00000094.eurprd05.prod.outlook.com
 (2603:10a6:209:8c:cafe::a6) by AM6PR10CA0055.outlook.office365.com
 (2603:10a6:209:8c::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000094.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:29 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:04 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:28 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:23 +0100
Subject: [PATCH v9 08/14] usb: dwc2: fix resume with retained internal
 power-down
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-8-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Douglas Anderson <dianders@chromium.org>,
	Stefan Wahren <wahrenst@gmx.net>, Artur Petrosyan
	<Arthur.Petrosyan@synopsys.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Jisheng Zhang <jszhang@kernel.org>, Felipe Balbi <balbi@kernel.org>
CC: <linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, <stable@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000094:EE_|MRWPR10MB9627:EE_
X-MS-Office365-Filtering-Correlation-Id: cb03996e-2857-4a67-4cb4-08df5cf6d3ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|23010399003|1800799024|36860700016|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	N4hjemNBGrm3Yq1Vq8K7VezpNQq4OsfP+C1K14w4H7P48nClvQNpuMaRykHlz2hsOtlZvF2zjO6IgfMdQuaixvOv/sdf5lp5/uN3ZKHJm3n9/SPxe5cu4f1gH+6l1rJ5cUb9KTc2UUT2yqm9vnlFpZAinTiw0BxZWMR9dv6eNy5PRPSc5jLIPlA/1BI4b13pbcZMnYGH4T/EIxfxqH+XwnVI00ognIqorffgM/h3nlXKxdsC4O2TZFkM8eN0ffFgBp7FXT7gbdRziqd0m+5F+OMAQkswO2KgkEq+JY65mmdxsZL1Y7l2RDfAdGvsSC7GDXBVeeojJPWSELT6ZlSB6ASJ+lTlHl4fbDw+AY8GZpcOSl+MHeHx8RU5TpkHXW46lyJ7KjOSsXGa0bl6qfh2IQiLQr/nQETgGYBQdTzKgxAx+BPm95ixUZ+i6m10/NXwNL28jh9WFlxbqTdbBjfkzQ9V5mMnRso/uWKJlouRuebAO0TjEXxnM01AIGgeumX1zFfvvjQGElC8agSIGCkUcLB0ba3s4Y/DVRDKWgC3tURWgCI3bOXH8Ox2xpHIKr8+toGtWtE2hehMyhll02UkTl/5/dI3xkwTUWqcOPx9KwizslytbYBrVCX5upH2v5hhiJUg1KGD2Xakj9G+ow55uQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(23010399003)(1800799024)(36860700016)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aAJB1Aa4ecHIH6vhU9kNTiG0z3rN9Ad1ejVUuWQFlauMW4DlVbv2lY/5Z59JlTauOvpGVr03wjs9Z9RvpCHChqX6CTWIuLGyXDXocdSpTbimujzTKGwiCdN2yp4Bw5oLK6G+FmDNzy+r2jp190Hwjnvr4F4KM2Au7wzfDQsOZzqpaGRqp5BmbPVHFzXSwbZ+XnU9LYlk3dgIgFQ2zaKLsyfxHtzySqUlFPCmAOvWk1y/s1pmVW/UgSO9indw8n/AMZaKPsfKKrGN2ADP1y5zBPevuoOJQuwYaeneV/2ALmiFkBS8IP5a6Ciqoyb/KbfztsQBznNyX60uhWMgkvAeVIMxYEOPT6m2AYI9iEgAOckQQsBd+vWWMKcp0mgmSciVNQqcuVAvJk/LI/fwLk5n5MyOsgSRaiXY036jmJhpcLUFABP/Gxj8onFo1bv1Z8tX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:29.2130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb03996e-2857-4a67-4cb4-08df5cf6d3ad
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000094.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR10MB9627

The controller may remain in hibernation or partial power-down across
system suspend while the SoC power domain stays on. In that state,
GUSBCFG may not be readable or may read as zero, causing the TOUTCAL
canary check to misdetect register loss.

Check the power-down flags and hardware state before attempting
recovery. Leave retained power-down state to the normal USB resume
paths.

In dwc2_suspend(), use the mode saved on power-down entry, as GINTSTS
is not reliable in hibernation. Skip dwc2_drd_suspend() to pair with
the skipped dwc2_drd_resume(), and keep the register backup taken on
power-down entry. Disable the IRQ around the power-down checks in
both suspend and resume, so IRQ-driven power-down entry or exit can't
race with them. In suspend, re-enable it before the clocks are turned
off, so a pending interrupt can still be handled. In resume, re-enable
it once the register state is recovered, so pending interrupts (e.g. a
role change) are handled before resuming.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Disable the IRQ around power-down checks in suspend and resume.
- In power-down, use the saved mode in suspend, skip dwc2_drd_suspend()
  and keep the power-down entry register backup.
  https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=8

Changes in v8:
- New precursor addressing Sashiko's retained hibernation/PPD finding.
  https://lore.kernel.org/linux-usb/sashiko-outbox-253901@kernel.org/
---
 drivers/usb/dwc2/platform.c | 72 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 59 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index c2c32815c24e..89777cd4c546 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -11,6 +11,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
 #include <linux/of.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
@@ -91,6 +92,18 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
+static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
+{
+	if (hsotg->hibernated &&
+	    (dwc2_readl(hsotg, GPWRDN) &
+	     (GPWRDN_PWRDNSWTCH | GPWRDN_PWRDNCLMP)))
+		return true;
+
+	return hsotg->in_ppd &&
+	       (dwc2_readl(hsotg, PCGCTL) &
+		(PCGCTL_RSTPDWNMODULE | PCGCTL_PWRCLMP));
+}
+
 static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 {
 	struct platform_device *pdev = to_platform_device(hsotg->dev);
@@ -651,17 +664,33 @@ static int dwc2_driver_probe(struct platform_device *dev)
 static int __maybe_unused dwc2_suspend(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
-	bool is_device_mode;
+	bool is_device_mode, power_down;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
 		return 0;
 
-	is_device_mode = dwc2_is_device_mode(dwc2);
+	/*
+	 * Keep IRQ-driven power-down transitions out of the checks below.
+	 * Re-enable the IRQ before the clocks are turned off, so a pending
+	 * interrupt can still be handled.
+	 */
+	disable_irq(dwc2->irq);
+
+	power_down = dwc2_in_power_down(dwc2);
+	if (power_down)
+		/* GINTSTS is not reliable in hibernation, use the saved mode. */
+		is_device_mode = !(dwc2->gr_backup.gintsts & GINTSTS_CURMODE_HOST);
+	else
+		is_device_mode = dwc2_is_device_mode(dwc2);
 	if (is_device_mode)
 		dwc2_hsotg_suspend(dwc2);
 
-	dwc2_drd_suspend(dwc2);
+	/* dwc2_resume() skips dwc2_drd_resume() in retained power-down. */
+	if (!power_down)
+		dwc2_drd_suspend(dwc2);
+
+	enable_irq(dwc2->irq);
 
 	if (dwc2->params.activate_stm_id_vb_detection) {
 		unsigned long flags;
@@ -694,13 +723,16 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		regulator_disable(dwc2->usb33d);
 	}
 
-	if (is_device_mode)
-		ret = dwc2_gadget_backup_critical_registers(dwc2);
-	else
-		ret = dwc2_host_backup_critical_registers(dwc2);
+	/* Keep the backup taken when entering power-down. */
+	if (!power_down) {
+		if (is_device_mode)
+			ret = dwc2_gadget_backup_critical_registers(dwc2);
+		else
+			ret = dwc2_host_backup_critical_registers(dwc2);
 
-	if (ret)
-		return ret;
+		if (ret)
+			return ret;
+	}
 
 	if (dwc2->ll_hw_enabled &&
 	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
@@ -744,17 +776,31 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	}
 	dwc2->phy_off_for_suspend = false;
 
+	/*
+	 * Keep IRQ-driven power-down transitions out of the checks below.
+	 * Re-enable the IRQ once the register state is recovered, so pending
+	 * interrupts (e.g. a role change) are handled before resuming.
+	 */
+	disable_irq(dwc2->irq);
+
+	/* Leave retained power-down state to the normal USB resume paths. */
+	if (dwc2_in_power_down(dwc2)) {
+		enable_irq(dwc2->irq);
+		return 0;
+	}
+
 	/*
 	 * During suspend it's possible that the power domain for the
 	 * DWC2 controller is disabled and all register values get lost.
 	 * In case the GUSBCFG register is not initialized, it's clear the
 	 * registers must be restored.
 	 */
-	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK)) {
+	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK))
 		ret = dwc2_restore_critical_registers(dwc2);
-		if (ret)
-			return ret;
-	}
+
+	enable_irq(dwc2->irq);
+	if (ret)
+		return ret;
 
 	if (dwc2->params.activate_stm_id_vb_detection) {
 		unsigned long flags;

-- 
2.43.0

