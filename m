Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640640;
	b=YhlOMUy2N2Kl10KWME0NedtuYzxR8QLJW0Dpi0ypDh/UgRtn9/KsI6GVKKjjxlPQbs5/
	 eRZXAQpJMGhJXGpVb1zpvacsGNTMC6g70vhqcRUY1cp00CkLOKERM8viTthWAsj7m6Nqs
	 eGFUAMYRaCC+jxhwF80B7mu6tpj6/rFs+fwQO4I+EhTShmkBF0jt/ofuZNAuG1Rc2urgp
	 MuCzX4Ekls9A/2l59QsqnDA51584ax9q1RsHIM5nY+BPsP9XP05klEcGbzMg5uUOKoEYM
	 dwOoefOUS99Id6u6Dmr/L/r35JiTiOIbm/W+YCaQ0Pj/8kfgeJy+FLKNzlPO88zFMQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640640;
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
	bh=Yx5hCw2NcwNID45wjSgGXFdAwadIyQRkBzZRrAo++pE=;
	b=n6JGmpaIfirKVadeHdPqiWWUMO/PxFW6e/XBe+Oq4OW0MtPBmxgxk4fkPNhzQwxoLQzL
	 u6SKD1e/5OE0ckOVVx4tyV/dTTeydNOKczafxmREPbDNHi10h8Uu1E6rfkq65/bJg7V/F
	 mgcCGiftKO7A+u218FalFKPYiKdivmUrWsx125+LOAlVHtXd9lR58l1PWyKLymgVJ0nwh
	 sLE0lWV29IjP+iSEhoiFSv+cM+TnL7iGrFKXOizbTUpMM2lU7Naak3TwsBoXmRdbvh2sI
	 CBXxTmKx4RazESgHq5VkgwtCVUeLDLIM2p6tqpkUmHgBjr/7QeaZOv5vuugRtox6XiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=g3sPISci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.17
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013017.outbound.protection.outlook.com [52.101.72.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF1A606A334;
	Mon,  7 Dec 2026 10:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF1A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=g3sPISci
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hiYDPBnReDjWzzA+ogwVIt5gUk9p88zP6CRWJB/6JKzN9mI944aCUVFXEwlVnrbWxI4umzNx594tD3n6Ndj+69YxGJ2hsFI5eeJTbRJSCuUkvuJX7/+DPo1XojohtwpIHJfzg2ozM0RtJwiEjJMkS6yFfwNs+oQJADCwmlFPjbSul8fn+djS9xTgTAJJCcqPTsp3XfQuRElTx9ZmlzVm0Tx0FfqK21KLQrDLriUITS2jBq7RgX74wa1YutsOsfTrM7r2hBDBZmaDJxeT+lODN2oNLIkxFLMohMJ3Ou2CCtPPtxALKGs2YeNNLu5aNxpRW/88CgKUgw8qsBrJ5FJ28Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yx5hCw2NcwNID45wjSgGXFdAwadIyQRkBzZRrAo++pE=;
 b=EzysOsZ5rZ7OuDslkhn0p/6mc6GwemFLdczA4M/GICkvVtyffJTFfS+XiGkchdunLQ6vdhlAWNwnJLOH4iauZuFKhyw6nXDSsoOxHekV6179Oc7AKeQ6lT2MjLrgzPvOXQF8GiobwfGF1XBd4tnGaXF/yfzcW4SySe9UOvpXePfInV6jfHOCgYDtfjlGiI5AhLSu3jTIWJ0tmsW0FFhf5wvDhoSwVUFo/yBrKwyaG7p9L8N5FhHjSCUx+/22R2BFWIBklTEGBRAMopk8fi0lX40KXKf6BJCmEnVD5Hh8Mf1Y4v7K964iukt0KakPat2kK+tMzrbfrCGhIYsIbpU0/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yx5hCw2NcwNID45wjSgGXFdAwadIyQRkBzZRrAo++pE=;
 b=g3sPISciEHBSi+fzpMCGQRh3N3qqg8qjpsIXGMLMahbNEBxXnGhTrooIcPqzG4zvFW/YPx4eamwiAMXUHlbIQw4UvI3x+OiGEmJI0x7+o593Y29eV+Mkxrg0NvXCUOlsNTZUAuDSUiXMfSArTfpjinWOk+/8p0ugDMbvfJReVA4kgWtRrmPx3O+kgwgLO4pOfHcmEVtN0Ltx+7fcGmXhmG4cTOSCRi5D1VRYZX2hv3Nh5HXWA6NT9ZW6uG1bG3HLG/5Kf+QecAVb5UNLG8cpwa16w+2fesfJoCiLusFUbsZARTWez9UPae0N9mWP0hKQLTKA4Z8g5DwiJa+ChRUkSg==
Received: from FR4P281CA0166.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::17)
 by AS4PR10MB5246.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b5::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:36 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::53) by FR4P281CA0166.outlook.office365.com
 (2603:10a6:d10:b7::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:36 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:38 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:15 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:13 +0100
Subject: [PATCH v7 10/12] usb: dwc2: restore peripheral mode on low-level
 enable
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-10-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|AS4PR10MB5246:EE_
X-MS-Office365-Filtering-Correlation-Id: a4ad4f06-8e32-49bd-bd24-08df544fecf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|7416014|376014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	wXaHlKCZ4Qptiq4lbA/fSFEa3vM62VGexYpCBjK+SVkDVTNT1QPW/Iplye+k7+99ApUB58ea14IpIoK9d2w4TloJHDwh5FLdrwiB2P62zcwLbxvsqo5RAYw52Wg6Wr0JZFMbE2KmD344gh6XBTKDNJAfPpwsd4edqZRKfUwYAxk75SeQ8DfzWEzD1PK4MNhOQwT1MqMIo/b178N1diZfuCJ0KyX5ldnXI+hAi83ZubE2KBG3XrA/iCCcpBJWR9Sq4qdq/1xJRziYkferZwJdqlo+qHTXqNlW35d2WK13r4VI2sofpEt1zU1eYAOBClLknTncg1F2Brq1RUjRX7AqaWBfxEOM4eESbFUTGOyZDUtPAqt9HNL+3JHRViCofcwrvND7WIWLNbKeaPgeeFumpgANdHyI/Pg3X2EOsQn9GZG1r3npHvGqy8A/lvy6AJZpufuzEQfbebAtC2ZL9w8LEYuGAvyflohzB7ETvf8svta9J7WbSwU/A/en0gX/XpTEUrSRShKAfJMceTHh1hG1nSEPww9XRTe5VLau8bsGXCx6Iyj+AF2eqqHQz6HiMDK/mehzbaop3WrBl3bISfGGAaXcWfHGet/0U8i33tfUJTJ7ynWziBP1+k9z2OPaxEWARbqkeZ5gt+WQA2cLz0YHog==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	22W70VsUKjfyiLyWTF/xR99/snA6dtURCjXEhzlbZPu5uhGniDf5QQ9h/m5/dcpA6Ltux5MaYBpvnc9xDsbRq4+FmQt+87qy7dwSi5vlrnMDY9BGVL67g8t1eYHzqzUl9qXe+nk/lvl9G65O7aWvWw1C9MwpUIZFynhvX5ZEIro9OHl1YqV1WqKrXCLJLA8D6V+7+h3d0qAKfRqpkN9YHQPomlaAjYCQMWcN0rYjfOS4Kn5jh2SvyxviI68yiJGx4Cr3aEUC10F8VTh+AAKjMiTcEhK8vZq0HYxIIvS3vhaXzGjj9ihc4yXw49LWdrNrBtbCs1bsGNwpKQvDzpgmHKlK8ft+QOMItmrqRW5vuzs+MLEWG+GDMTs0DkCjenFMYfPRcBqp4ufVgqaIvK4pO50l7WWqD2W0N4gP2rXXcVj3OVQXicQ1PzDaa9JjEuV3
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:36.4340
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4ad4f06-8e32-49bd-bd24-08df544fecf7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5246

In fixed peripheral mode, the gadget code manages the low-level hardware
on its own: it is disabled after probe, and enabled again when a gadget
driver binds. While it is disabled, dwc2_suspend() and dwc2_resume() return
early since ll_hw_enabled is false. If the DWC2 registers are lost during
system suspend, nothing restores the mode selection when the gadget driver
binds later:

- FORCEDEVMODE is not set, so the core may not come up in device mode.
- With a usb-role-switch, the session overrides set by dwc2_drd_resume()
  are not restored either.

Restore them at the end of __dwc2_lowlevel_hw_enable() when dr_mode is
peripheral: call dwc2_drd_resume() if a role switch is registered, or
dwc2_force_dr_mode() otherwise. The dr_mode check leaves the probe-time
enable unchanged, as dr_mode is parsed later and the role switch isn't
registered yet.

As this is now done on low-level enable, skip the peripheral case in
dwc2_resume(). Other modes still restore the forced mode or the role switch
session there. Factor the shared mode and session restoration into
dwc2_resume_mode().

Fixes: 2b94b054ac49 ("usb: dwc2: fix hang during suspend if set as peripheral")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-usb/sashiko-outbox-219235@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v7:
- Factor dwc2_resume_mode() here for platform resume and low-level
  hardware enable.

Changes in v6:
- Also restore the role switch session overrides with dwc2_drd_resume()
  when a usb-role-switch is registered in peripheral mode. Issue raised
  by Sashiko.

Changes in v5:
- New separate patch added since issue raised by Sashiko on next patch
  pre-exists, e.g. missing forced mode restore in peripheral-only mode.
---
 drivers/usb/dwc2/platform.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 425d801a95e6..77aa74cab644 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -91,6 +91,15 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
+static void dwc2_resume_mode(struct dwc2_hsotg *hsotg)
+{
+	if (!hsotg->role_sw)
+		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
+		dwc2_force_dr_mode(hsotg);
+	else
+		dwc2_drd_resume(hsotg);
+}
+
 static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 {
 	struct platform_device *pdev = to_platform_device(hsotg->dev);
@@ -129,6 +138,15 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 	if (ret)
 		goto err_dis_clk;
 
+	if (hsotg->dr_mode == USB_DR_MODE_PERIPHERAL) {
+		/*
+		 * Gadget code manages low-level hardware on its own. Restore
+		 * the mode and role switch session after register loss while
+		 * it was disabled.
+		 */
+		dwc2_resume_mode(hsotg);
+	}
+
 	return 0;
 
 err_dis_clk:
@@ -744,12 +762,8 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		spin_unlock_irqrestore(&dwc2->lock, flags);
 	}
 
-	if (!dwc2->role_sw) {
-		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
-		dwc2_force_dr_mode(dwc2);
-	} else {
-		dwc2_drd_resume(dwc2);
-	}
+	if (dwc2->dr_mode != USB_DR_MODE_PERIPHERAL)
+		dwc2_resume_mode(dwc2);
 
 	/*
 	 * During suspend it's possible that the power domain for the

-- 
2.43.0

