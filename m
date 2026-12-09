Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830170;
	b=DeHnAkUhtR/pjbtMeQNr3C2TNW1RuSw7BQ36EfYJsj8DKmyS5tt6lq9YcWyrLg+YooyT
	 PqYiAe5TZzEhmJsO8xN7qKhaoRmJbfOh7Q7oM3u2M4FQaDWkYhsw0ywjU338IA9Ca21V6
	 KE34I/YtA3MK5w50vC7/y0eIAzKdCgfcRPhEx7mFc9XBPEmVfBIde9ZtOepK+RUVklGqS
	 OlzHtrlhuDFWDbAviHjlHKMuUzI4mC+XoUkfA0P6ikcRwLk8GiyZjOsMmu87ntGc2/EmY
	 U33mNweoS/saw6KlrLg869g1JG6bm4gAKqicVJwZdOg+OmNnPNN1i2U4AVrxEGsgIzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830170;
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
	bh=4VQTDwWZj/cwqALEUjF65x8bDBVKib4cvtTO4co+Nh8=;
	b=FBgOYzMbXMzcWeXcqjwI8sV9DoJVqNKZq3IlWvOXTboqBJBZJsXwI5tNEgEa2U3hQkuO
	 K3zbpLNmfdCLLSYuEsjPwFfyFz6fFABewX5F5Mrl+rzxqqCSpIfNcB3aJ6Bx5fqGaEVGQ
	 VqmGOW4VZG9qldN83EAfgmC+oTo8wgB2zDiWE0Dy4Iwi7vXGssb0IeKy2/DzhVLZQHJey
	 zbN6vl9BiMCswHPEU5OFvivwSbDYYr0TsFMcifMUzhdELP8AhYW1PI/lEIG4xmdQa1hXa
	 dP63UtlNybTqKPL6YTgod2l8k/9frbNqMekqKqsgzOdJn/9/s9DRKGD/lunVDIcuxWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OKSIRvB1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.69
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010069.outbound.protection.outlook.com [52.101.69.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4DA606A336;
	Wed,  9 Dec 2026 15:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OKSIRvB1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nGy9iO0ajc/Ai3/42Q8Q8CqC1w95Fg7h9GvCvH+fgH7J6r7DtnURzJdsxWaJaCfKesJulu2lMJ5VRLDc7u8klgaGw7+gHuYFbTOS8llmEcExdVoIbikusSDQxYAb+l11tYbtI+PyusaFJJ9KLUXYPHWwfkxQqoaK4QEeZhxd5qbq2KTEoAauZzTtMY7kZvrAMfCJZzI0214JEasKjcYTbuYop/JVWRGNOOGhmSzZvsQVQHneuno3KV/13zZD47UdJ49FsQgYtOOCuklbQQHJkeZl//9Rh58uW8rCw51uPv7udBq2vMx0g8c7NB96gNQZ5eQ7BrvzBgJONuxRPBB81w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VQTDwWZj/cwqALEUjF65x8bDBVKib4cvtTO4co+Nh8=;
 b=sZ0LvhZAwW4fEKAxXO4d9Piek8TD7AzUJ+mw4rDHfwgbL3X6xXgu/UI8xDR+TqxAjVEYUzF01vEf+t7yvtEMySHZJzA+vyCCOttC6TOs059JdUuWpDMuhajo96SlOZ+uN8TLCv7XMOgM6554YxhjgyU7r2YQh0H8Rn3wtLQr7yJqznK/9ZhpsXCdkNnTJytjxjK3g8yWN6nQXMHb9fv0YIJOcw+VUhD/SHBKhQK9B2UmEJa5ExR39FNMdrdoQkDDac1G28L+FbhhGPGhlS0+1Ss24Plya8M1m4RiuDSPWfUwj/SQHG1vadduIiSd4HT+5tKGRzFu3lF141rpMhMuYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VQTDwWZj/cwqALEUjF65x8bDBVKib4cvtTO4co+Nh8=;
 b=OKSIRvB1r4PxSgfs1OXkO8JJw4nHILA8lWgEG/2tqdmbgUI55rSwI28EzYfWGFTmH3X9mFpvs7jvklKoXEaMAMSe7NNMYc2LgG/DsmAKCJcMzaWYUNfmp36UghohQ2/Yd4p2yDuP5m6/KbSLEsMNwVeqr7cQgbQNg2ZOcbtwGwbSKvq3LVCrH2AtaADVmQkwihDs6VyLvax/l7uYExcP+oSj5dOtcGcSsmJSYo+hNKouG6DSesMYt8H4cACdGcESxUOh0qw9VzPCc/iv6NNbX4Gq6b77EQw55IxkIv1OQLlvcjh0tTso8Om/8jxpA18V8dq57HnABooDNKSRGgkaMA==
Received: from DUZPR01CA0275.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::6) by FRWPR10MB9322.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:d10:184::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:24 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::8) by DUZPR01CA0275.outlook.office365.com
 (2603:10a6:10:4b9::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:42 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:18 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:05 +0100
Subject: [PATCH v8 10/14] usb: dwc2: clean up old role on mode change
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-10-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|FRWPR10MB9322:EE_
X-MS-Office365-Filtering-Correlation-Id: 55d635dc-6adb-43ed-e124-08df56093458
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|10067099003|261009223027099003|11063799006|56012099006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	qWJqsyHMmQmScawT1KtepEpayoC6A7gLlLUzf1jYqIYEMdkluYBL2ldrouZxtqsBC0r1vOx4KSgoT2QQJVbR7lfU2QjwByZC67P99BdDaNNjg3A6skWZE5WWK8DGrC5Hh+J4tt+N30xNQJnatGUkhmB7ZLfXQyABEiY1SyS7LAeGMYRtiYpoipJ72UAEqDRm7EhqddnwukMmVzbzz5uEkaY4tEyp8kVa9EH+4lVLyoeQeeo9vHncSFwAY1QWZdeIF+nGlN0tgbB7ezucN1BHnhB/iSpQvYWYKDapqcjZMx2GKo26Z6tPfq4+32lmXcadpoodAFoU+2veq7+6rcSX3wFuwDcCb31A8naWS0dYLPJ3ZsmMssF7avHtLw20aWT2hPgyXu8w+3/1Q6AObn8OCSoCdFci/wwr/Uwm4gyMZYcXZdAXlZtbkSziS50VsxBTQd6kt5JH0kLGUf8pKHdt2kSYmV8Sh8V9JI3plrYsF0wgxOskU0HLVLoDW5wv6kzuMLFmVPQO415WZJagINNPJcd0EUrQx4NL08NSgCtUhjzWAtvU8KJWBHvmv+KkpuyPNOXpzGG/Cv5EFOJZtEBIgSjhcsQLPnwXtoL28tkQstxwz9PzwqKGzBfNIHkhPNEBKjeiXjfwyP+uLgtg7jBa/A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZfNPrWjiLKxvUSB+SpRGSDCng/NafCgBU7185ED7WzCrWvLR6o5HgxVYr4nIWs/atuxAwBfav/7G+tpeNtvo0DDULJ68CGzm5QupBOf6F5LDRGwUZ4Cfd7zYo2AngGoIoaUmt1N0Cva51jTOKVx0U7TH8VptKbE5Zei1D//83h73kjCIBua17tMkIWYfIoGEq+dkO794ep5THayMeRnSFV173JRUPLXqS8MBQEb6Zn4Cdd6opj225N4lFUNRAMGIYTfCZ74SCe+/qX/G2LoragAG8rRVl7Wm4ZBr/WNchNeOKemgab0Iu2O9aDLtA4pt11n7B+AMVrJIMyQNgzn/5LLLtxmewXgq6sLNsp/1fmWCIuENnYGFvSX9h6NcoJD+5rfrAD0NWCxyl1qmmDJYw4EKlsVmgSMQqv5cU8XKsRahzbuPG8nx6JxWUxxqe7Hq
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:24.1732
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55d635dc-6adb-43ed-e124-08df56093458
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9322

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
 drivers/usb/dwc2/gadget.c   | 44 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/dwc2/hcd.c      | 23 +++++++++++++++++++++++
 drivers/usb/dwc2/platform.c | 13 ++++++++++++-
 4 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 528df95e8558..8ffe6828e997 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -95,6 +95,7 @@ struct dwc2_hsotg_req;
  * @isochronous: Set if this is a isochronous ep
  * @send_zlp: Set if we need to send a zero-length packet.
  * @wedged: Set if ep is wedged.
+ * @state_lost: Endpoint state lost on role change during PM domain power loss.
  * @desc_list_dma: The DMA address of descriptor chain currently in use.
  * @desc_list: Pointer to descriptor DMA chain head currently in use.
  * @desc_count: Count of entries within the DMA descriptor chain of EP.
@@ -146,6 +147,7 @@ struct dwc2_hsotg_ep {
 	unsigned int            isochronous:1;
 	unsigned int            send_zlp:1;
 	unsigned int            wedged:1;
+	unsigned int		state_lost:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
 	bool			frame_overrun;
@@ -875,6 +877,7 @@ struct dwc2_hregs_backup {
  * @reset_phy_on_wake:	Quirk saying that we should assert PHY reset on a
  *			remote wakeup.
  * @phy_off_for_suspend: Status of whether we turned the PHY off at suspend.
+ * @suspended_in_device_mode: True if the core was in device mode at suspend.
  * @need_phy_for_wake:	Quirk saying that we should keep the PHY on at
  *			suspend if we need USB to wake us up.
  * @frame_number:       Frame number read from the core. For both device
@@ -1076,6 +1079,7 @@ struct dwc2_hsotg {
 	unsigned int reset_phy_on_wake:1;
 	unsigned int need_phy_for_wake:1;
 	unsigned int phy_off_for_suspend:1;
+	unsigned int suspended_in_device_mode:1;
 	u16 frame_number;
 
 	struct phy *phy;
@@ -1423,6 +1427,7 @@ void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_remove(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2);
 int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost);
+void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg);
 int dwc2_gadget_init(struct dwc2_hsotg *hsotg);
 void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
 				       bool reset);
@@ -1460,6 +1465,7 @@ static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
+static inline void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
 static inline void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
@@ -1510,6 +1516,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
 int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
+void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1539,6 +1546,7 @@ static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 { return 0; }
 static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
 { return 0; }
+static inline void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index ef24ecaecd82..9180a1434170 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -4341,6 +4341,9 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	}
 
 	if (hsotg->op_state != OTG_STATE_B_PERIPHERAL) {
+		/* After register loss, only software state needs cleanup. */
+		if (hs_ep->state_lost)
+			goto cleanup;
 		dev_err(hsotg->dev, "%s: called in host mode?\n", __func__);
 		return -EINVAL;
 	}
@@ -4362,6 +4365,8 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	/* disable endpoint interrupts */
 	dwc2_hsotg_ctrl_epint(hsotg, hs_ep->index, hs_ep->dir_in, 0);
 
+cleanup:
+	hs_ep->state_lost = 0;
 	/* terminate all requests with shutdown */
 	kill_all_requests(hsotg, hs_ep, -ESHUTDOWN);
 
@@ -5259,6 +5264,45 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bool lost)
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
+	dwc2_hsotg_disconnect(hsotg);
+	hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+	dwc2_clear_lost_state(hsotg);
+	hsotg->lx_state = DWC2_L0;
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+}
+
 /**
  * dwc2_backup_device_registers() - Backup controller device registers.
  * When suspending usb bus, registers needs to be backuped
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index e59edf55d5cd..953f34c44d2d 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2390,6 +2390,29 @@ int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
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
+	dwc2_clear_lost_state(hsotg);
+	hsotg->lx_state = DWC2_L0;
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	dwc2_vbus_supply_exit(hsotg);
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index c85069942a88..c08a531ef693 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -669,6 +669,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		return 0;
 
 	is_device_mode = dwc2_is_device_mode(dwc2);
+	dwc2->suspended_in_device_mode = is_device_mode;
 	if (is_device_mode)
 		dwc2_hsotg_suspend(dwc2);
 
@@ -717,7 +718,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 static int __maybe_unused dwc2_resume(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
-	bool lost;
+	bool lost, role_changed;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
@@ -773,7 +774,17 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	 * controller must be reinitialized.
 	 */
 	lost = !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
+	role_changed = lost && dwc2->dr_mode == USB_DR_MODE_OTG &&
+		       dwc2->suspended_in_device_mode != dwc2_is_device_mode(dwc2);
 	if (lost) {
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

