Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640641;
	b=XtCFGrp9B5BlnEZOgdz+a/F35+2fszwFPE8rq7xA9NlX0HT8xSUj/QBVmOeafhnlVe4S
	 hxcNB5kvnr1B/iVAayWgke3bqj+27FRac5PE2x48KemgiLZeBkXibc5PKsSM/AsIEvlRR
	 5yh1zygdgg8nd47b68QDen3piFIX1BJZo3J3Jm96Dcfhv5ixHsfpJVZI0gi6wbfjUmbE4
	 1rzQTH79zkbqwEd/DI2ETUZKeNhRIkCTO7Dq1yYQ7bVXkVwwI7TjPSAS0a9UR32ZCHU8x
	 idNsxQFgv7QIacxKG6yBrFmfrpUrXtGFDSun4F7nlZy355ocatsfhxfw63XlgAZOkMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640641;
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
	bh=9oeSuHGuLHeu43TAe1gannal12/Eqk1K1rUPxxLfXwM=;
	b=zlATNHsa6ZjiRhsLNqN3fXcV/ix/CRxXElQ5tZg0TlCiSX9jQzYN1rjvZClI0XzJpBjZ
	 FVeeEJU9BozKa0eKfyD7nK4k1mh2WDJhu+BvHzcyztzIPbk1e1+jss5S5Ldox2+mvhgpp
	 Eh2Q+/tKiG5+MtXtuvEtllPWbwbXjHQ7+eQ6L85Wgh/2opAgFI/8wBkqZ9qYDGV1uvLp/
	 /PPbluGp7w+cuwlcDdPOxFaRapvoMqvNu7m6owasXXxyH12X1YBl8FLNmoueO2WedrWwB
	 IB28Cg0i+9h3d7qNqUWdVTruNKxnjJ3P9Es9eaCltnJnrlANtrdyyJ4ypfmRrZehrOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NLp+SJpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012036.outbound.protection.outlook.com [52.101.66.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFF8606A33A;
	Mon,  7 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFF8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NLp+SJpT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f0ELbCnt9meiTS89oxzpVs/MAIoGKTcnQUZYNDcXvQ6qVJSWCzcC4GqbtLByjcop3GKGlnbMlKaTZCEEBKN+TE1pMFEcVAoYv7YDKtvPvMUqhoHTVYLRyxOHg/w/kcVMZbUAAKnt0IGd/9mbTusyB7nd2KbCk0NlMVxW/fuJdmppvvezaxoNUz9xlooSQzWRD1827avdtlj/dOTk1GZTUq5h5eCTVi2p6Nb5LZWQlB8PwvGWiEGD2zGOu6QZYoAzHZFnHsu6yv5VH7P7ydK/Zq3Vy4W6tgpJZeOeN7YgzxPNXo5EdJaJTlAl3q9NH214Iveo2JuKPcBpjXb/ps2ppw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9oeSuHGuLHeu43TAe1gannal12/Eqk1K1rUPxxLfXwM=;
 b=ZByhHIaAONxQTC5KdpSXlmX29LgtIUQN2lUFWMF0MooSUPPpityeWXz4MRZP86tX/y5MPeudJenXO/M32Gp4brZg2CUWcsK1VfxjTxqTdz3Um+j3VlVQpN7uB5w5cSiIHww1So709NfTpbAL7gnA5OaNegIfIm2pTKP2EVTvC28IB0/+eiYkGk1U4DtzDWGMGrXOofRlVSLSf/UafnqPLJacChGeukRmWSwdlNCZZEl9lgXX14JK5APQGiUhIh1yfw9RnsqvLk8vOt0CktHPlKfFt6jgfn38PYjZ/29Uz0h8bZZ6F8h5IKFYwY7/uutcLX8XWpllmGwdWiBdPxk60A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9oeSuHGuLHeu43TAe1gannal12/Eqk1K1rUPxxLfXwM=;
 b=NLp+SJpT+lJ9Etju1ja/iWlqoHnCKfpf1CNqb6B6g7sibVHH5sIaZ1lwQvYKupvd3jD/Dt77wTn8aUOCpsVv7p9XYUcF5bT41eNptY7qefFojuK9StTI/qqNsQi2NrkWQxhW/NTDEqythU6a+a4h3gjhKkHI2ZslbXSaf981e15bzHQMvYu4A9O82KAFzHaAuO+Rj6aOJ6GP7ZdrbMHOL5v6xHmSVafO9i2VsShCKuU1IhEEkw40+kLxm13TSAy6PNVu9vmImF9XEC287kFVSbaJElvc7C2mtBjL+hxWmHHvB3GSflp6mgDmVRETVQCzbzoVDZQu9UiwaaLm8S3C5w==
Received: from FR4P281CA0170.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::11)
 by VI1PR10MB3709.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:13b::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:35 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::94) by FR4P281CA0170.outlook.office365.com
 (2603:10a6:d10:b7::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:38 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:13 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:11 +0100
Subject: [PATCH v7 08/12] usb: dwc2: fix recovery after PM domain off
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-8-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|VI1PR10MB3709:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d8b292f-f31a-4a10-823b-08df544fec5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ocvZPdPW5cMk3TZVGLa8CW4j4jPd/tfJDO9cJzpx2r5UoN/AepoC9yrahLfK5nC0FlXLNYgtO3TkzMlyOW4VFgAno3SeVVyKuB3B2kqHNccVC1tdg39fw/Vt2A6tX+Ab7jmYckgav6SiKKHwGCAz3ObCPEaE4qEceLJW2aOVaY93oxW4l1TYI3vFMKj5rCM6aGVrscnPWrzB2RSdpVQFqSr35zYZvMuW1m8CA+V2nHh/J4tDEVK4FLRnIv/FtcF4gFScnKnc4TlnhqpNbk2a0z7tZsYPYUFxSdDEbsKsCUxgwVUvFaJ+lnzY3GBuAGVIx4r35wrBU7Jy8nLt2VOMpkEVbNl6nss5/A2mCAdSFNlP8N+ppi50+7ZsTuD/grasUk3F5p77hsaqp83N1qmPChgi81wwJG7cTvYeun6dXW46JtvSJy14p18EildYNofkpaSYhYi3LsMAYtW+gTkMNnlyxe/yrEOyuTTaI8/JIexFbk2dvkwwJvHIeRrarKJLGXLpUrO1ezV9QZsEHHlRcW1py+HNK3uR9c3ZQr+ng/qagKeEzHNcEchEIluFY36iSTwicKdVIaR6EBUelCtl9MJuToKjPTVwFa48Rg4rGEVkf1xMYrT3pczG7m7Unc2eo5Wv5R6+DNRWVdIWRqcFkA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fCIa8ZkEBOzpHBdmPzGURR4+SKNWbxO39+/Jhl0u3rt0L2rDHGg8DRPs7huY2dWngAIZCwXhrjBD/QG5JrW4pXmkJi3eqYwhHAOPkw8RSDv3bdTV397QU0dCGWiFs1yRslRcMhe5bJdKiBVac2UdX5HiNurIzI7nzfgNgNCibHnj4H2DiMvOQqymz2JdhSRqIFSUUocKYyVAJHrC8gAk3R5yqJb0dWRmpSGsy7wa2Kr13aYmKrxStGlVkjdcfY9vtK19AmywUFdV5CjVU13YKnexYk37sd8OBOwHuljqrHiL+XvgXmbtxu5yCnaKxOAcXHsa5ZdPHlZXjy5ZY0qgmr8KhBvd7+i2Sdx/z+rmgdW3eQfcy0SFwkejjydZmkLWajZ8G6b29T4ZYXKQjy8Faz9LV3u+gXjykel2lG2yzBXBPlky+DK+c1vmYMbtYBjN
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:35.4028
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d8b292f-f31a-4a10-823b-08df544fec5a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3709

When the power domain containing the DWC2 controller is disabled during
suspend, its registers are lost. Reading registers to back them up from
dwc2_suspend() after clock gating can hang STM32MP1 in both host and
device mode. Host suspend enters clock gating directly; in device mode,
this can happen if the host suspended the USB bus before system suspend.

Drop the platform suspend backup and resume register restore. Restore
the controller mode before checking GUSBCFG.TOUTCAL for register loss,
then reinitialize the core and, in host mode, the HCD. Enable global
interrupts after host recovery, and leave the HCD inaccessible if host
initialization fails. Gadget core initialization enables global interrupts
itself; the final enable also covers device mode without a bound gadget
driver.

Reinitialization avoids restoring stale endpoint or host-channel DMA
state after the controller has lost power.

Reset stale low-power and backup-valid state after register loss. Pass
the register-loss indication to gadget resume so it disconnects the
gadget, disables non-EP0 endpoints and sets the speed to unknown before
reinitializing and reconnecting, even if lx_state was DWC2_L2.

In dwc2_hcd_restore(), resume the PHY and disconnect pending transfers
before recycling host channels. Clear stale state and flag connect and
suspend status changes so the hub re-evaluates the port.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-202003@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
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
 drivers/usb/dwc2/core.c     | 17 +++++++++++++
 drivers/usb/dwc2/core.h     |  9 +++++--
 drivers/usb/dwc2/gadget.c   | 24 ++++++++++++++----
 drivers/usb/dwc2/hcd.c      | 40 ++++++++++++++++++++++++++++-
 drivers/usb/dwc2/platform.c | 61 ++++++++++++++++-----------------------------
 5 files changed, 104 insertions(+), 47 deletions(-)

diff --git a/drivers/usb/dwc2/core.c b/drivers/usb/dwc2/core.c
index 6a0135e06b00..5da76f0fbcf6 100644
--- a/drivers/usb/dwc2/core.c
+++ b/drivers/usb/dwc2/core.c
@@ -600,6 +600,23 @@ void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg)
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
+	hsotg->lx_state = DWC2_L0;
+}
+
 /*
  * dwc2_enable_acg - enable active clock gating feature
  */
diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index fd0d3c865619..2793ffaf7e60 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -1417,12 +1417,14 @@ void dwc2_dump_dev_registers(struct dwc2_hsotg *hsotg);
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
@@ -1458,7 +1460,7 @@ static inline int dwc2_hsotg_remove(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
-static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2)
+static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
@@ -1509,6 +1511,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 #if IS_ENABLED(CONFIG_USB_DWC2_HOST) || IS_ENABLED(CONFIG_USB_DWC2_DUAL_ROLE)
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
+int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1536,6 +1539,8 @@ static inline int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg)
 static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 						   int us)
 { return 0; }
+static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
+{ return 0; }
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 522ed181d0f7..1938abb4164e 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -5214,26 +5214,40 @@ int dwc2_hsotg_suspend(struct dwc2_hsotg *hsotg)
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
+		dwc2_hsotg_disconnect(hsotg);
+		for (ep = 1; ep < hsotg->num_of_eps; ep++) {
+			if (hsotg->eps_in[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_in[ep]->ep);
+			if (hsotg->eps_out[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_out[ep]->ep);
+		}
+		hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+		dwc2_clear_lost_state(hsotg);
+	}
+	if (hsotg->driver) {
 		dwc2_hsotg_core_init_disconnected(hsotg, false);
 		if (hsotg->enabled) {
 			/* Enable ACG feature in device mode,if supported */
 			dwc2_enable_acg(hsotg);
 			dwc2_hsotg_core_connect(hsotg);
 		}
-		spin_unlock_irqrestore(&hsotg->lock, flags);
 	}
+	spin_unlock_irqrestore(&hsotg->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index fdd2221df19c..bb061aa52bb9 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2338,6 +2338,45 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hsotg)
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
+		return ret;
+
+	ret = dwc2_core_init(hsotg, true);
+	if (ret) {
+		dwc2_vbus_supply_exit(hsotg);
+		return ret;
+	}
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_hcd_disconnect(hsotg, true);
+	dwc2_hcd_reinit(hsotg);
+	dwc2_clear_lost_state(hsotg);
+	hsotg->flags.b.port_connect_status_change = 1;
+	hsotg->flags.b.port_suspend_change = 1;
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	return 0;
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
@@ -5941,7 +5980,6 @@ void dwc2_host_enter_clock_gating(struct dwc2_hsotg *hsotg)
 	u32 pcgctl;
 
 	dev_dbg(hsotg->dev, "Entering host clock gating.\n");
-
 	/* Put this port in suspend mode. */
 	hprt0 = dwc2_read_hprt0(hsotg);
 	hprt0 |= HPRT0_SUSP;
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 1476dcdf259d..96c4dbc0f491 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -693,14 +693,6 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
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
@@ -710,27 +702,10 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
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
@@ -743,18 +718,6 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	}
 	dwc2->phy_off_for_suspend = false;
 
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
@@ -787,8 +750,28 @@ static int __maybe_unused dwc2_resume(struct device *dev)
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
+		if (dwc2_is_host_mode(dwc2))
+			ret = dwc2_hcd_restore(dwc2);
+		else if (dwc2->dr_mode != USB_DR_MODE_PERIPHERAL)
+			ret = dwc2_core_init(dwc2, true);
+		if (ret)
+			return ret;
+	}
+
 	if (dwc2_is_device_mode(dwc2))
-		ret = dwc2_hsotg_resume(dwc2);
+		ret = dwc2_hsotg_resume(dwc2, lost);
+
+	/* Enable interrupts only after recovery has cleared stale state. */
+	if (lost)
+		dwc2_enable_global_interrupts(dwc2);
 
 	return ret;
 }

-- 
2.43.0

