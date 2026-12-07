Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640635;
	b=Ok5Aga3Xhgd8XPYlnhqEPdMh3rdQcODEFoJNM8m/ZuFFmEackjuybnlUvNzp3gB/bOXm
	 IC70f6VX93T2SGTu86MpQv7MOYTvVNi8ZNMlEX3D5BgXnP+cC/k9SSLT6rn1hoMZbXLDi
	 k6J7E27Sz8CCAPHEwo/vx4RW8Kv6ZAfUkbrcagwS1zHiIRyGh8N5wGdbIFyN9jXZLOnLY
	 E4amDqDiseb7RVnKs8DxNrz8WKYgD6BVkSvE98sfSKyFVyM/aTQ0c5weLCaT/oBQzcEsJ
	 lTwpP5B1f8XLPMuiswtNGompLTlM9VB5g3/7DxRPQveAUClHd2dkL4MbbzvBsKBDvIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640635;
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
	bh=NwQw/Qhm/3DyzCAZ0QUMsPWQJ75PNFDp/MNgGf8Z2C4=;
	b=CWxfnpKiOl5yC9JhL10McV79t8d+OhfEB79LU/TXiSOXlwE2eTO9wtP35gyqJfOwyAxo
	 YEG8eZWjOx52Pqf3f5SDWqqzMUvUR5KFqJBk6wi2oPyoLIq9I0Ya5wEmpgZ7rPaVYy0ot
	 Z4xA9nu2wqI4zzeqB72iDRYcWfiDI1RiTUs9wZhRYj0aUrfw6yS0GaqGSEWtCSIwCqohA
	 T8ZQ7M3sixxdA9ZsuuWI0C8ZdCjuyxbpS0qhuWFdnr8WYXxL6PArp3/IB5krfDiOjEcNi
	 bJP5V0/Ez/WngU7D3weN2eYx3JppSTu0+L2ya15AIC0BXJRMUhbbya+6miE8UIIngCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=U0wnbtZ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.63
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011063.outbound.protection.outlook.com [52.101.65.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5845606A31F;
	Mon,  7 Dec 2026 10:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5845606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=U0wnbtZ9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mVPbJxHuDKD8kkC/yCtFb+vQoGYinDF6KTiPcgEv2ERFdepkv/FVDpe5/TqcD5MoRC6FgcZZXtSmOgTeHCIoJWX0bSPxDih8W21PdzZGAsuoGvuFChgbTv/syTNStkV21BhY+RPtodiPkAra5YWT7bB7DGJBGxdpamPalnFXwD0uYVZbmHwXZR/dR8ggaA35X3ERQ9o0fQjA9jAT0BA99r0jV6iJPjnbnOLICS7OYOpMEwc/3ve7FLPGBHrQnNHqajUEF7afLi6656+Lpz2ooJjLuUzq6Ycy5v+5xubXK9GM/orG5pxc+XQ7XAzRgf1Iz/AoUivH9HEcq72WZw26rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NwQw/Qhm/3DyzCAZ0QUMsPWQJ75PNFDp/MNgGf8Z2C4=;
 b=Vjf/vre+LvPzWkvxZyLiemfcCVwUPxXSvUb1n/cs4IKL5ZWv40DyoQb7XxFuCAdDOdEQH/2KgypPPffgytaFsjfuZNQRZ7rDreIsdDuHfAJnCCooWE6nh6ZlJzI+eTVW7jA7l1LmNC97ZEyJg4PaCPNWgIma7OmcOhwSoMi5X8j9LvzENMhIar+Bl1dNgy/gMaf7HCctR22wKvP5df4LnsCkMaxchLM3a0YMjMRzI7xfLt0N9itkswomWmC5bepDw4vvHmqnGM0jC+IzaCrRAMYiRFmmvh2+S/FKHmhjLVKJ+1JP/laXMEJ2pvrcW5Spr/T5z5DBnB2H0TanKqE/Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NwQw/Qhm/3DyzCAZ0QUMsPWQJ75PNFDp/MNgGf8Z2C4=;
 b=U0wnbtZ9mppruV8I0+TbAXDOoXkG2ZnTBbZtHE+gXBeHpt8duBERFeFv5AKeQIZgLGHOcDEUA3+nkklhJKeOpSW+uuCFFAXLuHZGqBxnCRDvKhDuhXgiGMRGQfaVDm0YhB36vloHEDs/Fc0DI5aO8tid8yzyfP1WwTA0IwD29hTKvHWDaafpb78giRffQfdSoatm7sa+7NNiA97z1jzSUfOpYoWXTNBJ+8HGBC0GF+lPW4kRBcj4AL8J0Yqbplz4wzH/YJJ1xg0d61EcnCukALyydn57S5YCj3CxqQKjKZx73zQnpxmstkQxPmZp67ggN5lpVne9k3RKhb4kWvSvOA==
Received: from FR4P281CA0168.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::10)
 by GV4PR10MB9593.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:2ee::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:29 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::76) by FR4P281CA0168.outlook.office365.com
 (2603:10a6:d10:b7::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:28 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:37 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:10 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:07 +0100
Subject: [PATCH v7 04/12] usb: dwc2: fix a possible interrupt storm on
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-4-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|GV4PR10MB9593:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ffea81a-db69-4737-acbd-08df544fe867
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|1800799024|376014|5023799004|11063799006|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	2AvUFd/Fc6mmwfP2yBFfIIPe9pxIyu9eKo3garoxlSkNuc4nha0w6YETwS7xkH/tjK0hDrlzFoit1wbapSsfXG2Wv35hw1TuxR38YfdA0KwNhbQPw/nK9mBDcGOsQ8YkDJIaIYoZfkYCAB4zhQSlej/6/6NJcDXo8hCVoxtPQafSwv7+x81WPi1fI26Ilfq/a+rxwSG5PD9vPhcy8i2aRt9mRH85JphqxrU/oTxo0u/qpqvesvPM1KFPf8uYOwItzRts16eD4XLrxpw+VgXGBTsiw0rEwhSdHS56qlKTVmoMRdA5fS4EXEdALPzPkLf2rrouHeb/+8VTJd2p5ZJk0zUhL4o0z2Al7Zs7zJhFiRFaB9RSAABPBXVIDCl7kd4GSfDidkzJeBvIOVNTjUIk3AAdo77psPVzJ+iHzSKhguGR2BCzqTtbayogU2Y5vqj4OFt3FFNUSbEn0qTjiBvDvG25o//zWlQJ1DCKitxyT0EOiR5aiC7Rhn05PWgNSnAE8epl6mm9cNzsF2PjMB4wpsNPpQn+gWocv565miihMUmp5RZ1SKL0u2655svRC0bNSkErZSwbQm09a+hxQukkIxQhIznqGXjh0VDDpsvFtjxcDA5Eu2aWvFXAr1g5VYANhsZm04ETCtXEsDDpppKtSDzSw2ZVayrCQ9F+zoYFdhJANydT8GUCTCti/gLIAHzt4+HaFQB0QACq64A5yKYQPA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(1800799024)(376014)(5023799004)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nHDK+K/mr3oGneuOUiGwoFk5zGv4ArMW0imDlxd5OWi5Z7yPNSElK0TPw5QTW/M7FRBoz2m26p+v1/zl3VEsyARRP4PSrfdwhZH8++7Kiu6cRih3hRIXnHFQDmoh0uIn/nzKDlUWqMSRzJGyl7enVNqg14UWSjk3oqFFiF5F24Su/kEfVoMI4Wz7JLl/qnk24NxZtYHWA43Zt2YlhSzyd1XuVST7JZ9AnrH5fq6ovckNBa2sHPBXse+Z4PqRVOV5m6WNMKMSMQYOjUCxH8SV5qW6HTLC1HHHRm26m6yU8T4RbmSGuyYOm9NHEStkQABG2xlQYu7+1Rc6VipyqmBVynowa9H4+rTEAR6xKrOo7oS4VckCI2aAxgE7HFBadFsY9pbaGP87/ztrR7zYhKMOks40u3fRaG1o4hKbeHqEF7Y9OcKYy8WAKHuK5rSj8DKE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:28.7708
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ffea81a-db69-4737-acbd-08df544fe867
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR10MB9593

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

Fixes: ef5e0eec4764 ("usb: dwc2: Add clock gating exiting flow by system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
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
index 9565e6a52725..df9f6b963fb8 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -453,18 +453,25 @@ static void dwc2_handle_wakeup_detected_intr(struct dwc2_hsotg *hsotg)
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

