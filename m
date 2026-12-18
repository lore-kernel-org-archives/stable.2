Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591931;
	b=GD0a3EXsqp6r0vIWFe1IcP9YT75n8T/QupPaN61roOPHDkOBgfKtfFh/ydRuIliASV1p
	 hwpqqVUoztXA1ZVaCTOwf6MJccaBHsPzLVbsXlGhPA+kVejS3RQE3t5NGloTrQlxAZhGU
	 kK/8kSrIHLS/4xZVTjQg3yy/Erz9ayifBtLdRMVUkXugy+Hjt/geK9r4vxW2ZZUyuLq39
	 zgsjb3At7o+WOfFfzEpz1LBCgKtenbagN7IDhak0gwFhZVFKCDBSgIbGPkcE52V9uoSG/
	 GEpyG67KJYxV6KCD0ZdLE7MmqAlR0+DDk5T96OYFLSz7jjCiL5lvewOrQDSUTYFK7Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591931;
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
	bh=0Rc9aQG3xSYUm1/wf/gzMPpoo1P7c99ursp+ujL/lw8=;
	b=B9OKkyg/93ue66NOyVKIx6+EvbtqO1zw+Pcf0CFT4tKew3ayNzRx507R8/LpPcotPIWi
	 ExMO7MmFLvj57nfycbEOQPbDBE5wGPg2rI44loXKPW599Y7Mq/rkGT7a+Kh74p+3bd4C7
	 qD4nGB9S7jw67SDgyXbSMK0JyrK1xCKzOqPNGf+BDCIOzmoaAmcxQOuhrHHcU0ER0YtYR
	 Ix6OjJentGJS9aW1k51B8eQwS2WDFPHU8+ydBuspy9/nQ+BcTsadcMB2bXxR2nb2zqZRR
	 BwToIAHBg641VzNSGRrblCQCB++w6oQ1X/5zj8If3KxjMTbfYQTt3Qu357Xyip1FcWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gfl2HrV7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.65
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011065.outbound.protection.outlook.com [40.107.130.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95596606A32E;
	Fri, 18 Dec 2026 11:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95596606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gfl2HrV7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VD0m23Zy9PU4EUj9tUzdh0jWsnsrKgOUtImoGtGpAaKbMNieabAljDACWONqgWLBx2O1YunD52JlZDLhXrTAvEs6ThIflu3ivGvzvJhrhFzenbobQOZMs6Gy5fjUbCAvl33ROAR1vr852H1ByqdlL2Liy7Df7JCEEBltp+sfffkfER0mrvL2qMjZzq9u5FKSwgGlX38a5SSsd1a5VX0ZimZhdmyTI8oRcEUXs7vRQG6s6LeXT6LIdqTZ+ZTeXbo/HEZXlKM+JEnminGbMnlpaS2yh9KygCbknMwnHrnvW8ZT8E5fa1i9j7y5XDBCrcu+JMjNzjvEZ9Kct9Jcbqbl7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Rc9aQG3xSYUm1/wf/gzMPpoo1P7c99ursp+ujL/lw8=;
 b=mq8i+p66vR6XOQAzgEIXkYztGD/3HZ98in65QRcaVNTNUi9k7EreK5Pepwwtds0juUIWGlSLdJDwxJD4QYUBRaLhwTQOZ9Gc7tpPkACR8pv09PB1uvaHAlc1KlYhPMW08AidIllgnAazKXWxTASi8wLFShEaGMkjArXslEbNt4o5vK10dQZnbsN7oWfTm5pAaIjnwnRt7N5dCR7/vNZTtj3AS4g45J2dhWxehfF1vagoKGNXMg03r/UijJ1KP+HZWw8FGWNtl4lUFoaoIk0tats2Y28G5ZE2NiKqqWEnKxzRXkhV9BKQ1+aPS1UkOHgsXWXEfYdv2PJSJpiOLjEbAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Rc9aQG3xSYUm1/wf/gzMPpoo1P7c99ursp+ujL/lw8=;
 b=gfl2HrV7SNIMSBXEO7oL7Svc3PA5jI560pRp5/hBrAKm4d7awUtxf9p1EplT3yR2mKjVBKUaoMZafSHSpxaBoWB77rFjB+M+8guHjAY7qnvR9RQ5I62xcyToOeqOfdoNaiLsQ9heDpjI6OuhX+xUTfDqUjCd4ikAPJf9FB3WiLal6v9CnKFRaMnLGdI+i43KkbXO7eDNISK73hsi9IaVAQLHlu08R5dOXDYRPY+A4mt/QRNoLdXtIznuWITyLaJNY+RlYGMngPZb131SnR8cZ0KaXMK9xe/Y0vTobOik44G9+lO61Epf3P40Rfes/YWvDqvl8u77mLzdTeEGlIIOnw==
Received: from AS4PR09CA0024.eurprd09.prod.outlook.com (2603:10a6:20b:5d4::12)
 by DB4PR10MB6238.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:382::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:05:26 +0000
Received: from AMS1EPF00000093.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d4:cafe::63) by AS4PR09CA0024.outlook.office365.com
 (2603:10a6:20b:5d4::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000093.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:26 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:01 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:25 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:19 +0100
Subject: [PATCH v9 04/14] usb: dwc2: fix a possible interrupt storm in hcd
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-4-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000093:EE_|DB4PR10MB6238:EE_
X-MS-Office365-Filtering-Correlation-Id: 9596602b-2676-467a-126a-08df5cf6d1da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|82310400026|23010399003|376014|1800799024|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Xqc0/YPHE441PtCqTDxUQOQgIRqAfychDFJuzIzvoLXYinHVwV7YdiAXPu937/ZwXKECIuWHZ6ODy/00ycbBq1s+IVi48AXwceWSmAyJVtevIAhnWmuT8Mqo7RGT+PLJ7X9dB2uD23CTQv6A2Vdj9VPepHYBBAyBNpTo8mDN4KPwR14TWaA0RxIocVMJa4ZaTF4Xy9Clxw6G3yeMedtgTZh5wMH0PzdUUlTwpchWMZ9lWZsh9MrpwwXyjYsKffgamUzmcfAmQncHnAVkonDGiXhiGR1gDcpuvW8P1xQTgcT4nc5wWS4V733KXBJ7dPJMRx6GJgoqFDjkc4mjHpKg6q4IkqG+Du7Dt6e6WNNHehKhom0hZJCddBNB56uLYdS5IsHTIOip0LiUcqkUJhaXmkodj+ohox1maCeo5rD++t3spoRnuS/+tj/IwqEc0zYylqpYWzusZWDoZJTooCGthscZXXwP9lawojl4wRLit//Bv6yWygAUn79RjfwLHqiTNWfhKbMW4iJYNXwSMK8aDJcbarZFxFlErTly6DZHD9ZI/BsXRmJHLEFLIqCpQZ7z3U+vzKLEw9E8S+f+zu9RR5LWclKa17z60JuPNdXPShh3iontxobC0NiXMJWzqroAHlEdOGbYPK3YRqmATteXVh9TViazZ52TnOMolXHRwhNbTeMUCDSX77bFpoflJzwOAE9poCqaViTMe4hmRgAsRg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(82310400026)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uH0M9vJB27SUhqiOJg93njrDiuWBVzoJ6Updy7S3zmKFYNC49FTiFGNTK4S+mYTBKT1Ig3egpz9vK/FjPsUYxagWnZQvnEhFlEEsFlpugaVqFaORDePgUYGvMSMqLwIeCRMFM482WqXaagJ9nE0zufFIR+QnJG12vrKn3uwg9MB2kImc2IJaZbzCNjGX6P53QfW+SoARTpp/AvCLQcQbmBjrcyOdK/q5A58u52pDkl48/xZ8icYQS7iJjojLqCinU6jPMoejUqEEv1eAw19PW8u/8i2Zwu15fxHyu/9sQt4xnTd7uEq2HLzS9rBWIsznkuD/S0Dt/c2/oX2cA1QWzbwt3fDCLgRwWDq1iDno8Pu/GuzMadqBGSXqNuTnppPIxPFgn+4w1Jr4InU7t6AAcktddM3Tz+u0lzrQQVpWpnvBlEB8yBcVUy9RsZIcyyBK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:26.1426
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9596602b-2676-467a-126a-08df5cf6d1da
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000093.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6238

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
index 9c30f1462083..d3cf4023d978 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4507,8 +4507,6 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 		 * the global interrupts are disabled.
 		 */
 		dwc2_core_init(hsotg, false);
-		dwc2_enable_global_interrupts(hsotg);
-		dwc2_hcd_reinit(hsotg);
 		spin_lock_irqsave(&hsotg->lock, flags);
 
 		/*
@@ -4516,6 +4514,8 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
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

