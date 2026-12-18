Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591941;
	b=SZGYPifhHewOWMbX1Ce+GPUEj3uZP8cWPCfftUPsvB9juA2XfZkl6dTel1URfgFyq2Bq
	 QpmiozXcghNJCJVvexvBKdeL71u1ot3bh+SlzUUApienn6NvYSoUCZzso7smezDAU7YyB
	 hNtPFvKl/37sOgKkUMNeOMWu/dB1v0Xj82OYoos8hrMnfmD5lUYBt0KGTrQ82Ry0ZkiTj
	 ouH1ie+Un6QPZOTCDs1o53YbLNqakjwrTPWgvnqGZgIfugtNb2i48FH6dH1dL5uRtTq2j
	 dXzj7XUGrtYLA/gLZxXI32e6n4NAKyHAuvJxWxmy9FYF6GJd/sqVcjpPI68QkG/ZFSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591941;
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
	bh=Av2PbnmPCcE0G/QoxFJiKfE9DP3bITHv7Cjcq5RUy5k=;
	b=RRaGjih3wIuVXdQ3+BukTcY106rS+lxKlpwshzRWERD5K1+1BEtESA293dcCDIeqNRFz
	 MIym5cBU7Fe+M4CcXyHfzCAA1XLvUL1/Myh/BI+WdoPJOBxE+PhRY2M61+gW48AaL04Zi
	 JBIQYLNBlEadrnCn/yW6Pr0AdBnjhGB5TbVWl2osSzI+DQLPvYuWgVHT9I6oCgJ4GDAc5
	 d4EH2ZUu+APUngDSW3WEUqYc7ASr3nhFBf4ztHyvq4MNDFip43xwzYykJvkh+bwDc/+yQ
	 Zv7ds97Z4ASbErMFKx2BHTDYt0RVHJqeoN7Oo5ajWtT12fTygreRAgDtR32e//hzF0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=nuuNTaGp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.56
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013056.outbound.protection.outlook.com [52.101.83.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D3460A262F;
	Fri, 18 Dec 2026 11:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D3460A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=nuuNTaGp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iGVnzjeRAc9Klks02mFzmNe3KJTOYDRWFL3e4Ta1sw8H7Lf9APPzrBaaq8I+AVxMLbwU6fV6/CmtyzYUHFTDEo/wjDOReqv3Rs7vrgPkZxfBSqFa12IbUWO/eOu5WKZNlWP+0TQquDiGD8xGu6JES4v9V9Iod7ac9cqDZGaLMfiJ4ZRXTM6a9LAKmJMt05bABEtvnZjk/AL9Bpzbbk1l/rdAuG8Lo3ldmD9DVwte3YBX63LeEPzGsdILYqsIo+od1Tru+NjG6sP+vcUh0zOT4DHJpczPbRbuj2AjEkAgf9/5p4apYpFTdMHwegJ17nDJiD3/xZEH+f5SgyhXjBBX4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Av2PbnmPCcE0G/QoxFJiKfE9DP3bITHv7Cjcq5RUy5k=;
 b=mTzXdWIW557003xn5OkZU/re0Zl7dJSP0uGS3QGPNNzWo1pfyP/IZ3Xib6+wcrPIkLDvIkJaPt7Fge7sgY3DTGaSZh6UpvMxCV3SZ1628bGZGJxELt6kkxhnxSQ+GrfW8IRjZoDkvUqb2Lqa03RHcQuXE85rSoSicw8r8iV5hwHpCrVtvlosxomkCZevzst1Hiwimgcxq+71abcTe+CczvagB+gc15vX/MMd1LdRlbIKwo+KPxUfKN0q3cn6sHyEQSqmVIf7gTwRfQRE4mm8jgXZbAgHNxxAPmEeK+tLcmC5fYv+5MzWb6Bbh4LP+Z91JzVCtYAwiXyqVWhuKdREjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Av2PbnmPCcE0G/QoxFJiKfE9DP3bITHv7Cjcq5RUy5k=;
 b=nuuNTaGpMpZIa2Rxmf0XFDUIFwirSOidiKOsiKjs+9jUaTUrCtpfl78y86pXQMoKdfTq1ry0BZK0EXgBLBzA9xXh95EYE3TYL0EYUGLwYa9d25LlkJLA58PnOBu7m/X9E5vxqJKpAyfPvxntgN3Pdas8ncYoDZyKlWIYU621kBWW/KqHhd+QZu4y63A1BRdUt9gDs31uqxqVQezH5agleCbpdDA2y7CEivGp3TSU7YM8MASvOmrDUdiKyAZ2P8ACE6Zz4MtEC15Omu6GEcp7xMPUFV44jbASNY7iZFtvqLnwn1yzcjIfplldApKklSajk0lMqTG+Jhvj+LuqI6dA0Q==
Received: from AS4P189CA0016.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::8)
 by AS8PR10MB7473.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5ac::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Fri, 18 Dec
 2026 11:05:33 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5db:cafe::68) by AS4P189CA0016.outlook.office365.com
 (2603:10a6:20b:5db::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F7.mail.protection.outlook.com (10.167.242.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:55 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:30 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:26 +0100
Subject: [PATCH v9 11/14] usb: dwc2: clean up old role on mode change
 during suspend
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-11-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F7:EE_|AS8PR10MB7473:EE_
X-MS-Office365-Filtering-Correlation-Id: bc2f0264-4bf8-40ca-2ee5-08df5cf6d661
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|11063799006|6133799003|261009223027099003|13003099007|18002099003|22082099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yDFeKz6HXrUBf4jTmWFsEMxv9r/UAne7vt73b4s4PxR1TAuzela8CS2eVUOYsJwadzYQaTV4vx8GT9NHbFTGdsgfhOcGiMZajQnNJST9iQ1KkpL+9RzrXf5YWbbEGxKBM8owd642FqIz3h58QPcEK5RBrT/lH7yCvl/8cCiNtUT5K8ifPU24xvdqUrclZ/tsXOn+k3WTv5skNUvLaysih8kuS9I2ADZLIy2Z2gZKKolsDvM7NnHDxjXUJuTndLjDPTw71ipsvYgPmfc8Rm2b21tBIoLEgwOs26wuP5Vmz5Hl70cLCU4LdIQxtBoIaPkh5pw97SENgTdttWvLt8LKbb+EfRxEEJJVf/taFiRptrohL0shvp+81nj6IE06iMKynSdE5ViLhoj2CdmNpgedqmQpVWAQ2HFs5Xbda04JTzkGRhjYLVNLuzoJWHfN0PpbgcyaW8tRCM/lnLja9mzGIsBGgbUWj+8tD1qQuRNVlQ1u/FySvXdIHEHVR8j+/bwW46S4tLTCUeopdQiBvxeRF2e4gvQvrQ0lD9Q4sP1zqAPUOHyl3eBi6mdEa2c0LE3PMdAbYYPuiru8YsB4YgmdMp6Qy2TED/rN8SN8eTVYiDGJL9cf0t5dKyIYmpQLADm4dDMQQcVrglsG0zesYWHg+g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PZ9/cjPmMxl7Hq/FRa2Oss4qlEQNPCNKW55o9pQqeNLbfJvzRnDSvrneOACT9uENxwEjwenhWOjqzSdxmVznlSnYrfEU0X6v5Hxk0Kk44xHQ17HL1efUiesduXmsLP31sgaTwW1IsgQ3uD7csKxlbvpDnNUXiXPn+1KOnAlvx/fRTqAhf1YHJJP0WhtgGQBjB5p6YE0d5RHbWhlKxg3hiuaWOnVFS0twtK3HMOzPrARu0XcPKwBhY+59spDHsg/iyNpFEwZ88Cb7kMTX3LizhwRBaFnJ0VEHkOgHCcYD4Q5tOO1mo0maD19R7gSSzJc8kck4SgkfrxJAtr5q16alGKBFDBFcmxonKMYrMTH7O9h5o39AIj2a/DcSb+Q/i5QWwuJUcui6P7oikWCvqTx8ZqbB3oC8+LJefGoMVkXWp3VdfgcWTVYpN9bPNKRnYjWt
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:33.7127
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc2f0264-4bf8-40ca-2ee5-08df5cf6d661
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7473

If the OTG ID pin changes while the power domain is off during system
suspend, resume initializes the new role without cleaning up the old
one. Gadget or host state can remain stale, and VBUS may remain enabled
after a switch to device mode.

Save the mode at suspend and, after register loss, clean up the old role
before initializing the new one.

For device-to-host changes, disconnect the gadget and allow software-only
endpoint cleanup without accessing device registers in host mode. Mark
endpoint state as lost and clear stale FIFO assignments so deferred
endpoint disables can also clean up safely.

For host-to-device changes, disconnect pending transfers and release VBUS.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Note: gadget ops called in host mode after the role change (Sashiko) also
happen on a runtime ID switch upstream; left out of scope of this series.

Changes in v9:
- Hold vbus_supply_lock in dwc2_hcd_role_lost(), as VBUS supply helpers
  now require it.
- The legacy USB PHY left suspended by dwc2_hcd_role_lost() is now
  resumed by dwc2_resume() on register loss. Issue raised by Sashiko.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=10
- Clear state_lost in dwc2_hsotg_ep_enable(), so it does not persist on
  endpoints that were disabled during the role change.
- Drain EP0 requests in dwc2_hsotg_role_lost(), as the disconnect skips
  them before SET_ADDRESS. Issues raised by Sashiko.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=10

Changes in v8:
- Track lost endpoint state and clear stale FIFO assignments to support
  deferred endpoint disables after a role change.

Changes in v7:
- Set op_state to host before disconnecting the gadget, so synchronous
  usb_ep_disable() callbacks do not access device endpoint registers.
- Allow software-only endpoint cleanup during gadget recovery.
- Clean up the old role before the common register-loss reinitialization
  path; reuse dwc2_hcd_restore() for host recovery.

Changes in v6:
- New patch added since Sashiko finding
  Link: https://lore.kernel.org/linux-usb/sashiko-outbox-219256@kernel.org/
---
 drivers/usb/dwc2/core.h     |  8 ++++++++
 drivers/usb/dwc2/gadget.c   | 46 +++++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/dwc2/hcd.c      | 23 +++++++++++++++++++++++
 drivers/usb/dwc2/platform.c | 13 ++++++++++++-
 4 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index c0cb643eb80a..891830f5cb04 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -96,6 +96,7 @@ struct dwc2_hsotg_req;
  * @isochronous: Set if this is a isochronous ep
  * @send_zlp: Set if we need to send a zero-length packet.
  * @wedged: Set if ep is wedged.
+ * @state_lost: Endpoint state lost on role change during PM domain power loss.
  * @desc_list_dma: The DMA address of descriptor chain currently in use.
  * @desc_list: Pointer to descriptor DMA chain head currently in use.
  * @desc_count: Count of entries within the DMA descriptor chain of EP.
@@ -147,6 +148,7 @@ struct dwc2_hsotg_ep {
 	unsigned int            isochronous:1;
 	unsigned int            send_zlp:1;
 	unsigned int            wedged:1;
+	unsigned int		state_lost:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
 	bool			frame_overrun;
@@ -888,6 +890,7 @@ struct dwc2_hregs_backup {
  *			remote wakeup.
  * @phy_off_for_suspend: Status of whether we turned the PHY off at suspend.
  * @uphy_suspended:	Status of whether the legacy USB PHY is suspended.
+ * @suspended_in_device_mode: True if the core was in device mode at suspend.
  * @need_phy_for_wake:	Quirk saying that we should keep the PHY on at
  *			suspend if we need USB to wake us up.
  * @frame_number:       Frame number read from the core. For both device
@@ -1092,6 +1095,7 @@ struct dwc2_hsotg {
 	unsigned int reset_phy_on_wake:1;
 	unsigned int need_phy_for_wake:1;
 	unsigned int phy_off_for_suspend:1;
+	unsigned int suspended_in_device_mode:1;
 	bool uphy_suspended;
 	u16 frame_number;
 
@@ -1441,6 +1445,7 @@ void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_remove(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2);
 int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost);
+void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg);
 int dwc2_gadget_init(struct dwc2_hsotg *hsotg);
 void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
 				       bool reset);
@@ -1478,6 +1483,7 @@ static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
+static inline void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
 static inline void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
@@ -1528,6 +1534,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
 int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
+void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1557,6 +1564,7 @@ static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 { return 0; }
 static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
 { return 0; }
+static inline void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 9133df359a63..1d0f66850be4 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -4196,6 +4196,7 @@ static int dwc2_hsotg_ep_enable(struct usb_ep *ep,
 	hs_ep->periodic = 0;
 	hs_ep->halted = 0;
 	hs_ep->wedged = 0;
+	hs_ep->state_lost = 0;
 	hs_ep->interval = desc->bInterval;
 
 	switch (ep_type) {
@@ -4354,6 +4355,9 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	}
 
 	if (hsotg->op_state != OTG_STATE_B_PERIPHERAL) {
+		/* After register loss, only software state needs cleanup. */
+		if (hs_ep->state_lost)
+			goto cleanup;
 		dev_err(hsotg->dev, "%s: called in host mode?\n", __func__);
 		return -EINVAL;
 	}
@@ -4375,6 +4379,8 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	/* disable endpoint interrupts */
 	dwc2_hsotg_ctrl_epint(hsotg, hs_ep->index, hs_ep->dir_in, 0);
 
+cleanup:
+	hs_ep->state_lost = 0;
 	/* terminate all requests with shutdown */
 	kill_all_requests(hsotg, hs_ep, -ESHUTDOWN);
 
@@ -5273,6 +5279,46 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bool lost)
 	return 0;
 }
 
+static void dwc2_hsotg_invalidate_ep(struct dwc2_hsotg_ep *ep)
+{
+	if (!ep)
+		return;
+
+	ep->state_lost = 1;
+	ep->fifo_index = 0;
+	ep->fifo_size = 0;
+}
+
+/**
+ * dwc2_hsotg_role_lost - drop gadget state after a role change in suspend
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * The core came back from register loss in host mode while the gadget was
+ * active at suspend. Disconnect the gadget and clear stale software state
+ * without touching the endpoint registers, which are not usable in host mode.
+ * Invalidate non-control endpoints before calling the gadget driver, which
+ * may disable them later as well as from its disconnect callback.
+ */
+void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg)
+{
+	unsigned long flags;
+	int ep;
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	hsotg->op_state = OTG_STATE_A_HOST;
+	for (ep = 1; ep < hsotg->num_of_eps; ep++) {
+		dwc2_hsotg_invalidate_ep(hsotg->eps_in[ep]);
+		dwc2_hsotg_invalidate_ep(hsotg->eps_out[ep]);
+	}
+	dwc2_clear_fifo_map(hsotg);
+	/* Not drained by the disconnect before SET_ADDRESS. */
+	kill_all_requests(hsotg, hsotg->eps_out[0], -ESHUTDOWN);
+	dwc2_hsotg_disconnect(hsotg);
+	hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+	hsotg->lx_state = DWC2_L0;
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+}
+
 /**
  * dwc2_backup_device_registers() - Backup controller device registers.
  * When suspending usb bus, registers needs to be backuped
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 927f3c641868..b2b490cd16d3 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2392,6 +2392,29 @@ int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
 	return ret;
 }
 
+/**
+ * dwc2_hcd_role_lost - drop host state after a role change in suspend
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * The core came back from register loss in device mode while the host was
+ * active at suspend. Fail pending URBs, release VBUS and clear stale software
+ * state so the host can be started again on the next role switch.
+ */
+void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg)
+{
+	struct usb_hcd *hcd = dwc2_hsotg_to_hcd(hsotg);
+	unsigned long flags;
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_hcd_disconnect(hsotg, true);
+	hsotg->lx_state = DWC2_L0;
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	scoped_guard(mutex, &hsotg->vbus_supply_lock)
+		dwc2_vbus_supply_exit(hsotg);
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 69a0ab9ce672..974767a709c2 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -684,6 +684,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		is_device_mode = !(dwc2->gr_backup.gintsts & GINTSTS_CURMODE_HOST);
 	else
 		is_device_mode = dwc2_is_device_mode(dwc2);
+	dwc2->suspended_in_device_mode = is_device_mode;
 	if (is_device_mode)
 		dwc2_hsotg_suspend(dwc2);
 
@@ -736,7 +737,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 static int __maybe_unused dwc2_resume(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
-	bool lost;
+	bool lost, role_changed;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
@@ -806,6 +807,8 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	 * controller must be reinitialized.
 	 */
 	lost = !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
+	role_changed = lost && dwc2->dr_mode == USB_DR_MODE_OTG &&
+		       dwc2->suspended_in_device_mode != dwc2_is_device_mode(dwc2);
 	if (lost) {
 		/* Drop stale low-power state before any sleeping recovery step. */
 		scoped_guard(spinlock_irqsave, &dwc2->lock)
@@ -814,6 +817,14 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		/* The PHY may have been suspended in host or device mode. */
 		dwc2_uphy_set_suspend(dwc2, false);
 
+		if (role_changed) {
+			/* Clean up the old role before initializing the new one. */
+			if (dwc2->suspended_in_device_mode)
+				dwc2_hsotg_role_lost(dwc2);
+			else
+				dwc2_hcd_role_lost(dwc2);
+		}
+
 		if (dwc2->dr_mode == USB_DR_MODE_PERIPHERAL)
 			ret = dwc2_phy_init(dwc2, true);
 		else if (dwc2_is_host_mode(dwc2))

-- 
2.43.0

