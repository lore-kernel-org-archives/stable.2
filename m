Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830170;
	b=17YD+jj5eX46gP+HSy+/GOwDwAOxtr9EQ9HspTiCQWNlgBtY5OOOJCBsqNCNGpApYVl7
	 xI+G7Y/kSE0d+uQKvgPOx4F4NGAPV4QMTTw6wPsKdIPTSNU3HBlujt32pzgv5Bz1HcDjl
	 /SlyWeesOKnYzxmowR+2GXMXM6raHoltIz1ls7qrI+HU54eCyBUrYWKWii/zA5UGJCAzT
	 Yo5TnMAGQh3EnJEcTpxlz7xoZozcN5TjCPhZzC+OwNefKqH/WFANsaEaXUFEEUWgA14rL
	 SnqvmGCuPkwpwkS+MhYBx1SgyIrnQlcvxPELn+sKXcL7QzTq/I5lz2uYSrgPsfMLm7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830170;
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
	bh=zIGnNsd5YgpyxJaCf4d0Kcb0ga0Nn5oNgpBZjrxOAP0=;
	b=Q8aA8JCC/Gy2ipxx9FAJQoQyx2r8CDGXOl3DP84b2PBQgfuHUajO+yFj31l0af/sFvb4
	 hk5DTczEzzRIq45ZBE5UR3ziPAdGFdk10cOVa374KFBuZa/rv0vL0UinsfKL9PrVlwXlu
	 r0/Cuj+300aY2YHlMgypsi1gm30nDMBWADaMfd9vl3P8L7/tDO5moH2HP0o5lbdX7IISZ
	 1cSXC/j6TXdaLenZb3SEZlP/GamcI6Y+2K4DRSuCJCW6fMEWHGhs66cJAm3rUH8U0n1m5
	 u7mKyJ3WBerCLHA6zue6amCg3bnANaX4mXPxd7+TZqtgu9JQbTM+x/2dv+1qsMZSSDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HYpyCFDJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011007.outbound.protection.outlook.com [52.101.65.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F1C606A6B0;
	Wed,  9 Dec 2026 15:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F1C606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HYpyCFDJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H9n4sFmEjgwQ6ciw5JBK08S6HM5HL0lW0ovuxBECil1wLG2y+HhQKeIkVlhHOgxF9xq4C83xneIUkh0FfJzLIvhKWPf9OH7hRDxk5LAJXbQV+mdN+LMSAFvLm8JgeGRwLB5mD8LHKN9bLRpCXooe8CMsfAI7pTaQmdUmArwShZlFiCvrKm+taeguHtMMnRi0VWDMceZ6NMmnK5fEPEGYe/tTiSSl+rFPNaSF5aaQSci0Z5oBxCIloMU2hdcjhyueuz55yzYx2s1dpAfY4hmXkjF+l5NkMOpBdwqfU8qfgw3+3qdx4G6TmxSqPXZOO8G4wu+wbZQvAHzmHJsI8zs4GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zIGnNsd5YgpyxJaCf4d0Kcb0ga0Nn5oNgpBZjrxOAP0=;
 b=JjiCMd48qjwhxjKin7DTmNxUacVo47WYoQY0xyQBn9w4mAm0vyc4COSrIDHs1MHSLnGpi8Qg+e4I8CMqb0KWvACNeWxcCkfMWp/HgsK7lmF9nHKKvEa7dF/4CzREd3ajakR2CJx3YcjSDcXz93bxRYe8nNtouWEWDXOwO2SE8kgRuXGD1l5IuFt5hpG7YulgE+JMMOAGNpSuTXK5hYOFKElGDXGYix56M2bih5GVYVK3WS3ZpwM3LJ3LJqdQBtNbeL/dRB39b1jYuYcuwAet2NzoAUmbAAietHxVLAciKLm4BzsKThBPq7RHgbc3tiBJ4NyWqTFqPioM/tbJ1T4J5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zIGnNsd5YgpyxJaCf4d0Kcb0ga0Nn5oNgpBZjrxOAP0=;
 b=HYpyCFDJixYpx/P6txHtxeYFHbEFiky659vPnJ2XB5ZZqSjw6/Cw7loK97ORfBSGS0YkiDkn7RA5ov59N5VDmUusZiWmqIXZI/GhpkYpIHrygf2HZjTybOCdxFuEBQ7M7LwWV5xn28jAL7fgxJ2T7wO0dpj/DlUwZLFNneBKVqwc6Bp3Xk/pZ1GZPmCraAMiztaVWAII1b8c89L3QTRYmbpSiEWQCdieuEKQsnonAUoL0axqF/IFw8yQxecdyNO5iED+6ckQC8JeSQc2ThUew+EH+cugBvzNyCjhe/FI1Z2jkJ8pEebVEzGVBf3COUkn52ttmHJDj9HjfQ2SQkECdA==
Received: from DUZPR01CA0275.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::6) by AM0PR10MB3636.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:15a::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:24 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::53) by DUZPR01CA0275.outlook.office365.com
 (2603:10a6:10:4b9::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:43 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:19 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:07 +0100
Subject: [PATCH v8 12/14] usb: dwc2: restore peripheral mode on low-level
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-12-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|AM0PR10MB3636:EE_
X-MS-Office365-Filtering-Correlation-Id: 24ababda-5aaa-415b-2eb1-08df560934a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18092099006|18002099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261102123227099003|56012099006|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	veeQUKzzO+Bj937I+c3RVfQxQQLkIsVrVDcujoL9HLk06x/NLTebe+YeocmE97rudF1n5rOiGnfeRVpUlao4IUie0sRAkHIqf470qgh31rt4c0akBk2aHRXYwKEgYYdCNk1JJh1+O/Zrgmmh15Jo5STq0tWJqPQn1Pn4NXVjKQOoLIeKo/kZ+jMxPHf8bBrBl/11TWK8e3sdOychHHqUvAFDBBkflU8tHeoc89Mbf3YmJroCqGcodLKTJjyiOkXb84dvyXxQ1Ecp6c4U5XbNtN97uol9x+Xr5yuVQkEsytltY/BuCsEqvHfuaQ+hrhV4ISJgmPolFNmkVHprwe9Rpat+A61Jzbo0GbK5KZ0k0fQSNXg/9VHS5WTGFGVA0/HXzCZYIAUrsy/CiDQBexdLb+3ZzwX1Q1S31yhOq561FbJwb943V/gPqa3XZvWmald0i8GayTkJgi5Y+Qf8AJkRqJM/eVkg8IsdYfaCTPI1RY80SBihC9ggNRFB/d5FW6pI1DBAY3dx5CrAZBYYbfLAYnbQ2Ooctk/JaEZxJ8f2p0UpnA/lNXg05+D24CnXL7Wv37hirnTXSvuXB6qCSGWuiRN067YOb8K+L7sy392oMBpNlyz455X33FaIwJsol/mqFp27cvFCSlou/KL/6TQXag==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18092099006)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DKiiiKOMw72SKxUS4+aEOqdWy7ojoIW2iieYrjkLVgyfFXNc1b4J6lujdai4wrgnxWnUD2Smp1DVsOuvOiAgKCdESNVYsHGuvB7LVULYgG401n0CK6+A7srejdGCQ0BEP4wm+hI5A1NbNF6+hoD2JBi6zxMQ3r5afV/2x0cAT2/0AU+j/JTTVSSg5I4p+aS+0n+x0EEOcRdW5zoT/iD8EvisDvoPp6M9kV5wnfUm4JhUnPMp2+9kWqs9SFMnF6OV1oEt4oluFQyR0xdeKm+InJgmwNAZUKFyVoVtj/xP5ia6raTI/3Z2SpnE03Uwxgb8G0tFr039Eped5Xhe1KwlqSt+Mf9v93DZXJhnPwJz56XR0PEeaiUSCd9ZKkLk05gTos8KfMuvkwcJhv/zCq8zwU6uz/wQPLXJVy+dgtpi5TUV0P6TPYxoG45jq7hJnJNm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:24.6620
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24ababda-5aaa-415b-2eb1-08df560934a5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3636

In peripheral mode, low-level hardware is disabled when no gadget driver
is bound, so system resume skips mode restoration. If registers were
lost, a later gadget bind may leave device mode and role-switch session
overrides unrestored.

Restore them when enabling low-level hardware, unless internal
power-down is retained. Factor the restoration into dwc2_resume_mode()
and skip the duplicate peripheral restoration in dwc2_resume().

Fixes: 2b94b054ac49 ("usb: dwc2: fix hang during suspend if set as peripheral")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-usb/sashiko-outbox-219235@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Skip low-level mode/session restoration while internal power-down persists.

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
 drivers/usb/dwc2/platform.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index c08a531ef693..a719dfce3adc 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -103,6 +103,15 @@ static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
 		(PCGCTL_RSTPDWNMODULE | PCGCTL_PWRCLMP));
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
@@ -141,6 +150,16 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 	if (ret)
 		goto err_dis_clk;
 
+	if (hsotg->dr_mode == USB_DR_MODE_PERIPHERAL &&
+	    !dwc2_in_power_down(hsotg)) {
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
@@ -760,12 +779,8 @@ static int __maybe_unused dwc2_resume(struct device *dev)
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

