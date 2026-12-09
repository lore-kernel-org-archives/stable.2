Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830169;
	b=fdywDviHLFAERI8QpLuSnn+KTDtB1lCLNSxqsegIeiuzxwdQ20oosJZmUS2V3tIy7jZ9
	 UA17aYFCuFo4QkF4eZYBVAtNOcwe6HpRU9SyKI6uQcHYAbB5iB+07QNpkOhlktvpRE+Rl
	 1nO/dy/Iih8/1vcj+JXnuKpQayPlzeZMJgtUYM1ZgYLk7+HAzVhsDiHK5CVpTNIZVui9p
	 zo3lspY5X1ZFgoxUi1fwEUewShwiQsHxjiLG7ybIeUfm9Zu3onL8k7fUvnlPbr9+btmLK
	 BNhFhPrpXNJhfB5k4DcqBMLW2Je1kR+o4qE8X82aK4wpPUZNmEnnfVjZHZ4GL5OpsoA==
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
	bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
	b=g47hitAfuMIQrBMllY2V3wL790G09QVHmfJAIa17igjXNDdKXAw2cAVo2zH0rzdx0+y4
	 8ZxI4g7DSrsXusMLP+lc9sCkZekCE6btvUoo25riy46azVQBNIEOC7oGFj/T5qC3p8sY3
	 Kv5g5+MPaYU3OPcuR4Nz0E8CGIzzHB87RLnPIdNbhh7IAfvfPkgtGAfCfA+nFvDhtP+nw
	 eaXXZdODA6wRXRP8SiwJkUsvVb0TTRFH3GiggicxyKI0NKM+tdikPkiU8uWQYHdiyplB0
	 joIu8tyHzBUJ0BoJYH3l+G+IA4OmNEFe+J+bWYfMr+VCm31vA/wKlloiHDHnRm6jKIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gmRqytLo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013051.outbound.protection.outlook.com [40.107.162.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C4F606A6B3;
	Wed,  9 Dec 2026 15:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C4F606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gmRqytLo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ptMjScKxJ5Ukm+Pu2Cl4IYNj47ITSURju4mQE0nxdYwzRXGnnEci14LV79cUTIiiFdOBjGCSuo7LbWJU/EGIKp/bkRHmRx3xZxR+MrjWfHOEhTQCHwPbq6MIjG59jjZQsgGlMkRcUMJgBgGSmmpdOgYEQxFdWFDbhSWraA4KwVrz23Pa6hunCuoxxvQzLmkVyn5NfR1mVL1Y9dZiIhfEaKKd33DcE3+11gChjbeTwpAimILt0oo/vRt2AGnfvwBkWEhbHGrVaxnxSBtbHjI9s/5q3oMoJj9m4kcyhYnksZHF9Hc+y1raq/tE2cmujq00GiGUunWGLXMc2UQwGSag3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
 b=kWwfCg7ckmuusw77L/Jw1OzUJzrHg9w0Enn46Wfpz0wDAhzFHfoNCWHDdNHGjBvKI6iz+IYJ9KL/te5IGmC/+DizaCeUbYFDrpwjLLoM4KkKU1WYdNz97N1+4hPx16aQPMwvArVCAe+w9SsYM2H16O5xo6e4u1KyOx9kd/IKgRsU5Cj8kcxHPvuDxSKMdlVHSFJwdS2PrTzV0m/FXZfNl7jkY7GVYJUdzEiEzzmd+9SWQhHBaMcGgxNkn9d0ZyaPXoDPEAEJx1HRtBBhFQ/XUTfQFEAGwuFBwRwlsyrCVw0z2RGhHJz7PhRmpYzaTXzkf3wDCiYt+ayqu99ytTezmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
 b=gmRqytLohzvpiBLotmEfOhjsyRHhPKfZ8q524iWnVG1YB3Cyr9gYA7Jfr/ks2kT71q1dnOv4NZ2AiG9/+v/o2mxUXuO3mAXcwhY5f7+l2rGaRgY62jU7YQreFa4y3QKH7UNqARRt1ERmCz+0OF5YNMxJMHGaHsKB4FUZYhj2c7LPbCf3jgv9px01S6rOxdLvTHVnJk7AWLbJc9JL90TjIWN4OujsPg4M6LosApPtud7zvqDUdpCNWSkRHdUobjDDG8uZTpVC+wj/mS923WfPH9QwA/n0i2bLxcGWWpVPjg83kgnDeTxvUE3dWjjUkEgCyioWYKfaxHyKPgDI7kbq9g==
Received: from AS9PR06CA0770.eurprd06.prod.outlook.com (2603:10a6:20b:484::25)
 by DB5PR10MB7889.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4a9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:16 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::69) by AS9PR06CA0770.outlook.office365.com
 (2603:10a6:20b:484::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:24 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:13 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:26:58 +0100
Subject: [PATCH v8 03/14] usb: dwc2: fix a possible interrupt storm in hcd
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-3-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|DB5PR10MB7889:EE_
X-MS-Office365-Filtering-Correlation-Id: 91374e57-4cb9-46b6-5666-08df56092fde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|56012099006|261021123027099003|261021121427099003|10067099003|261022075727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	aIYSWM6qyk5eIJCrizclh74EBkfA/SlcuNTtsPIfBLYdHDCwDQmwVjreuUX/vXdoFAuSJfjs+dhEQB2L1eoc0RSH3zs48ghgOl3SMLY/IOsLxqxc5FSAxKnB9K6zJcgcNS45zcb94plPX0s2e6OP0JWEEZnYm3GzJ/aH6VpHUmneqaNQjw0pfxaGbahwh/tLnrwyUK9i/qPjDLEWY8MvEy2kJFfBX3dB0dYPswnXmsVnQ+gOpHaAo4uKyYJo5Z0+RWFlRejmVuFV8hCawnBlFDo0Ky3w8wHR1JQstVXZFPBONER9S6x83al77hvfXEM/bJsqD+YRwUQf/TO3ri6g86U13dZSRDvuI1BqTJpeeXn+xy8PZSF2960OXYHMuStGYh1KSF0/QyJ4UngV2qhT5thhLcUXIHJrFHLbGCGddn67ka/64a2LtMdHKCy8xQc//ReUvAzFzWeAvN3c2Gh03Oq9ZOEWIsY5irrrRf7ZTqe4YZKwZPS8EJXWmbFdRDW+q1bJzwW2lyfgXrxXWPF4PWg1Ho687/3lbXCnVHeFUiuqjR6IgskxUiQc7rthIpAgL2NVgAXTNrzEeydXkkIEelcb+4kbE/aRc0xDrB1WLAFLfBsS8kTpbfJUfrHLiyFdcTtiglvNia/s9NPZBrDNF138k2b4cMEbWY0Td5IzdmUC+2NvizqFm58TdOy/SbTphh1RImnuO0PyOMeVfKxHMw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(56012099006)(261021123027099003)(261021121427099003)(10067099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ClFsSLU2K214BiKyUP8CT+JFmD6FLkhXHMz3iSFTrFXNi2aVN53uYiZIA4mmsulfZ9P4CypHm1z5aHRZP5ElXXDQlL6spljH5IeNZVbtRxXjxDW7uWoxT0658oGs1gn6qCbGBJCta4QQrY42eNrs7MFVJE/liy7JQf19u15oGke1Qv6/SefYk8QKyThASfTxPPFbzGQ6fH4+NNZmr2Y/EittV/O63zpIRoRlIbnxXF7wuNBtLBKZBw210Y4InA0klJcPzAdzjWhgqw5kXO6XkJszpFliXb7uFo2bK47aeA1Q53B3Oz1twsQMC5nc1HKTeyamdr4v9L9OhACGoMVk33gTKZF6oy9xq4MSY8xLfmMlVgnYChqdMVjAowBMdtsqpJz1dSMNSo4jJnZmcXH1UjwoKkgviXIzl1PBZQyCZo0J+7v/yWay9ghqYNwVz0tm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:16.6829
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 91374e57-4cb9-46b6-5666-08df56092fde
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR10MB7889

The host interrupts are re-enabled in dwc2_hcd_reinit(). So there is a
race during resume between a possible hcd IRQ, and the HW accessible bit
to be set. This can result in a bad_irq to be reported (nobody cared).

Note dwc2_hcd_reinit() "Must be called with interrupt disabled and
spinlock held." So, move dwc2_hcd_reinit() and the glocal irq enabling
inside the critical section, after HCD_FLAG_HW_ACCESSIBLE has been set.

Fixes: ef5e0eec4764 ("usb: dwc2: Add clock gating exiting flow by system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Note it's been found while debugging with additional mdelay after
dwc2_hcd_reinit() call.
---
Changes in v4:
- Address Sashiko comment "usb: dwc2: unlocked dwc2_hcd_reinit() call in
  _dwc2_hcd_resume()": rather move the dwc2_hcd_reinit() and irq enabling
  under the critical section, after HCD_FLAG_HW_ACCESSIBLE has been set.
- Update commit msg.

Changes in v3:
- Introduce this patch since debug session (since sashiko comment on
  patch 1)
---
 drivers/usb/dwc2/hcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 40ab50538334..fc5eaff5b6eb 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4483,8 +4483,6 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 		 * the global interrupts are disabled.
 		 */
 		dwc2_core_init(hsotg, false);
-		dwc2_enable_global_interrupts(hsotg);
-		dwc2_hcd_reinit(hsotg);
 		spin_lock_irqsave(&hsotg->lock, flags);
 
 		/*
@@ -4492,6 +4490,8 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 		 * since an interrupt may rise.
 		 */
 		set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+		dwc2_enable_global_interrupts(hsotg);
+		dwc2_hcd_reinit(hsotg);
 		break;
 	default:
 		hsotg->lx_state = DWC2_L0;

-- 
2.43.0

