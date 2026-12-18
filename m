Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591939;
	b=dnFzSrXR2o3ZgwiDRSYnYtd5Ew7li0o9B9BdgnV9la4tqj/e3hQnXcJZhpLF4aqDvfsk
	 4HIHmw/ltkxDrkfIjpz4nJB6wBaVgc4q/gdst9p5iHMss8kEqqcXBTtu8UM/niQUlufKy
	 XbwWgfIiVRxPZUrlXE9BY5djFZiQJssQFKvDtIMcpgL6ufO0rpHDrWzSC4MXn0YcJvQgb
	 BYwCV6QXctS7xw1nY4LjeL2kvFrs3jfK74/taONUzKMWc8mrRFoStSaTztNOm0xAkVxQL
	 J3v4KoaKLvdUE3w6lKr7Q/3y2O1zC0tSdUy9eGSFt0hP8tnZBfHSPlINq1iQdq4NXpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591939;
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
	bh=P9zh1rD3BUNvo9+Hzqg7ECFqcyUfgENTpiEQQ7bwaF0=;
	b=O86yGvR1FLf9DqFxNRfXcBQ5lJp4Sr/hF0c6VB1QnYo+6+vYlruzs1RaR9O3LIotXMmS
	 YMpoQX8na6VNORgpui0HQgWNxE67IFxuMgWwDCTSJSen1G7lLtlPxE067Qd9pavmK0ukW
	 xFJjmggz3QcpodhI13uStKqQSvJz+Z1sz/bsBQdEn4a3tAVWUa79OQwCRuOHAzeiNQTF0
	 tKzYpEtSAq/GNTIYWF0Z2JQQQDWzK1ylBg1PbaPiajhTf4zL+mMb47FZKUJASzfQrcMd4
	 EjxaA+dukAOKBskaB9TFDPnfC/fMVs3Eqra9mSOBWxX+BrfxmtRSKKdZs4oM6Ma8cKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bEqBLww1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.57
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011057.outbound.protection.outlook.com [40.107.130.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F5A606A6A8;
	Fri, 18 Dec 2026 11:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F5A606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bEqBLww1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wbZ/QdL9H8F+P15nzKlFf4RmImVLZ4X2727FJmVqboUvdmrtTF36px8XyfBO7IHxNEWgPgBQznZykKU+KVnidNQi4xZowTn873AyoMoYh77BdNziFedNizt5E3K5DF1G3nCzARC2VzQfZr4Nvrpz/QcUkM+vwsC69sl/DMTiUgEmKR4shKGt8ofDWYMt0ZADfS2L2PHabbHGOCtiLOwkro25exYJB1Hrpyg/fQNnfJ4PmBwCuZhlsXiQnCfgtlDdOwvQz2r53qDtZVYXdT3O2P/e1jsxJuAVBk8/uaJx0RVU0EINYsJFTSNbOcTAG/s2EcSoJYERK5MNWnxsSkLjZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9zh1rD3BUNvo9+Hzqg7ECFqcyUfgENTpiEQQ7bwaF0=;
 b=pMxVYwsQ2K6N+u7jgglQPjoK2Xqd20AysCK54UN8myQE0oWKfXwz3TlE02ESOHpLqK+hNW9fmI16rc2n/AQw++SdUUlWxyRH3f9+ulLThhrjK54Af2hY03warmJZQDzOurkO4w3l366cXF29L+ULc5gaXLHjOR/3LuZuu2rsGairBlh/2nyWibLpIg43eglG3uvXO6jeE4e+d5zIL7zLKwLAAIOqGipNdOkuzAbFCtE+2GamqAEBurn3kUo95atzw3v2jVzkSFRsrL8rzs1MriEXclNBbPbfPA9zxK+PdD87KB5jl06QGcJFB7Xj6/y/MFsnePWePHYy8dk/keVXRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9zh1rD3BUNvo9+Hzqg7ECFqcyUfgENTpiEQQ7bwaF0=;
 b=bEqBLww1OgEFisRhrnHZqI9sX9QR3cPOWIx2aheazFCqoIZJiG+iLHc+P8R0pdw7LGYWoNJb7sqZwVzNAC2ls5qGDjoTooKFnraCsCDno2ciCTEmTKgKu52l4lIJhvI6f8gjA1KeqP3ZQEfJCqbdXq453DXAXZL9jwLyI/CHOdHhCVNdawr3ZgTvohJX044vbNeyUYQJo0QilxD3lpx/htuhYLjNkFscQipccfozG+ISWF7E2Ka2QtqeSKiTXb61BZmMQ8I7FvNSbWiXdv/nnyRuwqEGM5TAEsmAZYT2HCuaLzzXVIzo+JCLbOvYNHTxkZ5lOdsd7DMX1+OUklJ14A==
Received: from AS4P189CA0029.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::20)
 by AMBPR10MB636306.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:788::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Fri, 18 Dec
 2026 11:05:33 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5db:cafe::44) by AS4P189CA0029.outlook.office365.com
 (2603:10a6:20b:5db::20) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:52 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:27 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:22 +0100
Subject: [PATCH v9 07/14] usb: dwc2: keep TOUTCAL canary valid after PHY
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-7-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F7:EE_|AMBPR10MB636306:EE_
X-MS-Office365-Filtering-Correlation-Id: 86a3054b-03c7-4b72-d53d-08df5cf6d5dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|13003099007|22082099003|18002099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8IbWHe4IznJud2LqQH21dJh996knhNoKYWo/Qb2k60CIFyFyKCAQ/hGA7qiQVbmr2MmpEtlW9PIH61eImhCRJMn13F7+13OoCGZV0AG2ZjVJg2xAVbaYErNZ4EH+guoffWj8EveHxS4jGP0ry9yaO9eELHUW1KzlRdueYWqfVmvEuMaYE7mG70eexlVwYmAedPuRdnlnM6wDDcKgaKxggwhki5+/A5AGKlX22yyS0WwHUWTJ2W4iwX97s8vnUH0O5UIbeqKNsokeWiFslivOkY5rEmp8bg7bofQjn6kw1cVRWuCvfurI+0I5tMhpBDKNp9oKraB5Rtf+D32BSsmCmS2TIRu3Acx53yg01JTfTYqRaf2ABxsGrWCjNrECWb64m2aWPCDAgGTsc1mLEqiSwstynTC3ph61tcwlGaeQuLVM318qtPf0aThFDzup464xYIPrWBuIbFsvY73a7OjjGYQvRyMasF+wxw22p3bYqLOUwZ47l0u64+BsiqWyp7VerbXf7Mm/ij3El46yn6NM1ROPsEdLUIdH5vGLaod0vg1E7O5QdUbTo4CoNzqiz1Z690Tb3F2aZ4fnFKiyVgL9SHo7CVz1LdThktASikPXiwwIa8VnJQ7Czm8/fNJ7S44E18GNj9CWnhiZykoaUZEWHA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(13003099007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fGA+xtl1C9SGwo3Cl3jJYeUfPWawGjS7rwrCGwVlhWh/ziHuRWbeIIaZonft1iPd6SQaVVLZtkpp+gERvx4LnkiOY9NmVNaHa9cSQOeAbMjcavkM/rEZ8qjaCDmlPhlBKW7PhpNqYLSxVXuWtahPdVRcHf1AeWLu9uMGc8NHW0l00BGolIyX2vP9pxehG5MHBp7t8qWRadLtTjXRBLSjv5Zwe/nxlwwyGuzVI9dTYmEU2y7yUa6tLMrOP9jXxqt02wdWUSXCY1ZbNTL/OxtNg2wgnZ+QUTocBAHL4IAUzNp2VhA6mFfnMPzBX3x/1Hl9HdPaq3WpTda52I6OAmXPdMZW+1QKy0g9RMbYhbL2ZNgbX02yfGYFp876Zky1j2aOm+XAEEiWlQQMh0QH6xCw/H+rk1iIPVr7LSp9dnqaP52hecn0EqCBoHUtGwc+Tus5
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:32.8332
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86a3054b-03c7-4b72-d53d-08df5cf6d5dc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB636306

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
index 91959346304f..b7cb97147006 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3466,6 +3466,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 		}
 	}
 
+	dwc2_phy_init(hsotg, true);
+
 	/*
 	 * we must now enable ep0 ready for host detection and then
 	 * set configuration.
@@ -3489,8 +3491,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 		usbcfg |= GUSBCFG_SRPCAP;
 	dwc2_writel(hsotg, usbcfg, GUSBCFG);
 
-	dwc2_phy_init(hsotg, true);
-
 	if (!is_usb_reset) {
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 		if (hsotg->params.eusb2_disc)
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index d3cf4023d978..32e2cc38d9ca 100644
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

