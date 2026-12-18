Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591932;
	b=bBLMG5E3IXgViAuTH+rdUhIrJwDZPoIqk+1xbuSAD57aXiqmXb5xEXjfGFZj/ZQzLKUE
	 sU4c4ACLy3BRO9QLwWqNZCkq0d3aT58oLHZHL9kZjfLgK+yqpnTsHkw45UoUi5RT5MyMA
	 /h6L3v31tjzTJB2/3NySLpHBG0Ph+ggyvLd1WRN7U+xsFR1fkTag4wdsLCRqemIHn64BJ
	 htacOXy+aqwOqBSNbpZl5thI/sK00GPMLvNz4h0D7scRB84aoaMCFRYZBgyvighMe+xYZ
	 rp3o3YyUPwH77erekOvjpWBJ7J6U/fmuFv0jwv3CKH+zktRdWTCiyB0lnYO1Bq5v3Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591932;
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
	bh=0wUj8fXj+1JYo705iHswv9GQeukXD11XDWMJxKcswJg=;
	b=kGRFur0lV+sK63c2Ye68qDD1rDjKa/W09g0eNzN0I4g2PosNBA/mmXctIZlZ+weNKZDk
	 wsUrCstuE4pnCNVo1jMFqZUeF/Tz44Xy5L7IgMphjkqrRVFBKZeoUwmq5E/Tv9c8uyMzm
	 poyvtNQqT8n5XWzG5O8KaZtJPWdWhMIBOBGmHIFOwKRTzBajz9iJM+DOQwSMGr1PaoWyp
	 fQ8wa5OnwjMLb50gAaQHXhBnbHu5KZ7IHRnptXzDxik+Fsbr9QEHoR9SvfskPD8kjNX1r
	 iAgEQEoBVlN2cdCg6/0cFOS/eaxhhrVAl/dH0wlHkjBWKoVJxxlNzA7fe3uAjEv03og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Sr4M6UdM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.33
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013033.outbound.protection.outlook.com [52.101.72.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D127F606A681;
	Fri, 18 Dec 2026 11:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D127F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Sr4M6UdM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vwaMau2p1zPA8oi99L/bK6RUu1sHd+xlAsvtml2pN9QtT4q7WLgNrQ1UYIDPBY0EpxfcQtWxJa7OrtV+kR7L/6dDs879PjgmwNZRX3w8aWgQafrlhXHPFgp6CW9yFW2BCIunobbDGf+6CNSZIxuxyAGfG6OzOBSzIjwjLuXijTkEp2XhFnxY9cWXYq+vi0TKFjItJD3cGwomlyjY0Glml1d+b2GB4v044c5BEFUc8u6OSHbwF7Bm9Xo0Yca1H9z3mn688/QejRo0Q6aZlFQM8dr0gbdhkMG7nS5qUvV6YLGt05r13uk20LTU6ykmXoj9PKHoi4Mh5XzaK/VA41yDiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0wUj8fXj+1JYo705iHswv9GQeukXD11XDWMJxKcswJg=;
 b=E/+kBjfTtxU80X8YOle+GgnPl6rRvnzG+C5MD97xZx3CGhD82A/soO93EY3GM/P+c6DCEmpAuHK9jsArXrDCXvn0kciaoNILB218HixYT3Er3saczFQGB2XYC9rses5lKHSjFrgiQJ4gVd2f/+ZBtTti09o25enMOy/MUlJnwuyDydtOKS5msqv750wVvymxsk02+6dikFzV3rCcpZjLtT6TwBmCtix93HYuVz5pkeCWCccN9Dvh5p50yHuO1JJiER0ba9toCDK3zjCdkSQsKQidogO48WP5qSXaKuWwTGnYTZGPf1/Ha7qqS41RGzUBDFpEmodWChwiv986P5zS4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0wUj8fXj+1JYo705iHswv9GQeukXD11XDWMJxKcswJg=;
 b=Sr4M6UdMvqzqkD1zYD04FVk6dkInawg9A423lxA634CTL0ETfJQ60vpwPN7rZftTa1KD0ntcaIs3G6aU7eD9ZWJ7cVO9jD0aAWAantSdCVnXg0aJGdOW4cJeLA82kxqqDxOWqBcIqowHjOHi6L71kFm8brb7VHn/6Ap2s5WiCRqfv+JZHIl+6YDMBP32sSPtoS22IjdIAYbLxXMEMDP2LBHTakfFkAEzESf7/Ru0TL1gay8nsIL5pGoVc+/yGSRpJQVawh2pW/2eOT7RiklWMQxq0UVO6ouWc6nUWngtz5L+Zx1eE6snKm/ioYdcvj57vKvPWtFR8ttEHPWXDq8PLg==
Received: from AM9P192CA0026.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::31)
 by MI7PR10MB894365.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:290:104::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:05:27 +0000
Received: from DB1PEPF000509F6.eurprd02.prod.outlook.com
 (2603:10a6:20b:21d:cafe::53) by AM9P192CA0026.outlook.office365.com
 (2603:10a6:20b:21d::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F6.mail.protection.outlook.com (10.167.242.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:27 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:50 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:26 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:20 +0100
Subject: [PATCH v9 05/14] usb: dwc2: fix a possible interrupt storm on
 stm32mp1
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-5-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F6:EE_|MI7PR10MB894365:EE_
X-MS-Office365-Filtering-Correlation-Id: 14f79c0e-d086-43d3-4d67-08df5cf6d273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|7416014|376014|23010399003|11063799006|56012099006|5023799004|22082099003|18002099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	fNyjvnaoVfNsQSleHNPMTYSdnyFPebBA1nW98IMI6qCjvhvhjqQWZMahxc6ttD1qc/L04ZeupIbwn/fTBnNqVpad12JaBGFgB9ZcKr68onu5mjX8iPa/I/PgGXWc6IJgCYtnvwDqtO6Z/3oP+It7ggxNBKeYMedz57cPO+Yc6AKZs12FMGjypELPZaCbdDsJ73joKHwo34GuQ2aCpbo9j+xelBVdeQYhdti5qiAzT/CZaya8TRf2bVTDP+0pjrz/oA1cMsZWwDG368IO0F934CFrs8bXpLulU8AtzEPURFLCtthkLq75t7wZTDlpTIG4fsj7FXl6cCBGrfdoERSCmzL9K8B87keHt0s3af8KK66y0wVqvdh/5yM286+UVtf5FF0Kj3Ar5qhfwxdN9oiWdSsd67JWQa3WU+57KkQr85aRbjOjqx21H+G2jBloaDuINwvjqZGKPlMtIw4NiHHapffsA8zltf7OCkFODXBnOO5d9WMt034ETPhWXsL4UXv48llRpM1lFl6vDHG6KjJnYnBsvM0ZyNZvDNCtW1Hrl8AiE5BhyXv6V6MTork6C1bGNuO8twJBS0XlzVdR/elIlw3VY5rMPpcMqRu9vtyBCiixBIQRYZmeLC55Og4TXeOcF6zKWafwhEPY+MPkh3mzXK40XJnSH1B315v9TkX+X5E=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(7416014)(376014)(23010399003)(11063799006)(56012099006)(5023799004)(22082099003)(18002099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	U6SMr+BE1OTEwhQGLt/Sd+SYEyyUNcai032s1dkbjfT+zg0MqhO6sSkW33xhmfnbOEgFPsB4D3keMv1ZPH7W2yIqcWQrAriVQojK/s1bo6LVAl06ZPhVC4FmbEt5QyuSx0IR2IJq44Z56q/UJil4EaD26/MwzgVKZhorWjFPdyPimsDIbB4uFKtzlQlMGnC1f7RCnxpLybVrMA+yCi11Ys3QH4GZneWEn7CKKIUfMTNtAgn7+j8ZPfMZITxMrlfh8/liqEcLXYM7BOAAttQcv/hVqjM4Do0ZwpnR3JMSn1jSdUr6zRrt55QvuhAeWPcJPcHDj33dA7nN28npu8GMRC2TSpUC0xgL5yIotXtiazaZbDspPFlmhPQnxdQRnNIFgdsPxsGDJmgA1w/GSNpqRE5uP6qXmwgyZ2idXmWUYK41zxRpTQr75ZN8EXcXDO4g
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:27.1144
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14f79c0e-d086-43d3-4d67-08df5cf6d273
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR10MB894365

On stm32mp1, upon resume from low power (stop) mode, in host mode, a
port interrupt storm may be seen before the hardware is accessible.

The core is able to generate interrupts during system resume in
platform.c when calling dwc2_resume()->__dwc2_lowlevel_hw_enable(). As
the PHY and clocks become available, a resume IRQ can be seen with a
Host Port Interrupt (PrtInt).

The wakeup interrupt handler make the controller to exit power down mode,
but the HCD handler returns IRQ_NONE, due to the HW accessible flag has
been cleared in _dwc2_hcd_suspend() earlier. It ends-up with the bad_irq
handler.

So set the HCD_FLAG_HW_ACCESSIBLE flag when the resume IRQ is handled to
exit from power down mode.

Fixes: b77b0d0021ec ("usb: dwc2: Add partial power down exit flow in wakeup intr.")
Fixes: 5d240efddc7f ("usb: dwc2: Add exit clock gating from wakeup interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Updated Fixes tag as proposed by sashiko in:
  https://lore.kernel.org/linux-usb/sashiko-outbox-253879@kernel.org/

Changes in v3:
- Set HCD_FLAG_HW_ACCESSIBLE only when dwc2_exit_partial_power_down()
  succeeds.

Changes in v2:
- Add check on hcd before setting HCD_FLAG_HW_ACCESSIBLE flag, to avoid a
  NULL pointer dereference on hcd in peripheral-only mode as raised by
  Sashiko.
- Add same handling in PPD mode as raised by Sashiko. Only handle clock
  gating and partial power down mode (PPD) as pre-existing wakeup handler
  manages these two modes. I don't have Hibernation capable hardware to
  cross-check this mode.
---
 drivers/usb/dwc2/core_intr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
index 6af790acc1a2..1381b2a6b1e8 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -463,18 +463,25 @@ static void dwc2_handle_wakeup_detected_intr(struct dwc2_hsotg *hsotg)
 		}
 	} else {
 		if (hsotg->lx_state == DWC2_L2) {
+			struct usb_hcd *hcd = hsotg->priv;
+
 			if (hsotg->in_ppd) {
 				ret = dwc2_exit_partial_power_down(hsotg, 1,
 								   true);
 				if (ret)
 					dev_err(hsotg->dev,
 						"exit partial_power_down failed\n");
+				else if (hcd)
+					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
 			}
 
 			if (hsotg->params.power_down ==
 			    DWC2_POWER_DOWN_PARAM_NONE && hsotg->bus_suspended &&
-			    !hsotg->params.no_clock_gating)
+			    !hsotg->params.no_clock_gating) {
 				dwc2_host_exit_clock_gating(hsotg, 1);
+				if (hcd)
+					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+			}
 
 			/*
 			 * If we've got this quirk then the PHY is stuck upon

-- 
2.43.0

