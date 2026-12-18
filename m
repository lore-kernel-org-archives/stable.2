Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591934;
	b=49Rhsu0Bs6W72gXJbudP6wtBAzAEyiYZ+ROB3of5Gf/zP4r6Y8BuLwf3veC89ZUcbhpr
	 pL1oLH6iX5rTVWNVOoPDPscVZZw4DfWR8thZfVIVyXfkH7UAuVC1/NiV0DVygjdcbhPUT
	 T3FZLP2C421Jh5NfNTgvpi54PX2Rpl14r9szG4vqmlnac4r5OWKmXULpQy56h9OaZNC6B
	 OsYSnkbk5ven2+8Fey4jwwJJsL8n4PtoE4NKTsE9cel1p8vFwKNgR2HMz19hfniw9nrh3
	 p6mY2ibpRWH10bwmYtutSCZHgFmDgsAKtz//INTfkjjgoq2BaL8qYaKffnJrGWEBJ/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591934;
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
	bh=MQMP2WI0Guh0M1rI9lvPdQwOP4WyEwv0cuTua9vghiU=;
	b=ZPgOm8g3JMAWFqB6MnycEsYmo7e28XzUU6ULwEQVoCe2trIv3+0SkZnukI54QmbPfRcb
	 Sxr2TdASc4lmzcS3NFb+Yo0TLp94wJk/sYden8DbYWQLgA4zLb53MX8QHLOTggFIPnSz3
	 uSkGAU/uYw8lzlbE0A3dKBY7d5nsdZ/O74QJb9rxcDTUjEGKnbLxZueECs6+s96sxjxip
	 uSsT7yU7MkXB6Mja/HdlPz329CTH0vp52Me1iYhFJKb5OKiqAveHKBKv1fJVZqPos3Bzt
	 wGcFqmQ8Ey//+5RjVq+NiPKQtb9dfmAaMKQUBbL54fx7aTiUvqd5NbPCwxyxVYbcz+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=W7qiCoVX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.41
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011041.outbound.protection.outlook.com [40.107.130.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674F9606A684;
	Fri, 18 Dec 2026 11:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674F9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=W7qiCoVX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ug5F+tZ8xSCq0foQy4zQGmdfqVNUhAWIsQr+WEAqt/SoFMVhElMl45KHeBeVqjON7nChouPpMWSkZw3kGvUUBembWxxVIOpUyFfEEn6DP48h+HWn7Zllzb9lXtFQ+RYzav40CIBLPw2iC7MiLB2gWwmeVA3UHJCINA2P146ZlWs4/btJefPb9Ld7a7oAl9bCoMxIfNCCVeAFCmuqtXqzDZxcSfSfojsjCO6KHMIOn87qmpLSRhqXyzHkY+5yYr1xNr+xk6NGAwI2IdulIajfFjIQ2ZcMfoR7OVh+YYz/n6IaI0RkDA6zBnkZM6X7FG/ojN6MZSSJLhPXmAx3Xy+Gaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MQMP2WI0Guh0M1rI9lvPdQwOP4WyEwv0cuTua9vghiU=;
 b=rAyUXZ1OvoFxR13AkWUbsDDp0lGDtvC1+6h8oeR5XVlV3pSZ4FLKiA9YWB/gWGzkf8wswgJ/7d3BqIaQHEUqQEsrCNEzWEnHkkaz1aEPGDpmOLwKNwAxWM9XZs/dOPNTOWdOTTl+35Fo/8MnfbcUvpd8Dft4hCjFK2ksfGYpfnd1GmqUImzr6NfaNQ7d+K28XPg3VF57e9eao5O+0q4WSS65ODrixl5AOLnEmxO4CGrytzeLfE2dvKXoAi+by5MfASr4U/obTpMWgVLCsemIx5PatpxYnv4OwqFR72NCl4tdagkuSE8PcidoKa6KU/C1SlyiIexpfc1Gf6Di48ZX3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MQMP2WI0Guh0M1rI9lvPdQwOP4WyEwv0cuTua9vghiU=;
 b=W7qiCoVXG57/V/oniAd/iswVeU0tEyK4cE/CBC+A+xO18lR7rs52btmBXtgY/UWJwX0ExNFJwHzX8IcNu7eikE6CQftJMx0SJ8mb+6w2kJQCqW9kLsYMBeud/Kt12imE01aSrlrffH8N7N3c94LRYjGR+Gj6oKajcIIT+PbgAE9Z28NtqTR4zoQ+5RE/p8JlqB2HGhhwHxUl5u8vzBJ6kazS0s8wks7MEFjL9qE91GNeTNWjL1SBWNwkT5dYfU5pScXvQdxPxhex6+GxruppYXHpl5GT5ShsKOsSojVdEOggGDkrovFnQMCEjqcROvNmCxwIoGi/tc6j/rAub8wVTg==
Received: from AM6PR10CA0047.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::25)
 by BESPR10MB992227.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:b10:146::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:05:28 +0000
Received: from AMS1EPF00000094.eurprd05.prod.outlook.com
 (2603:10a6:209:8c:cafe::17) by AM6PR10CA0047.outlook.office365.com
 (2603:10a6:209:8c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000094.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:27 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:03 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:27 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:21 +0100
Subject: [PATCH v9 06/14] usb: dwc2: drd: fix role and overrides restore on
 resume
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-6-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000094:EE_|BESPR10MB992227:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f1a615a-ee0f-4c58-00ca-08df5cf6d2f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|7416014|1800799024|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hEzFJIMcS12w+tweDH9+fO2wjneINTJfmOm+MQLvRm5ZWfaHjHrSsUsRTS/YcH3cd66zzCg0+SoHR+4sDF9QAHWa89nSTsRQYG4lExPo+29U02lAyhLDR7it/dcGKHO2hHuxfattjIMMjVxrhSKa+83aAdWdlItYNxX1McJdHuwctDC5W08vZ0lDgSB9KqppeSocGk4UHdP8bNkPFAMd5q2qMTLTPRbr9b7hKs2nzufSv9zRqaQTRFKrodPnSkby3ospuMn1gTmgJ68ryhyVQMs4psldn11RZaVuLcQ1xPBB1Pypzm8v0U3BcWEJa1PH1cUj8gFHzORzC+RD4PGj0DcbEbQP86OBfZPc7yWOHg57/MvU+kFpNDauPzsA36m42ALggueghLCCJ94oizu2gaXgJDRM6v4yZM0gEx32co6EznzMpRqORX9C7GZyXEJPwNasIEi+Ash1dSc8DKrpCkiuLMANTOlB4y5SgqkRfJXxbVNXTRlgKdjomFjp7amrXiv11oZAH/PUB/7xKo6rxCI8TRJK3XREbwCA/NNY843iNHg8ZlRLdA4xrGygfCXifLljyxrlhcdOZz6y6HWWeYt8USRzMhj06BbTCYNL38o1B3A5f+gMcp6YuutRbMri3C1SGope61eSWV+oiWwkuw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(7416014)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FaNX7kFe4iGKYQBXe6Q/VuMZKi/VWkECh7G1ttNqTwzVcObB5G1xuf6SJSUYxbMvv1l1ruguExNZZ//6r7AWcF0AOhEpJmL4uFaOrJfBI/dybi3GJt4G3Exux4+POgC5pQcZYh7JbeUSmq+7RDHA0ltGNb8TYApTH9pOa4XfZMQ+qTyLTsSZdJec896fa0Yqzx363brFwdUC9EaUp0xyCWTOcSBtKy9vvHUlAzz2pWEo1gAFU+dhis5Ufqco1tlx7FQVHtWFKEIEk1dSNsMxL8PwJM3HFciPIrSuBMB4gydqggdSJq+N1HJiWgZ2LXB1eZdDzF01h+aLAVGjq9kX/EHVO87HKjDy8nskqsDy7vqnexzAp1GJ1Df/UkgHhIXjbaFzUMeEeCPewdI5AlxQEHtqo6dHGZXfGOT17nV+Fy8M5mZzRexIHizoT1+D0BXK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:27.6912
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f1a615a-ee0f-4c58-00ca-08df5cf6d2f1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000094.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992227

dwc2_drd_resume() restores the role-switch session overrides after
register loss, but it has several issues:
- With USB_ROLE_NONE and no default mode, it does not restore the
  overrides, so the core reads the raw PHY session signals.
- It restores host and device roles through dwc2_ovr_avalid() and
  dwc2_ovr_bvalid(), which return early when the live session status
  already matches, even though the override bits have been lost.
- It reads the role with usb_role_switch_get_role(), which drops the
  role-switch lock before the GOTGCTL and GUSBCFG updates. A concurrent
  role switch can complete in between, and resume then restores stale
  overrides or forces a stale mode.

Pass the role to dwc2_ovr_init(), so it unconditionally programs the
overrides for that role, falling back to the default mode for
USB_ROLE_NONE, and forces the matching mode. Use it at probe and on
resume.

Cache the last role successfully applied by dwc2_drd_role_sw_set(), and
serialize role-switch updates and role restoration with a mutex held
across both the GOTGCTL and GUSBCFG updates. Keep hsotg->lock only
around the GOTGCTL read-modify-write, as dwc2_force_mode() may sleep.
The role-switch core lock is taken before the new mutex, and resume only
takes the new mutex, so lock ordering is preserved.

Also initialize the overrides before registering the role switch, so a
role set right after registration can't be overwritten by the default
role at probe.

Fixes: 3ad02e0e5241 ("usb: dwc2: drd: restore role and overrides upon resume")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-233807@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Squash "usb: dwc2: drd: restore overrides even if session is valid"
  and a new role serialization fix into this patch. Restore overrides
  unconditionally through dwc2_ovr_init(), shared with probe, instead of
  adding a force parameter to dwc2_ovr_avalid() and dwc2_ovr_bvalid().
- Serialize role restoration with role-switch updates using a mutex and
  a cached role, as reported by Sashiko.
  Link: https://lore.kernel.org/all/sashiko-outbox-253906@kernel.org/
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=2
- Initialize overrides before registering the role switch, so an early
  role set isn't overwritten at probe.

Changes in v8:
- Protect resume override restoration with spin_lock_irqsave(), releasing
  the lock before dwc2_force_mode(), as reported by Sashiko.

Changes in v7:
- new patch that fixes a pre-exiting issue raised by Sashiko
---
 drivers/usb/dwc2/core.h     |  5 +++++
 drivers/usb/dwc2/drd.c      | 49 ++++++++++++++++++++++++---------------------
 drivers/usb/dwc2/platform.c |  1 +
 3 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 4efe67148871..d34d4f4941e2 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -16,6 +16,7 @@
 #include <linux/usb/gadget.h>
 #include <linux/usb/otg.h>
 #include <linux/usb/phy.h>
+#include <linux/usb/role.h>
 #include "hw.h"
 
 /*
@@ -874,6 +875,8 @@ struct dwc2_hregs_backup {
  * @role_sw:		usb_role_switch handle
  * @role_sw_default_mode: default operation mode of controller while usb role
  *			is USB_ROLE_NONE
+ * @role_sw_lock:	Serializes role-switch updates and role restoration.
+ * @role_sw_role:	Last role successfully set through the role switch.
  * @hcd_enabled:	Host mode sub-driver initialization indicator.
  * @gadget_enabled:	Peripheral mode sub-driver initialization indicator.
  * @ll_hw_enabled:	Status of low-level hardware resources.
@@ -1076,6 +1079,8 @@ struct dwc2_hsotg {
 	enum usb_dr_mode dr_mode;
 	struct usb_role_switch *role_sw;
 	enum usb_dr_mode role_sw_default_mode;
+	struct mutex role_sw_lock;
+	enum usb_role role_sw_role;
 	unsigned int hcd_enabled:1;
 	unsigned int gadget_enabled:1;
 	unsigned int ll_hw_enabled:1;
diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
index 1ad8fa3f862a..549e5445ca85 100644
--- a/drivers/usb/dwc2/drd.c
+++ b/drivers/usb/dwc2/drd.c
@@ -17,26 +17,36 @@
 	((gotgctl) |= GOTGCTL_BVALOEN | GOTGCTL_AVALOEN | GOTGCTL_VBVALOEN | \
 	 GOTGCTL_DBNCE_FLTR_BYPASS)
 
-static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
+static enum usb_role dwc2_ovr_init(struct dwc2_hsotg *hsotg,
+				   enum usb_role role)
 {
 	unsigned long flags;
 	u32 gotgctl;
 
+	if (role == USB_ROLE_NONE) {
+		if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
+			role = USB_ROLE_HOST;
+		else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL)
+			role = USB_ROLE_DEVICE;
+	}
+
 	spin_lock_irqsave(&hsotg->lock, flags);
 
 	gotgctl = dwc2_readl(hsotg, GOTGCTL);
 	dwc2_ovr_gotgctl(gotgctl);
 	gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
-	if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
+	if (role == USB_ROLE_HOST)
 		gotgctl |= GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL;
-	else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL)
+	else if (role == USB_ROLE_DEVICE)
 		gotgctl |= GOTGCTL_BVALOVAL | GOTGCTL_VBVALOVAL;
 	dwc2_writel(hsotg, gotgctl, GOTGCTL);
 
 	spin_unlock_irqrestore(&hsotg->lock, flags);
 
 	dwc2_force_mode(hsotg, (hsotg->dr_mode == USB_DR_MODE_HOST) ||
-				(hsotg->role_sw_default_mode == USB_DR_MODE_HOST));
+				(role == USB_ROLE_HOST));
+
+	return role;
 }
 
 static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
@@ -86,6 +96,7 @@ static int dwc2_ovr_bvalid(struct dwc2_hsotg *hsotg, bool valid)
 static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
 {
 	struct dwc2_hsotg *hsotg = usb_role_switch_get_drvdata(sw);
+	enum usb_role requested_role = role;
 	unsigned long flags;
 	int already = 0;
 
@@ -103,6 +114,8 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
 	}
 #endif
 
+	guard(mutex)(&hsotg->role_sw_lock);
+
 	/*
 	 * In case of USB_DR_MODE_PERIPHERAL, clock is disabled at the end of
 	 * the probe and enabled on udc_start.
@@ -163,6 +176,8 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
 	if (!hsotg->ll_hw_enabled && hsotg->clk)
 		clk_disable_unprepare(hsotg->clk);
 
+	hsotg->role_sw_role = requested_role;
+
 	dev_dbg(hsotg->dev, "%s-session valid\n",
 		role == USB_ROLE_NONE ? "No" :
 		role == USB_ROLE_HOST ? "A" : "B");
@@ -180,11 +195,15 @@ int dwc2_drd_init(struct dwc2_hsotg *hsotg)
 		return 0;
 
 	hsotg->role_sw_default_mode = usb_get_role_switch_default_mode(hsotg->dev);
+	hsotg->role_sw_role = USB_ROLE_NONE;
 	role_sw_desc.driver_data = hsotg;
 	role_sw_desc.fwnode = dev_fwnode(hsotg->dev);
 	role_sw_desc.set = dwc2_drd_role_sw_set;
 	role_sw_desc.allow_userspace_control = true;
 
+	/* Enable override and initialize values */
+	dwc2_ovr_init(hsotg, USB_ROLE_NONE);
+
 	role_sw = usb_role_switch_register(hsotg->dev, &role_sw_desc);
 	if (IS_ERR(role_sw)) {
 		ret = PTR_ERR(role_sw);
@@ -195,9 +214,6 @@ int dwc2_drd_init(struct dwc2_hsotg *hsotg)
 
 	hsotg->role_sw = role_sw;
 
-	/* Enable override and initialize values */
-	dwc2_ovr_init(hsotg);
-
 	return 0;
 }
 
@@ -220,23 +236,10 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 	enum usb_role role;
 
 	if (hsotg->role_sw) {
-		/* get last known role (as the get ops isn't implemented by this driver) */
-		role = usb_role_switch_get_role(hsotg->role_sw);
-
-		if (role == USB_ROLE_NONE) {
-			if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
-				role = USB_ROLE_HOST;
-			else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL)
-				role = USB_ROLE_DEVICE;
-		}
+		/* Keep the role stable until both GOTGCTL and GUSBCFG are restored. */
+		guard(mutex)(&hsotg->role_sw_lock);
 
-		/* restore last role that may have been lost */
-		if (role == USB_ROLE_HOST)
-			dwc2_ovr_avalid(hsotg, true);
-		else if (role == USB_ROLE_DEVICE)
-			dwc2_ovr_bvalid(hsotg, true);
-
-		dwc2_force_mode(hsotg, role == USB_ROLE_HOST);
+		role = dwc2_ovr_init(hsotg, hsotg->role_sw_role);
 
 		dev_dbg(hsotg->dev, "resuming %s-session valid\n",
 			role == USB_ROLE_NONE ? "No" :
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 1476dcdf259d..c2c32815c24e 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -471,6 +471,7 @@ static int dwc2_driver_probe(struct platform_device *dev)
 		return retval;
 
 	spin_lock_init(&hsotg->lock);
+	mutex_init(&hsotg->role_sw_lock);
 	mutex_init(&hsotg->vbus_supply_lock);
 
 	hsotg->vbus_supply = devm_regulator_get_optional(hsotg->dev, "vbus");

-- 
2.43.0

