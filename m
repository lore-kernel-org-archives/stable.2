Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830163;
	b=PzBEeBTA6CaiA02vIoGdo4NtjUCALPLTMo6btXtXafuD7rZKimW3/zt0DGw+mcsuc1Hm
	 f6ayfAiAs9WWNi8KYkokcJJ5GcNS8ERv3MhHvRrN3muqmDjBaf+uJ99kbCByAWoCQlrzs
	 O/0jtbzoCcnRItWPLHWF7Aii8M8p63LtgjLhcGdjrTqlDgBiXJn32oJADjKN/zjs2DbXq
	 KC0UXuOl4i6wU/YE1xQjvbSLzq1Q78P21tuqUd6vWm+G7wuyDOskILvv5WAaDmu1/98kU
	 x2e99samLLL1+tDDAINs+GfpQZ14gH2PtDbWbTZuG7OF54jSS6PV6NQz9V5cGtGpEJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830163;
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
	bh=Bp4n7YmBmyRSnfrSYXU3v8v0n6vXXGhA9SeL8RAjiEg=;
	b=gWPNsAnaVz9l8j5WDMaUpWeWYwbD1ozVUpbjNvOVhRUFVy4UiGD2n9YqqrGdpofWG0xo
	 jXVmVxY/KjSzBwxFz+bQhC8nJhdWBSakfDLHjWeB46ZvEwPzwJzedUCriGC4zy1bt59c4
	 uEMdBtQLsfqAwVZvX3zI2IWwPDSrf2Zf+o01PMlweqdXEKo+0uYrJ31o341KSyj0jDFjs
	 QE1Gv2et6iA9OxqA0IOk9g+0xwiSVs84atH2HxmT3h7yVzYBOFnLRAn4u8nxvMYwCUpg1
	 SbC/tJYM7TX0s0omk/H30WzYOC+v+QjhVYgvP4BFTBLG/FIncVrueSbdAYhOrihcezw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LtczNXUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010032.outbound.protection.outlook.com [52.101.84.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF8606A680;
	Wed,  9 Dec 2026 15:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DF8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LtczNXUQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RNUJ9p5EGv9xZDwsTbMtm6lrvbr8p4VY9Df+raXJw/+Ca7N6g2pk5mz3sfI3NfyMCRrhDdLE6KNxFLnoY5MEBgbi1kxNRdrCKZUeBGz4kS+hRSk6f52BumU2vAGT6RAM8DbnMckf+Clgv35QzFyPmoVT87FQIbxBV48yO0aCBPEQ8+Lmbbzgmdl7IBGWGQaQHh9GwnZi+5ucDwJZGVdcrtj7cnmY/7dWtoOx/2zsNDlTAZDSCQamXnzZdLrYYeburM4jRvKlwacc5tlYCHm2V27IUspfAZaRHtUUgZU72v4wykEcIwOxcRwPHfNC5UHuNlD96PDUakpK3MyoQ7RcWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bp4n7YmBmyRSnfrSYXU3v8v0n6vXXGhA9SeL8RAjiEg=;
 b=KHNYR1lLgPuFA/lAshOlQqaRBb61jOth+5qesqBm9R2eWoRMgFS2ugqA2VNeO/ykUscntlYCW9yRWT5KfMPoPbIX2T9W1qFx659OJ10PdwgS77KiSjLbG/klpmbCNbMlZD7UAvNN0XCDL7Lo7i7saAldS0AnyaLQsTN5iK0h6xCiKVhtpwDNWx0wGrET1+LE+zN6k+WgGtDd+X00AUWpKoykAmgi8EP9Bi+Sj20s37K5h+0SqWymecZfMw7aSJod8/KlnHmtccKo5NVFOGX/4oGYekQT6WfZIig7dOpqhXOpKMnrp2mvK5yvqTW7uXObDh8F9p/UYLsvOqiHQS8xbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bp4n7YmBmyRSnfrSYXU3v8v0n6vXXGhA9SeL8RAjiEg=;
 b=LtczNXUQuOBtUqJCudN73XHdwXxHeI9U7ns1RdzOuVziX4CcCkyt7wlVHt2GODOnKnSh/+eXUVJyVXX3/OZHpeHyD85+aFedOZN/RFVTFAcccDIlSGPF8fyeH2peAb3y8GOqrLcQzHtWBok2fV2a8pR9Zq8S3GoigN+gzZycNzdLaWhodnrz74i7lvjENkyZNPH6fS634Aye0I0PKYYGbAxq/CiVp6SudAkjp5lUHpw8aOlP3pYrJ+P7ejlCgIyq1P02D6IDbeXWaobilg8C0j4qLN4cQifZ+1N3XxpkahM8RM4owJNRQLyxqoxuI132GVDDaybj+26CrFKCRTJ+WA==
Received: from AS9PR06CA0751.eurprd06.prod.outlook.com (2603:10a6:20b:484::6)
 by GV2PR10MB6382.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:be::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:19 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::39) by AS9PR06CA0751.outlook.office365.com
 (2603:10a6:20b:484::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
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
 2026 16:30:27 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:16 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:02 +0100
Subject: [PATCH v8 07/14] usb: dwc2: keep TOUTCAL canary valid after PHY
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-7-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|GV2PR10MB6382:EE_
X-MS-Office365-Filtering-Correlation-Id: 43212f36-4815-4609-70f0-08df5609314d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|7416014|36860700016|23010399003|11063799006|18002099003|56012099006|6133799003|22082099003|261022105027099003|261028144727099003|10067099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	DBf3+ByGeAbm27JE54Mh2XnbYb2KjW5aDyf1nPjxF1uH3HaVzO94oge6PIMsvPTKUiyHmqVQO9I/4K0LzCPX4mz/NLvyXCm0bB9rmde5kVk+oxNHOt8BAsXIOW66oavazK0mlXPs053y+4MhjOjgn+HpZL2blz7CL6uELu1lvSHWAQLP14TVyq8u0XRS6GRygBnWtwS6IpbZFgYvY8oC5HEvIMlqG6gUrNjysqmVqt/1FjNLA75kK9UQBttQG9YsNOccwWG10hrIkf7tFQO5B+DWu6wQDfpHj1M2/vW2BaX6lkh27FOaOioryXr13GXz8gR8+3YQd8UvXgRKPEAI5EY0HXqqyYhFFiIRqfnvHG8kEinvELrPEt1EOg1eMlMJktW9XTm/ozCUadO6qmQMX/3vSEtoLo9uMb18R4aFu7/53WAUF0yXcnzYytMbJZfWd73m9dDW/9IhuChge/f5yTDwhfRnWb8vEvimuwJ8IlzZZw8UPNrTOEpi7ZSKlxmgGGyVpJlDvEBrddBM0828AYYfAVnAXVcWaIFJqwgN1qkjL2N80xJgw2ABhKlLVaGEmgKKmKKz5W3y/+90Bkgm8SB+rEivfYu0Czs/gh6uqzizexXhfdGsj7vkvOOggWJdvOoiy2gZ7OBTVNDG5NW97Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(7416014)(36860700016)(23010399003)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261022105027099003)(261028144727099003)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nTx/5ISwKCIt8z0COkBqUdwrlcHDt0VxflMwK9jRYE27FeNFfY/9yPRXTXXz00Ydv6Ah+4I1GQcFcDeJTtVk44n5vrzCEOn8kRZPFwlmFxL/RScsICzuru1Fblfq/cHwu3+Q5XKQ5ACk4lKysdoxlKLsE+3kywUtU7tHFHX0grfmK3r+nqjMSX1Vs50eFFKu0BDFRcTPSyhRgEPwTiXCNXKEe65fEJNwXe+ShyA5PDqc0vRBZzmmIGcVHm0Bve95xrOgBC3o5mxjrW7rTEjAYKohOBAiEXY2ewzAL5bdwTFrfoDGV4Tn+TX5XgDgVPIdWljYivWWaJ6Tt7GQfA1PUdFdem+BpPdY2ZmIKdbEzB3O+EVJRgpll20z+T4POOiYp3NpIltblDhXNKs2dNTBA3ekIvsJXJUS6rZOKwPr3hsTS5Gn75P8KzQlpp7DX8Pw
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:19.0844
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 43212f36-4815-4609-70f0-08df5609314d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6382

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
index 8f58e36a494d..27de0886d928 100644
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

