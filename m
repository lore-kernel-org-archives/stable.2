Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640644;
	b=DsKuGlqDZZFVRJuQ0tdrfnK4DIMjvEW6YactuqjLnkRxm/Bf/VZW5Bg2O+s0zYlQ8kvi
	 UTLv9paQC3KeIPShYZAWvsr6bpU5V2z8nwAwLaGAno6ZJOxJEyvuIqnzr6+4biNLDXXYy
	 yAQvNgF7ZIFReDgYgyM/L+cCjPXkYlmMv2zINJpb+ogGyChyhcTF2lsxcRzITGZHMNAUZ
	 gDz0EBBtp0Q0XwVyi15J6vZcolEI2UqmCKZzNciS6u7uhrDXBTvceKR63jLOfW+ukKigO
	 IK/lanY/8t0o4yQfrFYIVR0LTgb2k8a46Q9yFA6qFdlJqDrbzPCf6y0U1OU69zUACLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640644;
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
	bh=6sptB8A1daXhMkzFuvMd1Fb/V1k8ovOzupMJQJ9iIcM=;
	b=QkIHUXIVUf8x+ShXLsFv8qrSmC+si4VIU8KrLB47TttCR8StChlxJt29RduWvLs/SBhm
	 YJvDpSQ46e17PNKN4pa08bhfuTgGdBLdDbUt9+ZxXG6GmJG4kV7+nMCMQwWzsg1GcS/v4
	 cQZVGrJqurxNuGajiM5MpXuNBxjnWAjP9QVJ8mzdmTqno1wRVkRfIAWwnLMapBQd8l3mb
	 S3qL5B3NDCc+KufCUoytfhsvfNOHxHjBcjeRJVK+qsHe4QbqGQYhiXjooy+GXoeotURsI
	 XEdFuliEG890fkUApkGUtc4ODsYjKA2FjSZzwhKpQDwqGKX6Ou1itdLmeAH7ZYqN4uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bCcNlSZc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.3
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013003.outbound.protection.outlook.com [52.101.83.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6845606A33E;
	Mon,  7 Dec 2026 10:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6845606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bCcNlSZc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iqTtOWNmAxePUbIr48DaSD9PDqdlxCVCtcgStTTYw63kowlGBnwGbN6OFO1V6C3va5P10lJ6JWsq52osgjPWJPJcavQSF3LjSmy0yjPKTyXf6M+cZlV2mneNhUtNTIkEQ00A+vTmsDoTNUPNFtozPQGoo85G160rTk8We9qckmJJLFuXRX2yQ4iKkG/lSXbvjn9xg/0pkXmzRpFZeCOoWHZU7Iorh0f8ikGRC3PA5JyUMsyp+6LegwZbHWJMobRpz4BHp9Dxk4/1VCKD2gUR37DSCa5ivnjqo8jdJ35ULuT1LKhq3oEDtirv7yfuturLCF0ctr1zzCipXB2Sz6+rlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6sptB8A1daXhMkzFuvMd1Fb/V1k8ovOzupMJQJ9iIcM=;
 b=APbNb9OzFaS/naJ6thPOVoQjXH6PGT11YlKYwWLPBFVtjCrGbns97GExL8N5JkLJho1acgqpI0ZKNo6q1S39rkfFyUaZk7BpmVhbcG7hoMuIPb3ML26i6yOdIR0cT1o+9mJmt/Noo9D617thOVKyQV8TSmQixisRpokeYW7IDzrhH1Tvt7W7US4HIOD70Lk5w9PYGRnpDUCNv46Yu0hLqhAi7ZEv2vMV0FNNd3h1wq7WKz4bedomtdWdVCelobQN9zHCGBRfr1y1r2Ckj36ATYLwO2W9kPSUyCvRT+yDCg5sridz0eKqfK1vdqd6kN1ecsuzK+2+9Sx1pmnvKGL+hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6sptB8A1daXhMkzFuvMd1Fb/V1k8ovOzupMJQJ9iIcM=;
 b=bCcNlSZc7oJbdPhTux/W55bC/qHXZmpeRLvXfcYy3fxDGRRo0k4iSY3LM3UqoLAKs+QOkhEvGI+ntQ1BSTtIFnBDziVNHmozAFOPscp/elpZdxbP5zhvW1JjixJspwHb6o88GeXQ5FdlBe+k4B+gLaW2UWW/AEmco6DEzMN22tngh8s5kNWMVTxnVXLMWeyERkhDYhrpK5VuTqkYBC1TBaCvPq5756FyagLEvv9S+SFm0kMc2MtCOVE5713OaN2mRRZ3GakSGtkSa8c/DmIC3djS7GkQmMpmsb3i+XCh1Q+Jm9da8tVfMMDkiRPBiaJxN3NU452bj32O9a7cS0csDA==
Received: from FR4P281CA0171.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::18)
 by VI1PR10MB7670.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1c0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:34 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::4f) by FR4P281CA0171.outlook.office365.com
 (2603:10a6:d10:b7::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:38 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:12 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:10 +0100
Subject: [PATCH v7 07/12] usb: dwc2: keep TOUTCAL canary valid after PHY
 init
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-7-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|VI1PR10MB7670:EE_
X-MS-Office365-Filtering-Correlation-Id: 442b2f9e-aac3-48ce-644d-08df544feb4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|10067099003|56012099006|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	A+dOb5IBbbhO6aAbcihN6hPOE5t3cIJhh/HQf/3SwMMJ97ysxyFV7UlF7bDqOcqJXzC35bDAWrYeJn+U2/wxpJ9C1bQyd10woFsPkFlmieVl002DkjECsE8bV/xUyC5EKu/kgCI/cBLxnmz05NcXg1GkO4o8jIu0kMuvvuoHs/JHJ1jr/SFWlqw9seuWTv44GwWg+PM7px6KE6Mu1cDCvCYxCaexpd09rV/VWxeh9Z3AyZTQ6o5lQYquVEYms85WOtYNmqSf2m9zxE6szOnxtrk+Vee4hNWXdea5RCSQSWMk2Q2bomiA1tcKwYqQUzh6WMB9uD8gUEnLoCyIwZkmG/kQVU+qPLiZt2ZOZdyhaKz/8WbScKiXMxgcewS1wFBcOCst4IGHnFoYrL5SERnAv5BicXCREE3f3xJHoHDwG0NJ35rtXlKq+qsWN9j44lK2HC4nw0mqqxlr1LZqF8adUM1nl2/Gd/VjglJwy1O4Tx3n5NXm7PNKj9SVmNyZldbhfIABz4EMhZl4AH4N7Xj1nwppdkTRvAZiaydUmZX5ip/+bnQyJvbmmVtLVhdkL8PQwIk4pJkqjWaSX8uJDuuki6l9L/hc7biGa6cGi/xl7pYNPnz1nbjyGr5BoGAousMD4s2vB6swVGcXQMdjyfESZg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NqiSLXiQBjDydq3BJvD6c2YBx89xaGMDahtSrQn3znQhl6CwnxRtVbd3JunQRWHxBIltxmVNzSTj8X0jUIrXCrKKl+8wC4apJ4TmLpJtu6FIiR0mhVhdX9Xkf/oKnHbESdF+HEnNAoxyemQam0vyT8g5nT0n4k6EVBjeW4+PRTJ4iGkMtHFcd1HDOXA7VDEcOb4BJYr0oAWhccI18yoNldKYrrVBw6I6axn5LpI2mI4VEgI3Uf8Ue095EQasal7tSsUvh90mvHDQVFansyPANSjucr3kC5rgCaLtSp/eb0bQOsk/gFy2ApxqtqAChty+96O+vHVURciwWgx8ZGFrD7Z+tbBIyrsYkgymhCuSzOhrK8Ad69v0SEEWoRcOvJfAwMoEfA/OY2zLvbpX5QLhD19NSAPCJu7WldwlEyejbQ6stJwIc/YAGmKClSFgp2xC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:33.6581
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 442b2f9e-aac3-48ce-644d-08df544feb4f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7670

dwc2_resume() uses GUSBCFG.TOUTCAL as a canary for register loss during
system resume. PHY initialization can reset the core and clear TOUTCAL.
In dual-role device mode without a gadget driver, TOUTCAL can also remain
at its power-on value of zero. Either case can make resume falsely detect
register loss.

Run PHY initialization before setting TOUTCAL in
dwc2_hsotg_core_init_disconnected(), and initialize TOUTCAL in
dwc2_gusbcfg_init() after PHY setup. This keeps the canary nonzero after
PHY initialization and in driverless dual-role device mode.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-usb/sashiko-outbox-219256@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v6:
- New patch to address 1st finding of the Sashiko review of "usb: dwc2:
  fix recovery after PM domain off".
---
 drivers/usb/dwc2/gadget.c | 4 ++--
 drivers/usb/dwc2/hcd.c    | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6cae73cf00b7..522ed181d0f7 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3462,6 +3462,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 		}
 	}
 
+	dwc2_phy_init(hsotg, true);
+
 	/*
 	 * we must now enable ep0 ready for host detection and then
 	 * set configuration.
@@ -3485,8 +3487,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 		usbcfg |= GUSBCFG_SRPCAP;
 	dwc2_writel(hsotg, usbcfg, GUSBCFG);
 
-	dwc2_phy_init(hsotg, true);
-
 	if (!is_usb_reset) {
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 		if (hsotg->params.eusb2_disc)
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 94c06521e2ff..fdd2221df19c 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -128,6 +128,13 @@ static void dwc2_gusbcfg_init(struct dwc2_hsotg *hsotg)
 		break;
 	}
 
+	/*
+	 * dwc2_resume() uses TOUTCAL to detect register loss. Set it here
+	 * for dual-role device mode before a gadget driver binds.
+	 */
+	usbcfg &= ~GUSBCFG_TOUTCAL_MASK;
+	usbcfg |= GUSBCFG_TOUTCAL(7);
+
 	dwc2_writel(hsotg, usbcfg, GUSBCFG);
 }
 

-- 
2.43.0

