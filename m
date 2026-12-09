Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830171;
	b=uQYIZQ1+F3uBfXTVi8p8vOZd6pTWs1EkxWirQ6XuJoB5yPZMHkTcaC/qnF/zVuhEIp2e
	 dcPO+B+D4hYV3gLsgYA1n+/tDWuM+eYtWOpCPbBOOgMGlohScSa/hQf9iwiaUsVVKS4CT
	 yPNyPqc4eRciaALueJofY8KuUGWZXSPVG+nqeuaY4nvByPa3CqyjQ3E/4fWDxXYIBrUsl
	 gBVfSwNUH19rDZdT2wKjaSPyhy8gHAP2wj71SoQ8mHUMBVFESf/UY4m3JO2lsW26iR2QQ
	 2vnGrxlILt2tc/Wslc5q9U//SoFPzVw8nmLHEU0ZdEZ9To7q0nXdMj8Eq6QLCwifHvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830171;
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
	bh=nbiknCb+UYELjhBqtWeQcMW4tvirIn1ojmCTuzpLHnE=;
	b=Ec+hZcMZGxNDkAMEeMy9NstyDzSPzzu0r2Gqm2W+qlx21R0sUHBZqMxByEHDaIza6stD
	 102dvNaGax3FKaMS7myAF6Xkkt2mMyrE29CjBKskAxmVTFtx3RdLGHfpVLjfX6zuSKNu9
	 XnmgXA3dVNnNCvxDTwHohf+8OZ3fO0uAn/vFLgby6GqPIgLmdHlD8Jy/vSvnON9sCgy/Y
	 rHw0hnDlnNMv6lFA6RsCJbEThBKL9Jkdky8Lib5Wt1GYfkIKBiUAtkMq9vcYpI0L3g9Cn
	 sVCOqRsFlHV9b6OnhRcPZ6om3xlQ0VQXPGC0eIR/gR5Sa6VG8iIDfRRRcDrZiw0hZYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eXySFZlz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012057.outbound.protection.outlook.com [52.101.66.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C4160A2605;
	Wed,  9 Dec 2026 15:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C4160A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eXySFZlz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlWTHCFoF7e8mraxWauZHp6x4BEBCMD6xFJ/yBsxHKfn3GWl3Uiza+mOwJdK9n9vP3WCIMpkunBrLkmkVBzIUmh6cWPwV18d4vfPpSH/gOCJb/NpDcxOsLrlANtHq5z8p+5xZXa2K5dp83OcZR90tWk0NsXw3jC+iffaLboPnuv1TPkzKeQUCnCFXgSuyORPY1hJhKQ/9nkJSJ33a9Y0Kvk0MBGl4ziSPCBYg/RawEVOCuLBCqG7Ifz8E7rqqdJh9mC7KUgBad1y5jNDvI1J2cS+u47WwTDRuPfXPbY/wEPRAHaqN/fMUg+buiydvxKlLdL+GPvCe5NaC+/+5Bodfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nbiknCb+UYELjhBqtWeQcMW4tvirIn1ojmCTuzpLHnE=;
 b=cRPSZYELg3Fm3vwVn6sFL6VtIwF9dhGn/SL1XBbgqmII+80VivkuEepRPOYKryKIE43VDDh1odKJdm49vMZ2XacMUbVuhX2Uhx38T9VapE9whe1cEV2fgft6dgZx71trC+/8dlGd4ihgaSmUr42zuUfc2he2qE3sb17DXjeqrEj0FhT/txJLcZcsLglsbVuAHRnk2Z7sIxU/Bn6dQXwqtalerehGhPfbBdKISZ7rAoMkWr/qidtYZzjwFMO2LzFbvp57eOEH3963qnWs4oDzs6Gg/eP3ESHhmbLLA8R9lGcX15/EcWV2mqzMZO+ZvJ/Y5CigBAzfXmg3+p+hamNGOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nbiknCb+UYELjhBqtWeQcMW4tvirIn1ojmCTuzpLHnE=;
 b=eXySFZlznRsqb5s5N8mc84uCWz3Q96xFx3HVglAntIbP1Bd0b0Xg4tE3yX84jdPnrT39nDy0wH3hDGkTceKtXyY7HuNS+cHtKjpmnOTq7ZBwVVvAHjaTEmwSykKxh6xQZ8GYSkFFyr15G+75uELz/LvlS7Y9mzuEqveF1Lrtn452gX/azV5A7cegHjh82bW0IhatGZIr/BTfOvo3Fm5M80jVnddXRmmiqny4mZnYqLu2Sa/6Xk9IKgGI0UEXu4A0u1JngpeKU4Adk4oT+prFBRXZxnGhmAvrxzfJL9Py/mnsxaMV4ZNSjNOZh5UYDjb3kIz32V5T1N97gc57cIlPZQ==
Received: from DUZPR01CA0259.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::7) by PAWPR10MB7720.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:364::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:23 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::5) by DUZPR01CA0259.outlook.office365.com
 (2603:10a6:10:4b9::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:40 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:16 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:03 +0100
Subject: [PATCH v8 08/14] usb: dwc2: fix resume with retained internal
 power-down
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-8-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|PAWPR10MB7720:EE_
X-MS-Office365-Filtering-Correlation-Id: 94afb213-484a-4993-1899-08df5609340f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|10067099003|261009223027099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	bRt80SylVRpRtHV/uVZN8ktEjUnEtZ4hSWDeGatsCZywDJg4AHajd2DJw9Y/4YiO2NcGsM2ygVk21QaCCVLJmWzPCijruE5hn++cH/p8OFNLAdQumsXARS1AIrUb2gmfiFrx8qDG5qSIQ8RlqhSp0ecemfvFUOg00QARq7uaUVyDOE2aZVErF2cEhjcoFHzArOAgOMS/061ukYuMoeopjtLlL8GjQKIlBIS4CmAnc/QnggSC25poFElvLoeX2/HgTxR1GuQl9O2Vkf+swAnMbWRZVGPjtQjKoTKBfeDr/Y4WTzko0o1Q0pURB91Byf7V4pmdqNsroifvDSPA6rnyJP5xCqVXRrvYR51tyqZDSUgfYh4w0pDLLEzBAk1zedbOdIE11U61jFQL4v1DyPNXu2qTBV1DNdxWmXIvS6EKq2bpDhw47SXOKjoQXy8wYX76orFYog1CuCbpOMXqB+6lmvX4eIWrUiRku0K3ulDv3U5ZK00qK0RAlZ4tdCu4d05uQgCTw3zH8ScxhmSv1ka2tMuEYn2Cq0bUV2dTAGNOaneybnDwqYsn3Gy5poRHIB6vJcXPwFHhoa6noQzd+1wAgE5oMaKnpK6bzgwBayvoii6L2ikCVndn8AFc3C71kiBC83oYpNVPnPwWMGc/Kh/p1DGkgnb6PuiQfQ3Tr3+h0EA=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xA6rnELqrJg7333IXKFNPUlellGrADaUFoWi2Z3VzTektpzdwDQBFhIzrEYQOiF/MN2GPUxkQG7lVu9a2GwJYOHKizJRvc4PwLSypS0RzafLcPComOxi04R0yrzMJCq2T0U5GQmlGrgvNzTKRFKq3NvsIDBMMeZyD3qiboDni4Cus6YI0eW2GNrXWSx3npSq4YUcFdyGgrhQh5VSoAfAryGHIdE7rpRngW4d6IuTl12v/s6Y/7RwlfrDmRjL7UXb/In4+ceI3trPKLUuVXqnzGjlAQZkxXt5IcVTTRBRsgub6nN4xRiRDQmNTGm9hXktbMb70fjbFDxcBULYV2yHyY3TW5q2isARGGD0BpFh+Ka3ReV1lcJah/35MfL8mvWHOWrZ/4pP8uuKdcSX/daG1eKRDy1P/2XrLSlWiqGmkI6SfV6gqlhwfj1IXKoJ3Rjn
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:23.6901
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94afb213-484a-4993-1899-08df5609340f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7720

The controller may remain in hibernation or partial power-down across
system suspend while the SoC power domain stays on. In that state,
GUSBCFG may not be readable or may read as zero, causing the TOUTCAL
canary check to misdetect register loss.

Check the power-down flags and hardware state before attempting
recovery. Leave retained power-down state to the normal USB resume
paths.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- New precursor addressing Sashiko's retained hibernation/PPD finding.
  https://lore.kernel.org/linux-usb/sashiko-outbox-253901@kernel.org/
---
 drivers/usb/dwc2/platform.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 1476dcdf259d..832fea9eb6e5 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -91,6 +91,18 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
+static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
+{
+	if (hsotg->hibernated &&
+	    (dwc2_readl(hsotg, GPWRDN) &
+	     (GPWRDN_PWRDNSWTCH | GPWRDN_PWRDNCLMP)))
+		return true;
+
+	return hsotg->in_ppd &&
+	       (dwc2_readl(hsotg, PCGCTL) &
+		(PCGCTL_RSTPDWNMODULE | PCGCTL_PWRCLMP));
+}
+
 static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 {
 	struct platform_device *pdev = to_platform_device(hsotg->dev);
@@ -743,6 +755,10 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	}
 	dwc2->phy_off_for_suspend = false;
 
+	/* Leave retained power-down state to the normal USB resume paths. */
+	if (dwc2_in_power_down(dwc2))
+		return 0;
+
 	/*
 	 * During suspend it's possible that the power domain for the
 	 * DWC2 controller is disabled and all register values get lost.

-- 
2.43.0

