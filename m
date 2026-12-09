Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830169;
	b=X6bXWdspxOunzMJvuOlDqcu9TwwGbhB4thu5l8knxOef4vIWuFG35iQQVKQnIt8bXQVd
	 Ww5rKMd99yvrRmTqYTVbPNFl8zftDHzei03rntVACueFKaHLxPEItYbS2IBbvYChMWwfz
	 m7OtZs6UtR9EMKdz6/ubKaPcCUCV2O+jLdZf0Dg0Nb8RiMWji/h92YnwSpoMNxwCqx+jp
	 //OPLLxrAo0G9PV35FImDP48ZR5V2ncU/VKGMMoaQFkpzzUkisVNPWqiEWK7UQEfiQifj
	 tSGF7NkcYJ/EFx0QTBFMNeWq7Q+hp4V9zf7EV7bNUs3tGa4S6lL3IERpH1mJtagIUjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830169;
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
	bh=Avp3k9wntExkjb2VL3Wecmj4hN1Ha3BN8wX9ZBYps8g=;
	b=rK1HR0Try+/2wLkAEWgMKNxUnGw8Xv1qisRE7gXVnb18q6DlLhtoij2LY3eiKkH59Z1x
	 y8g86TRCPhywZH/0wo7jlHwN0RLaCD0050306a0Mkg1b2GHu+sNggXCGNPSNfAYX8pppJ
	 /VM1R9FvoJP8Tz3euFu+3iokvBGvpGdwEwYmwMXgPh1LR+EEHEGu5LAqwniujPuQqqI5e
	 O5LaKa8LsGu4pQM8ncT7UGGIlDawxktO0quLFx3yHaooXwg4sJ7/2KE7hK9NPCeTOSWW7
	 GALpogfyQfjsAfc/BIsBzTkoxJWcGoaNbtRb4YtzyjDg4HWCVPsFoPEmH4jLbE1MTBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Xf+lms6S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.62
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011062.outbound.protection.outlook.com [52.101.70.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6518F606A31D;
	Wed,  9 Dec 2026 15:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6518F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Xf+lms6S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sq/ZHFAry+4jMi3gOuLOsVAxa39R+unYaExI33RUKVOaiXwBxj5tfq8bhcLexCOgI7VsHt7dEVwmL4r8P1BPkayTLHf5NQ33CIajKybbkdG5MPGvRMZo8RsxRdQzCIQugTzh0xRyWpD3AlENEIWZ4lECvO+aYgV+dY0zaYLf1tw/Cwx5AED8u6jHyUDVAafujRhfqqALMvvtNgi8tksI+3KztycaeTK3NGdHSaqmDxL9lxA7ChoS1kR5RN8rQWxxleKRd5QyovRKeTetaPUbcVUjqm1q7pzMyUVYcb3E2lXlK5eVSBmWRe2Lq9SPwMz35PITqFv3uoPPSq3XuuSbow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Avp3k9wntExkjb2VL3Wecmj4hN1Ha3BN8wX9ZBYps8g=;
 b=kJJ0rBeqT9jSuKxdL1JkqmdWcfa5/FRLUm2BmFZNUd8gE8NYzLop9FuG2NGp5vPsKLgbpdAVMoRu4x+2eDGVaK1hTrj3H0OgYZlfAfARELBySK4MbGjRokOTqvaPa8swHTEQm29PdpR1b1VQHLs+W8PKnAlP7wtg1kVt+2zDsNPQYbwOYud/46GxHjoUl/I9lhpN9DCN9UekIIqd7drLdBP0izw/Mt/r2R5b/S3bOAnsrSOThCZDOieV6rZqqdlrjeduV5FM4RmzmTYGMzDsGx+GjiR27KbMG0/I3Hf9oJCJIBOVxYIqtaCImAK7merHgxUvKIMd4XLoMwTfaPwk9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Avp3k9wntExkjb2VL3Wecmj4hN1Ha3BN8wX9ZBYps8g=;
 b=Xf+lms6St3ss9YsiZc+Q4ABgqTOsj2hS0Rk265/Yp9FcHb9LT6KQAhPD+lD5sG45G/hPHEdLaUppLa3s6qYTxDK6q9WK7rgzTPFElTP9GkmwD+UYI9psj+NJaNXNe3uF7JQhOIRub9eYq4VBRyNMc87I6t66nPdZOGwcOInnjuHhtKejHwfGtkVOhTlc99/YaBIGrwTgZm84kV47re6eP7ThEM0UAAgImg7QZ8rTEJpV3NTYx2IdH+fVFvrYZbSnebDKZIqGNUrIbuSXKlmDcZVAvzsCrYpqDTXK7WAuXD5PduPE63FZustUBIMNfO4cLblPOhxJfCwpXVBxZCmAUg==
Received: from AS9PR06CA0756.eurprd06.prod.outlook.com (2603:10a6:20b:484::12)
 by PAWPR10MB8185.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:37f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:29:19 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::9) by AS9PR06CA0756.outlook.office365.com
 (2603:10a6:20b:484::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:19 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:28 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:17 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:04 +0100
Subject: [PATCH v8 09/14] usb: dwc2: fix recovery after PM domain off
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-9-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|PAWPR10MB8185:EE_
X-MS-Office365-Filtering-Correlation-Id: c7567a07-84ec-43d8-9a2f-08df560931a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|7416014|11063799006|6133799003|18002099003|22082099003|13003099007|10067099003|261028144727099003|261022105027099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	nAC5q+oMmiiQJ8o3/49JuP6VytD2hwvjCITY8hORWX36J7GgmdUW0KXlWGyIEOy1vzZ5+WmTlosYjpPyvr4z3gygTtyUyUwsdFyQpup6bXDAt4QGWfPiA2ARrQYoP4gH3sBiqVKFCcUZ5Du697XHI5WuLj5p0rpDE1lxKrTUstZ+ZE/mGh06e4NKBj0ekJN7Y+ca9e6Y730L9Rx6XRvjqoXS2aj2aEXBDr7srjZ5/WQSg/Hjh0pQcpaS6UtaHYp9Uf68Fo+k9BBofTtiWTwkaNGUetc7PilkUFsQxaQhXZld8PHOQo9/isI4qsUfoMg1/fUaeaySS2K8dAbMqyjaDXkszHZZo+GB6bIpt6AZVZ5hEZwDMtCPLgZDAUe8HXOaOyVJSvlh8Z3mi+X18UGd0P9JKaYQSgEJV0DWQ4qcpa8uB0neJvEhBUThDbkqg7CHCaTe4yaESLzrMEDJpxe2Q3l/O05ZNhHMVgyzZbIx0CA0Jmq8ErPa7FWKGUcSJwGMMqg/rjUovTLLATX57ACL+X01kUxFB8kfgppkMl8TarK0oUo4qoevYkazEH9z7miOCnNPJaAfXQ2gFUH43f931yhc8mTrsgO5B8Wo0PVoLt4hSh5PI+vAtgfnfi+GtQFbwfgiXqsEyHjJ0I0F/gINVA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(7416014)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/Nz1rT9bJBwBfRPvVLLf6ZZlRBXCu1OUQkI4TCLvYohsIJCX10rrhFvqtat404CakTfUsOt4sCENmnJP/y/OafalrsQ7ZOsQumNEiEcfRSVzTEaBPpvI1+Jcp7DpJMFU9IFelW2c8EgjgwtWEEDNSpi5LTY3Na9UPizDUhYYmzrsdK/dsHLnt3R06fNqBBg58g+8pG2KYwGOrkL8CLNA4y5MSPkxGbD8ifpAjVf9Kos3vnSCQ8dMyKEmme+SKsrgpld9yDaZzcYTQbXEgGyhQQ5Tp8/9wqLD4LmNyy3JdHYKk7RReSrlkxXMuCpQ8Rj4deImowYIMMmIw3F32XRjrnWzbwLMngTKHxR+wTwMfo1arNwxWdv84dRRt2d1iYiIX1bUJ+DNsOvOBCb+7ehHwZeb7/7RESZynFm7duQUNcYjgA6XRD7QmEVpfwdT7lvx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:19.6607
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7567a07-84ec-43d8-9a2f-08df560931a5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB8185

When the DWC2 power domain is disabled during suspend, its registers
are lost. Backing them up from dwc2_suspend() after clock gating can
hang STM32MP1. Host suspend enters clock gating directly; in device
mode, the host may already have suspended the USB bus.

Keep the GUSBCFG.TOUTCAL check to detect register loss, but move it after
restoring the host/device mode. Reinitialize the core and role-specific
state instead of restoring stale registers. Drop the unused platform
suspend backups and resume restore.

For host recovery, disconnect pending transfers and reinitialize the
HCD. Mark it dead if recovery fails.

For gadget recovery, disconnect, disable endpoints and clear stale
low-power state before reinitializing.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Review note: With no gadget driver bound before suspend, the gadget is
already disconnected and DCTL.SFTDISCON is set. Register loss resets it to
that same disconnected state, so recovery does not need to restore or clear
the bit.

Changes in v8:
- Move the global interrupt enable into the locked host and unbound
  gadget recovery paths, addressing Sashiko's unlocked GAHBCFG finding.
- Avoid host recovery when no HCD was created.
- Remove the unused GINTSTS backup and read.
- Clear stale gadget low-power state before disconnect callbacks.
- Clear stale state and mark the HCD dead on host recovery failure,
  addressing Sashiko's stale-register restore finding.
- Initialize the peripheral PHY before taking the gadget spinlock,
  addressing Sashiko's sleep-in-atomic finding.

Changes in v7:
- Return to v5-style core/HCD reinitialization after register loss.
- Drop platform PM backups and the backups added to clock-gating entry.
- Do not restore stale DMA state or DCTL before gadget recovery.
- Enable global interrupts after host recovery.
- Squash stale-state cleanup back into this patch.
- Resume the host PHY and disconnect pending URBs before recycling
  channels; clear stale state in dwc2_hcd_restore().
- Drop redundant global interrupt disables after register loss.

Changes in v6:
- Basically keep original approach instead of reworking it as discussed
  with Stefan.
- Re-visit the way to restore registers: add registers backup in clock
  gating entry routines. When controller is suspended (bus suspend) and
  platform PM suspend is requested, the registers have already been
  back'ed up so the problematic backup phase becomes redundant and can
  be skipped.
- Address sashiko remarks on stale variables in subsequent separate
  patches to ease review.

Changes in v5:
- Sashiko comments: stale variables in device mode, possible race caused
  by early call to dwc2_enable_global_interrupts during dwc2_resume(),
  drop outdated note from the commit message.

Changes in v4:
- Disconnect the gadget and clear stale endpoint and low-power state.
  Sashiko comment "usb: dwc2: incomplete gadget state cleanup in
  dwc2_hsotg_resume()"
- Reinitialize host state and clear stale backups after register loss.
  Sashiko comment "usb: dwc2: incomplete host mode recovery in
  dwc2_resume() after PM domain off"
- Revisit commit message
  Link: https://lore.kernel.org/all/sashiko-outbox-202003@kernel.org/

Changes in v3:
- Add a note in the commit message since Sashiko comment on
  _dwc2_hcd_resume() check on HPRT0_CONNSTS bit.
- Add need_restore flag and pass it to dwc2_hsotg_resume() to avoid
  possible interrupt race with lx_state update as raised by Sashiko,
  instead of updating lx_state to DWC2_L0.

Changes in v2:
- In case registers have been lost, ensure the device mode resume takes
  place by updating the lx_state to DWC2_L0, as reported by Sashiko. Note
  in case of error in dwc2_core_init() choice is made to leave the low
  level HW init, as it is the expected state out of the resume routine.
---
 drivers/usb/dwc2/core.c     | 17 ++++++++++++-
 drivers/usb/dwc2/core.h     | 11 ++++++---
 drivers/usb/dwc2/gadget.c   | 31 ++++++++++++++++++++----
 drivers/usb/dwc2/hcd.c      | 52 +++++++++++++++++++++++++++++++++++++++
 drivers/usb/dwc2/platform.c | 59 +++++++++++++++------------------------------
 5 files changed, 121 insertions(+), 49 deletions(-)

diff --git a/drivers/usb/dwc2/core.c b/drivers/usb/dwc2/core.c
index 6a0135e06b00..d05a0f9ae5fc 100644
--- a/drivers/usb/dwc2/core.c
+++ b/drivers/usb/dwc2/core.c
@@ -43,7 +43,6 @@ int dwc2_backup_global_registers(struct dwc2_hsotg *hsotg)
 	/* Backup global regs */
 	gr = &hsotg->gr_backup;
 
-	gr->gintsts = dwc2_readl(hsotg, GINTSTS);
 	gr->gotgctl = dwc2_readl(hsotg, GOTGCTL);
 	gr->gintmsk = dwc2_readl(hsotg, GINTMSK);
 	gr->gahbcfg = dwc2_readl(hsotg, GAHBCFG);
@@ -600,6 +599,22 @@ void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg)
 	}
 }
 
+/**
+ * dwc2_clear_lost_state() - Clear software state made stale by register loss
+ * @hsotg: Programming view of DWC_otg controller
+ *
+ * Must be called with the spinlock held.
+ */
+void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg)
+{
+	hsotg->hibernated = 0;
+	hsotg->in_ppd = 0;
+	hsotg->bus_suspended = false;
+	hsotg->gr_backup.valid = false;
+	hsotg->dr_backup.valid = false;
+	hsotg->hr_backup.valid = false;
+}
+
 /*
  * dwc2_enable_acg - enable active clock gating feature
  */
diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index fd0d3c865619..528df95e8558 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -669,7 +669,6 @@ struct dwc2_hw_params {
 /**
  * struct dwc2_gregs_backup - Holds global registers state before
  * entering partial power down
- * @gintsts:		Backup of GINTSTS register
  * @gotgctl:		Backup of GOTGCTL register
  * @gintmsk:		Backup of GINTMSK register
  * @gahbcfg:		Backup of GAHBCFG register
@@ -686,7 +685,6 @@ struct dwc2_hw_params {
  * @valid:		True if registers values backuped.
  */
 struct dwc2_gregs_backup {
-	u32 gintsts;
 	u32 gotgctl;
 	u32 gintmsk;
 	u32 gahbcfg;
@@ -1417,12 +1415,14 @@ void dwc2_dump_dev_registers(struct dwc2_hsotg *hsotg);
 void dwc2_dump_host_registers(struct dwc2_hsotg *hsotg);
 void dwc2_dump_global_registers(struct dwc2_hsotg *hsotg);
 
+void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg);
+
 /* Gadget defines */
 #if IS_ENABLED(CONFIG_USB_DWC2_PERIPHERAL) || \
 	IS_ENABLED(CONFIG_USB_DWC2_DUAL_ROLE)
 int dwc2_hsotg_remove(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2);
-int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2);
+int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost);
 int dwc2_gadget_init(struct dwc2_hsotg *hsotg);
 void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
 				       bool reset);
@@ -1458,7 +1458,7 @@ static inline int dwc2_hsotg_remove(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
-static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2)
+static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
@@ -1509,6 +1509,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 #if IS_ENABLED(CONFIG_USB_DWC2_HOST) || IS_ENABLED(CONFIG_USB_DWC2_DUAL_ROLE)
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
+int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1536,6 +1537,8 @@ static inline int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg)
 static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 						   int us)
 { return 0; }
+static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
+{ return 0; }
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 522ed181d0f7..ef24ecaecd82 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -5214,26 +5214,47 @@ int dwc2_hsotg_suspend(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
-int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg)
+int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bool lost)
 {
 	unsigned long flags;
+	int ep;
 
-	if (hsotg->lx_state == DWC2_L2)
+	if (!lost && hsotg->lx_state == DWC2_L2)
 		return 0;
 
-	if (hsotg->driver) {
+	if (hsotg->driver)
 		dev_info(hsotg->dev, "resuming usb gadget %s\n",
 			 hsotg->driver->driver.name);
 
-		spin_lock_irqsave(&hsotg->lock, flags);
+	spin_lock_irqsave(&hsotg->lock, flags);
+	if (lost) {
+		/* Host likely saw a disconnect: drop stale gadget state */
+		dwc2_clear_lost_state(hsotg);
+		dwc2_hsotg_disconnect(hsotg);
+		for (ep = 1; ep < hsotg->num_of_eps; ep++) {
+			if (hsotg->eps_in[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_in[ep]->ep);
+			if (hsotg->eps_out[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_out[ep]->ep);
+		}
+		hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+		hsotg->lx_state = DWC2_L0;
+	}
+	if (hsotg->driver) {
 		dwc2_hsotg_core_init_disconnected(hsotg, false);
 		if (hsotg->enabled) {
 			/* Enable ACG feature in device mode,if supported */
 			dwc2_enable_acg(hsotg);
 			dwc2_hsotg_core_connect(hsotg);
 		}
-		spin_unlock_irqrestore(&hsotg->lock, flags);
+	} else if (lost && hsotg->dr_mode != USB_DR_MODE_PERIPHERAL) {
+		/*
+		 * The gadget core init enables global interrupts when a
+		 * driver is bound. Keep them enabled for driverless dual-role.
+		 */
+		dwc2_enable_global_interrupts(hsotg);
 	}
+	spin_unlock_irqrestore(&hsotg->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 27de0886d928..e59edf55d5cd 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2338,6 +2338,58 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hsotg)
 	dwc2_core_host_init(hsotg);
 }
 
+/**
+ * dwc2_hcd_restore - reinitialize host state after register loss
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
+{
+	struct usb_hcd *hcd = dwc2_hsotg_to_hcd(hsotg);
+	unsigned long flags;
+	int ret;
+
+	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+
+	if (!IS_ERR_OR_NULL(hsotg->uphy))
+		usb_phy_set_suspend(hsotg->uphy, false);
+
+	ret = dwc2_vbus_supply_init(hsotg);
+	if (ret)
+		goto err;
+
+	ret = dwc2_core_init(hsotg, true);
+	if (ret) {
+		dwc2_vbus_supply_exit(hsotg);
+		goto err;
+	}
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_hcd_disconnect(hsotg, true);
+	dwc2_hcd_reinit(hsotg);
+	dwc2_clear_lost_state(hsotg);
+	hsotg->lx_state = DWC2_L0;
+	hsotg->flags.b.port_connect_status_change = 1;
+	hsotg->flags.b.port_suspend_change = 1;
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	dwc2_enable_global_interrupts(hsotg);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	return 0;
+
+err:
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_clear_lost_state(hsotg);
+	hsotg->lx_state = DWC2_L3;
+	hsotg->flags.b.port_connect_status = 0;
+	usb_hc_died(hcd);
+	dwc2_kill_all_urbs(hsotg);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	return ret;
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 832fea9eb6e5..c85069942a88 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -705,14 +705,6 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		regulator_disable(dwc2->usb33d);
 	}
 
-	if (is_device_mode)
-		ret = dwc2_gadget_backup_critical_registers(dwc2);
-	else
-		ret = dwc2_host_backup_critical_registers(dwc2);
-
-	if (ret)
-		return ret;
-
 	if (dwc2->ll_hw_enabled &&
 	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
@@ -722,27 +714,10 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 	return ret;
 }
 
-static int dwc2_restore_critical_registers(struct dwc2_hsotg *hsotg)
-{
-	struct dwc2_gregs_backup *gr;
-
-	gr = &hsotg->gr_backup;
-
-	if (!gr->valid) {
-		dev_err(hsotg->dev, "No valid register backup, failed to restore\n");
-		return -EINVAL;
-	}
-
-	if (gr->gintsts & GINTSTS_CURMODE_HOST)
-		return dwc2_host_restore_critical_registers(hsotg);
-
-	return dwc2_gadget_restore_critical_registers(hsotg, DWC2_RESTORE_DCTL |
-						      DWC2_RESTORE_DCFG);
-}
-
 static int __maybe_unused dwc2_resume(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
+	bool lost;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
@@ -759,18 +734,6 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	if (dwc2_in_power_down(dwc2))
 		return 0;
 
-	/*
-	 * During suspend it's possible that the power domain for the
-	 * DWC2 controller is disabled and all register values get lost.
-	 * In case the GUSBCFG register is not initialized, it's clear the
-	 * registers must be restored.
-	 */
-	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK)) {
-		ret = dwc2_restore_critical_registers(dwc2);
-		if (ret)
-			return ret;
-	}
-
 	if (dwc2->params.activate_stm_id_vb_detection) {
 		unsigned long flags;
 		u32 ggpio, gotgctl;
@@ -803,8 +766,26 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		dwc2_drd_resume(dwc2);
 	}
 
+	/*
+	 * During suspend it's possible that the power domain for the
+	 * DWC2 controller is disabled and all register values get lost.
+	 * In case the GUSBCFG register is not initialized, it's clear the
+	 * controller must be reinitialized.
+	 */
+	lost = !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
+	if (lost) {
+		if (dwc2->dr_mode == USB_DR_MODE_PERIPHERAL)
+			ret = dwc2_phy_init(dwc2, true);
+		else if (dwc2_is_host_mode(dwc2))
+			ret = dwc2_hcd_restore(dwc2);
+		else
+			ret = dwc2_core_init(dwc2, true);
+		if (ret)
+			return ret;
+	}
+
 	if (dwc2_is_device_mode(dwc2))
-		ret = dwc2_hsotg_resume(dwc2);
+		ret = dwc2_hsotg_resume(dwc2, lost);
 
 	return ret;
 }

-- 
2.43.0

