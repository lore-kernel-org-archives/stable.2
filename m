Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591937;
	b=LtKFeYL0O7P2FJqI2TnJK14/VNio0WMSxC8WRgPYIdHdKz/Zuo1rYmgLIM5lsRbxEVY/
	 84xI4UJKFIoTA8k2hQm5ueWuj4pgxXbGCe4uP5luliSLfKHG9MzukKqnv7QxlK6Hc/Jhx
	 t4mCIAI0z4QCbeCr0Y3ww9mPLnUsHAlNlBUUF4y1HdZTsqVtpBvOhWb/bStoRA/QPFrOl
	 TZRjLHr2xaFI81KMQoyVZRFKUgUhMCWXDqXjFlrv3kcbxD9cTs7rP0Ga7EMcl8bEN+pqV
	 u0HKlCrKoja/bPnzwsnjTeOR9VdQttkbQGsVWFrq1JMss2tYksY6sjVq9OcshcycpLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591937;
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
	bh=7k1Psq95GPvhAixUcHsLfawyE/bUva06BGA7pNYp1Uw=;
	b=xaZwOVadhpkj7KcD1nJ6szLDKsFdvnUu3hdkRU3z0MYiAdsUGzbXCnvPMywwkvltzi5B
	 88yxMWPeLrgE/4cRKf+diU63+J1DKdWMgSvx/ySGs2KGSTrM1CLkKJGp27s8yjD/O0/77
	 TAkcEmFL9nMe34Ki9373v168dL6/gCE24DWNfBCU1iL2ujKbbQsWq2XwQdaKNRWaD7z+P
	 ME0z01WjXvR75F7nwQccAXYmMc5ibO+/BHqjLoKYu5M6mlvhe4jqdKumbBY1uTOov7z82
	 xdwD3rkFA1cmqRiWkJMcIDV3b5hGE/rWGM8fXk8fGkryYhDXxRCHVdaA2i2+P9TBBog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=luDrRaH3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010016.outbound.protection.outlook.com [52.101.69.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F07B606A696;
	Fri, 18 Dec 2026 11:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F07B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=luDrRaH3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d32/3kRUYbpIbj1yffTXRuhnkVfFWts2G1q5UxFohCeUwJoljeROmB+rK+LIWIDz2D4P0ohbyLrGgDz10zTUonnPPi2s2xCfVNAM/K2Xr1xUvstnQeI5I0T7YZ1+GHUJhIAGBndHFGXXnolfAOw5zCoo16qiR40dtBjDugikG8AymQ9q7XNEhKU3qZZ4cx1XmZb3jMYxDwp+fEZfflTOlNXjtcmNohnMA3/L6vobifaTxpWpVbBNFzPQBs5QDO5ceCR4BJakT5bFGoUSCsLaCyLpFWL4Gg4f+o2o1B2rtdt5KitRvagQptngjn488xFTK1gWa43BcC2ovVVVkdqJiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7k1Psq95GPvhAixUcHsLfawyE/bUva06BGA7pNYp1Uw=;
 b=B1yAV62Tv0m3URG+A4DAg2CxvFuNN0GeRRFKjpH//cRzNKt3Nn3/zgMEDZaOzeHTOpgV9uhK9XHpXifXWWdPGvj1j4lsNZ6zFDLyrFuJxMJRtvsOx76b0PSGuuR4oTNpQ+ejkuts9+w7pVTNmUvHcLpvDf+5ljnb1zDBX3TmYo83ZybCYUCg7XSwAP0r5YoJM1Cz/sbyaaLDWias7G9vG8Gp0kZMnlwsKkXUbFjqsvNfh7zywE9uZQ1xx01bfV241vRZcpvlY/Mp3vrVoThtmPXjA6ifUuiq9MPXhY/hIUXv9vvsDqz3HQydwsza1v20Lmh9dK/IaiwYhFwzxpgWYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7k1Psq95GPvhAixUcHsLfawyE/bUva06BGA7pNYp1Uw=;
 b=luDrRaH3YClTAYaclEpqWJz0ilTCPsbocdzPoVucmAkzKZgdF6JwGCLN88OVFGlUkpo+0yEV99ALL5bSYgG8ylDJVMT/6UslHnn7FUTGoaQH9W4Y3drqnuyCEbG1n7uy13NHlLLV02FsQ/EBdKwKU6axyMAVv3kVoflPebNPDbsVAx1uiCloOiq6oMVVM5b8ZeLElYZ0cjO5IIzpZ3iF6blyqpMSVD+5MeEybHLIxbKlsBQSU0UNATPPAWMoJp4ZxWRIsobIIr0BZq7jAcYOomoPdDnLn4gtqSNeU/+oot8KL0qzsEv8p+s03NhvMMCabsTAz5LWjs09M/msQ6QUVw==
Received: from AS4P195CA0001.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::8)
 by DB4PR10MB6968.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3fb::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Fri, 18 Dec
 2026 11:05:33 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::6a) by AS4P195CA0001.outlook.office365.com
 (2603:10a6:20b:5e2::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:07 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:31 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:27 +0100
Subject: [PATCH v9 12/14] usb: dwc2: restore peripheral mode on low-level
 enable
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-12-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000092:EE_|DB4PR10MB6968:EE_
X-MS-Office365-Filtering-Correlation-Id: d278bd5d-bfac-4032-998c-08df5cf6d5e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|82310400026|36860700016|23010399003|376014|56012099006|11063799006|3023799007|18002099003|18092099006|22082099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tY7ROxObuxjwdsuHNO9eyLgOgagcfaXpXGmsGYef8qtDK7XfZ97rAOu2Yz5smOPvGafIPtincUdT3DjrYbM91YS7zmVbdVYzjGQ9Sy59Q4XRDncVhaIsl7ni0jSu/ZQDaFAh0gFkhh1HpBKvw0zIyQL6o1xlAMU2YmmUUxBlfhAiupV7eV7+gnjh++zUWEdP7qbjVswoAYNvdUPX0fBdS1YLUkYbapZstZAP7S1xUK2f4koCA/Hs6DfQ7fYVRaOCLRZg2bNYOVIPy4NsEwLn9O6iY+y3DBXgjNTEc/I60zNhrRGa7GsgWguX0s0YxRI4YRcebCwlS4ddkm26Ibzp55HA+ciJQvJVLojWwlwUe7G9pvhedTafk+Vv2EfuF9W0pk/XW9n24azYCRLuRdqKDJ3McFh89zAyzQ8296SZrRMl0CZGYP5vLDXClGpW0Bn+KWbCORPKptuYGu94lQV/OaLWBBDDt/Tntr67F7kuZGWkipgKDz5AT6sepXmhe2QTW0GMVZVLUUfmxieyuaf4CZvPPBLa+BO89fns2ef1qoXZNNpFCZXAz64F/Miu52dMADsVwZq0XNVYJzPoboQ3zVSKld1c04rUt3lGEr6Th48ERv//3V9dAX32DG/ciH93Rog5MVZ2Lyq0QGNhpa6xHw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(18092099006)(22082099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ik1SBMgTcO5cVDoedjT/bbXa/o4LIMhNM66nskN47dM2SAb1AmyYvQ0Dr6LQxI9DEY58zy7CnwHV2ifXPcFfrj5lQ4Fz6owDfJPRvgVbU2vqkrAbsOpNLvKvhbZzpe+HtI9yDQ831hPMKRkHUT0M//R5qbrhEi+EuSVx07RukgtqeQDv/5OUxMHN61qjcL9kI3nUfCGGLwDYWoWk0RdPmq7BV5jM8/wF6zlVGgYBQpVpmJWyd6gp5D9hOAqlunLc5xeovu0dR0ox+VH0KMaRx6tMOicAEhcqjFc/VnSbk96WL5IUINiJvkwQqPsIS3GXJPxZJevgcx3mMZnwRog04FPj20atmkottr4+l8KyTO5ZDlu3pOqa7cRerUUj0m0fx2vsFd8oeq/LK6/ELwHBI3D1Z4K9AN8ItvUx0kHv8VHX5ghnR/eOuPiXQ6oxXLlt
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:32.9141
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d278bd5d-bfac-4032-998c-08df5cf6d5e3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6968

In peripheral mode, low-level hardware is disabled when no gadget driver
is bound, so system resume skips mode restoration. If registers were
lost, a later gadget bind may leave device mode and role-switch session
overrides unrestored.

Restore them in dwc2_lowlevel_hw_enable() when gadget start enables the
low-level hardware, unless internal power-down is retained. Factor the
restoration into dwc2_resume_mode(), also used by dwc2_resume(), which
enables the low-level hardware with __dwc2_lowlevel_hw_enable(). Hold the
role-switch mutex around the mode restore, as dwc2_resume() does.

Fixes: 2b94b054ac49 ("usb: dwc2: fix hang during suspend if set as peripheral")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-usb/sashiko-outbox-219235@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Hold the role-switch mutex around the mode restore.
- Restore the mode in dwc2_lowlevel_hw_enable() instead of
  __dwc2_lowlevel_hw_enable(), so dwc2_resume() keeps restoring it in all
  modes. This also addresses a Sashiko finding about the restore being
  skipped when phy_off_for_suspend is false.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=12

Changes in v8:
- Skip low-level mode/session restoration while internal power-down persists.

Changes in v7:
- Factor dwc2_resume_mode() here for platform resume and low-level
  hardware enable.

Changes in v6:
- Also restore the role switch session overrides with dwc2_drd_resume()
  when a usb-role-switch is registered in peripheral mode. Issue raised
  by Sashiko.

Changes in v5:
- New separate patch added since issue raised by Sashiko on next patch
  pre-exists, e.g. missing forced mode restore in peripheral-only mode.
---
 drivers/usb/dwc2/platform.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 974767a709c2..93e1f604dff1 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -104,6 +104,15 @@ static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
 		(PCGCTL_RSTPDWNMODULE | PCGCTL_PWRCLMP));
 }
 
+static void dwc2_resume_mode(struct dwc2_hsotg *hsotg)
+{
+	if (!hsotg->role_sw)
+		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
+		dwc2_force_dr_mode(hsotg);
+	else
+		dwc2_drd_resume(hsotg);
+}
+
 static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 {
 	struct platform_device *pdev = to_platform_device(hsotg->dev);
@@ -169,9 +178,24 @@ int dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 {
 	int ret = __dwc2_lowlevel_hw_enable(hsotg);
 
-	if (ret == 0)
-		hsotg->ll_hw_enabled = true;
-	return ret;
+	if (ret)
+		return ret;
+
+	hsotg->ll_hw_enabled = true;
+
+	/* dr_mode is not known yet when called from probe. */
+	if (hsotg->dr_mode == USB_DR_MODE_PERIPHERAL &&
+	    !dwc2_in_power_down(hsotg)) {
+		/*
+		 * Gadget code manages low-level hardware on its own. Restore
+		 * the mode and role switch session after register loss while
+		 * it was disabled.
+		 */
+		guard(mutex)(&hsotg->role_sw_lock);
+		dwc2_resume_mode(hsotg);
+	}
+
+	return 0;
 }
 
 static int __dwc2_lowlevel_hw_disable(struct dwc2_hsotg *hsotg)
@@ -793,12 +817,7 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		spin_unlock_irqrestore(&dwc2->lock, flags);
 	}
 
-	if (!dwc2->role_sw) {
-		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
-		dwc2_force_dr_mode(dwc2);
-	} else {
-		dwc2_drd_resume(dwc2);
-	}
+	dwc2_resume_mode(dwc2);
 
 	/*
 	 * During suspend it's possible that the power domain for the

-- 
2.43.0

