Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830165;
	b=2ZgI6twSJ6YHLQ6EbdRfYz9ynUKBqxGUAyo5XyddpDX9adqRsuQm/p9rE9o/hQvePXkt
	 isCNokh+RKKASIuhTBBYO++yE2RNm7XxbApU7Y4avZTx5MVzc0kxXL7Y2WCiMvZflFvgs
	 AJvrOvpLoXS6Ufn99s2f+sSjp9cJPYgWJMGbdFgOjKEbzjSxVgyORDglV514Nen6DUEx1
	 wKBdhSUoTCj7W7qaw5RQtu580clD2PDyFLI6WM6guAOFGahqRpPknco4Qw9NLwmU10b9K
	 7y15UenmZnEtPdcJF2PrnSrYSvCnZc3OkttyMlvCZWuGGFXErz40BQdrQhZLhOGZldQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830165;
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
	bh=1rWcSSwQcHyinYCtX2c9MGqAmsCjqp8FwfOZ1pv4ShU=;
	b=mFp5vr5QXbXMFzUaeRh214sr9BBXG/aVIV5W/Pa4Hd3iEDHUTkviEmen1Wpdy5izXLto
	 KuV8Y3neZ4SirhSRsJZBT2jJ2YvTxyWvuhg2QK/Krelc6ygf1kGyPLPLitU8V5g0+a8Vr
	 uBtnCugtHIKJS9eIiOenNYHePUwPA6ACyTJp7ad5GMUNpfMxfJWS1jCo/2WnnyV2Zh18K
	 CCYUZNWiHdKuYmqqHSlbSdSueqDAwvHxUC/fhKVDwRBcOyiHSt0Rkt9Ahy3qKWoVJWahE
	 Us2GdtN7EUpRRbcYto12iV2KzchMnHRB9NJVIqXT19VtdY3FrTaqc8ENWajdJSe/Nxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZG9gu9Rm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013002.outbound.protection.outlook.com [40.107.162.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F6A606A6A6;
	Wed,  9 Dec 2026 15:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F6A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZG9gu9Rm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m6Ka7CF55V95ZQ91L0upS7E0QbNV8+5am+lr2WZZJgDFMlDWXny9ZBXY02ACsD6rCHy+mDJf05GByHSUiI9eRqQXtB8lIECEqvJkg+8bQlchBYDqQHugKtpDk3r0r0pnQar2qyABaW3I3jx4nb7eLD8X9VCq9xJEd8PRse3SXbfu+8lipeTOBVOHEJkM8SMc4B5AU6xofXRrUPvTqqx09WzOSyBs0QK6TYV1z0L+d2zSx/BNDYyR9Gi8yPAbduhxceo1Qkww6a/V0+q8M7ws35zzTRPQJ9ZCHEFO1lrM8i/njFhc+fAOQQTKQTzAV9P90mOS2+IK0DsrGapfGGl9Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1rWcSSwQcHyinYCtX2c9MGqAmsCjqp8FwfOZ1pv4ShU=;
 b=W9gRbtDrv0izpsk9wEV8I0ooLHn9rUCQ6apAqGiUoGThtxtLdrCswnFOIKK6LRaSnovfLF/Ac1JogDy4ZURbpV9UtBk2/JKWKT/browDs8+WZW1xA7VwrXWNTrQbnlU/+RJJzqwEof1EbUyp6tW/kOKgUalrduDweNRuKFEXhoyALRREAGc7CEY5QaTESdtzeHDgkFWFRKbFXefz9n0vs7ay9vbzoPzwhb7LWdoN0opLUB73Ou4RL8iWYjRtD94lNifDpLgQgcT3I4sImbbSlwnYxplTVSz1vgw4Hi6qw7tFgD2iFWiNG6dIsaBcWfOrsd23fdkeueN6t9UAjn2hsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1rWcSSwQcHyinYCtX2c9MGqAmsCjqp8FwfOZ1pv4ShU=;
 b=ZG9gu9Rm3hpGAoB74StIYkfxBokOBqo9sV5G1+HJXuPeZLTClb0z4MZo5LeBTMu2DrRqOnHj/lJbDxPnDIHesfySt5DhuBRxLdzuWquNdCWj3L2l3YFA4jaymz6h7q1aSnxJYXADJMXSBx8ZcDj/N8FeFIkap3HMj4Ui6CZdc91nBlyDKolo6B4/P020+fAm/e1VJB5GcyVfNbOjP4uNjNI752i1R2loZe1Mj3iksviaERdHSH3uw5/HL+IC3okxj/67wuZhfw7u2w4MCR0k+nLkb406Yv8Xfetgkb87lzMQHoo6oCa68ZbBIO+W+Oym1Uc81+rdeRgQ4HAvVoLxkg==
Received: from AS9PR06CA0773.eurprd06.prod.outlook.com (2603:10a6:20b:484::28)
 by PAWPR10MB7343.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:2ee::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:20 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::62) by AS9PR06CA0773.outlook.office365.com
 (2603:10a6:20b:484::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:30 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:19 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:06 +0100
Subject: [PATCH v8 11/14] usb: dwc2: drd: restore overrides even if session
 is valid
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-11-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|PAWPR10MB7343:EE_
X-MS-Office365-Filtering-Correlation-Id: b5943707-9cd6-42ae-1eca-08df56093237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|10067099003|261009223027099003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	/954QW7od/lcPbH0TKqv6jda4vJNyT/DHz5l6kZnImbmMbxQ0Q5oYDRDHu+sHb1Go14g2MxPLNGJHdFHXD8ea9YAer+1Zr2r+QAC7AYREii8tVPx54sQ4k8Hm6s5ZhSQueL5QRWFX/fR6VSp9GQaZwcR2CAXIkVvqx378n6S4BDYm3Wzk6WuiBy9lYUHRZZMeq8sUV7k4k8Xu1HKHzeYrQwCvAl5fPfvyOOTiElhRjKCVDzZ8pNX/I+3uVzPb2Yk/fLWh99yTdsxvYjHL1XBVVzzYA0QG3MItsDU8NbZyM8TQ79Vx18PDnAbYC9x4gXLArumesF3wTu0qyziIHnhwf6hBXIFEkRGEsE50fOwTGB87+6rRtmKLAixkfoabFAToWP92kc9pc5vNKDavJD3pcQiB4iVoAC1e8AoMg25nYcSCaPk7YMVpfWwsXCEtgWjmK77agHkPw6IqGSTYahUrvOr8a5eV7KcT/zqk9p4kuDQtdFD4WOPWxzcEMSPhgj4TflxDLyR2AOVw93Gyk3dFN087ljah2ux/0M/wb2lou5ZMVVO1N5wbwc7d3wEMfoqn8kTDIGN1UEycn3r+R7vNCJ7KGlL79GdBUlTixN/TRBhRS00nv+0S5/z1rTKy4KyuVZyKYivNOaFnMff/PJgig==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3/9p6wbEWDCwo9Y6KDrD7h9hInV0wZe0NblDBGgw8cGjqKhct2N+cYrKjLBgxtV7i2gKjvUK4lv5LM45dlJMPQwHyUolhTSy53+m7h+VvjyeYACKw98EQOCv/bBoePK5XYhkX64bjpfPTWuY1LX6qnK9BPD4f1IZaoJSGkt3nmuoyCLPzoIgotEEP4zd6wHiFwcBAPzPnpziZVS6EMXBBFvZ/bjxTGl6+7RLNrkQb/q492XA6X5v2eHOg5y1OVkRCUKw2AHsI5aPbU1CMVd7rDnPKKpmTfh8+iSWxr1CAbLLfkBb0VSZkfA0IJ5Tss82yjVuNtFkXxSP9bRfmtFARWAl0oGrqXTc9a+QXt+wL/JbWAqmfk2B1xhzV1ZZ+83i+jRg1zThHLJ5uuznz6y8LKGypeuCVkcypG3rngWutkmpwx3p5WfGD4t/Tj4C5Igp
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:20.6193
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5943707-9cd6-42ae-1eca-08df56093237
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7343

After register loss, the A- or B-session status may already match the
saved role even though the role-switch overrides have been lost. The
session helpers then return early and dwc2_drd_resume() does not restore
the overrides.

Force the session helpers to restore the override bits and values on
resume, while keeping their existing checks for role-switch requests.

Fixes: 3ad02e0e5241 ("usb: dwc2: drd: restore role and overrides upon resume")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- New patch addressing a Sashiko review finding.
  Link: https://lore.kernel.org/all/sashiko-outbox-253906@kernel.org/
---
 drivers/usb/dwc2/drd.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
index bfbec02b3efd..63034f4301d4 100644
--- a/drivers/usb/dwc2/drd.c
+++ b/drivers/usb/dwc2/drd.c
@@ -48,13 +48,13 @@ static void dwc2_ovr_session_none(struct dwc2_hsotg *hsotg)
 	dwc2_writel(hsotg, gotgctl, GOTGCTL);
 }
 
-static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
+static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid, bool force)
 {
 	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
 
 	/* Check if A-Session is already in the right state */
-	if ((valid && (gotgctl & GOTGCTL_ASESVLD)) ||
-	    (!valid && !(gotgctl & GOTGCTL_ASESVLD)))
+	if (!force && ((valid && (gotgctl & GOTGCTL_ASESVLD)) ||
+		       (!valid && !(gotgctl & GOTGCTL_ASESVLD))))
 		return -EALREADY;
 
 	/* Always enable overrides to handle the resume case */
@@ -70,13 +70,13 @@ static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
 	return 0;
 }
 
-static int dwc2_ovr_bvalid(struct dwc2_hsotg *hsotg, bool valid)
+static int dwc2_ovr_bvalid(struct dwc2_hsotg *hsotg, bool valid, bool force)
 {
 	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
 
 	/* Check if B-Session is already in the right state */
-	if ((valid && (gotgctl & GOTGCTL_BSESVLD)) ||
-	    (!valid && !(gotgctl & GOTGCTL_BSESVLD)))
+	if (!force && ((valid && (gotgctl & GOTGCTL_BSESVLD)) ||
+		       (!valid && !(gotgctl & GOTGCTL_BSESVLD))))
 		return -EALREADY;
 
 	/* Always enable overrides to handle the resume case */
@@ -146,20 +146,20 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
 		dwc2_gadget_exit_clock_gating(hsotg, 0);
 
 	if (role == USB_ROLE_HOST) {
-		already = dwc2_ovr_avalid(hsotg, true);
+		already = dwc2_ovr_avalid(hsotg, true, false);
 	} else if (role == USB_ROLE_DEVICE) {
-		already = dwc2_ovr_bvalid(hsotg, true);
+		already = dwc2_ovr_bvalid(hsotg, true, false);
 		if (dwc2_is_device_enabled(hsotg)) {
 			/* This clear DCTL.SFTDISCON bit */
 			dwc2_hsotg_core_connect(hsotg);
 		}
 	} else {
 		if (dwc2_is_device_mode(hsotg)) {
-			if (!dwc2_ovr_bvalid(hsotg, false))
+			if (!dwc2_ovr_bvalid(hsotg, false, false))
 				/* This set DCTL.SFTDISCON bit */
 				dwc2_hsotg_core_disconnect(hsotg);
 		} else {
-			dwc2_ovr_avalid(hsotg, false);
+			dwc2_ovr_avalid(hsotg, false, false);
 		}
 	}
 
@@ -244,9 +244,9 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 
 		/* restore last role that may have been lost */
 		if (role == USB_ROLE_HOST)
-			dwc2_ovr_avalid(hsotg, true);
+			dwc2_ovr_avalid(hsotg, true, true);
 		else if (role == USB_ROLE_DEVICE)
-			dwc2_ovr_bvalid(hsotg, true);
+			dwc2_ovr_bvalid(hsotg, true, true);
 		else
 			dwc2_ovr_session_none(hsotg);
 

-- 
2.43.0

