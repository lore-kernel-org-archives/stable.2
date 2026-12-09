Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830173;
	b=mrlhPnjDb50+7XAdtjk/zWa8lcbEyqZj/B+UYWFRyWyCPfp3Agt8aaOlo77oLJpPpGyd
	 36tJ5kC2T6GmhQysFAkfDEhahuNJtFZ7UWAaPs8CEIKATMK7Ie/pMtHi64L9TjaBcB/+S
	 WQSy6ftf6rHRuKFqNT57dlOysCrysQGzmPGvwTKH3d8vCYirYuUYPO1Tq6T35Mc546lcx
	 1UacuxQN7JYgcmziPRq0bWfih9EK6QHoyQ0+4SYEGIDD437dw1kPriPEj4hWu3Jd2VXIM
	 0sjXspsagEnSkJw1dFwbDNhD2E0mf6lYXUaZkdNDccbSmVQs7RwFhZR2BGuKeEqfV9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830173;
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
	bh=Ty9OC+9Ar1c8ZyFN6LquUXPn/dj3n1ZkuHwF0gum000=;
	b=HhEgkWPTvFM/31AzsHYir6YAsCFzSwChsWrC9amYiaWnYVUpMGILOGBXowt4ZDEgrXzD
	 Bu3bvu6ptB8XJSyatnujIDghO+DBIR2GhIf6WWaUkttCbu5RDqwGAK7rEB5vx9pqLLIVB
	 Lk4Kkfm6QcYdR5iPf+ttTI3E+DPjDf7V3iW1/BJRD5mC4hfTmr3ABHaijEnNCdi2x1+LK
	 HvfMy9EdXeO2zgcp3pN477onIjNoHNnw5TRksTg6bgm+O3jCLBd1k4lra0wDZUdtDyhAC
	 wY8a8zyTXrOoUHW0gFjcnglw1gUhl1wnBcT/jWGQgItGfPEtj0t40V6t7TcvMOtn3lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=I1zXkY5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011006.outbound.protection.outlook.com [52.101.65.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53D7606A690;
	Wed,  9 Dec 2026 15:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53D7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=I1zXkY5S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LR9cz7Jh7bZ9B+V4xUD7CP3zjNSDpH5ImYU++OZtoQmiPGppjpYjLBtGYLOi3aNhZLt2LJr8exmORsw6PijUYQrMERgtjR8OF/X4x+Xv4790rn6ExrFpxguSdK8NJ5eAsw5XhzB0xyqfqHhgw38Ia4f+NawD+6oFBVmwFli5m2YbhLSGouqSLACMm+NmEAOLeF2ARn1oISCpuC9lbJUdtXUkdlUstzE04d8B6hiWcp4Cj4ecvlxDmwEo/HvQ0mof8FtItIpeS45SncCqGDO2GIM1yJP92HkVlxvCiaJGd7QRyrURAiRos+1aur/FwQmsf7gsStm/oYiu4swARPtdOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ty9OC+9Ar1c8ZyFN6LquUXPn/dj3n1ZkuHwF0gum000=;
 b=O4k0393yS16/GhDB2hiHn8Y+nmwjPqqXaDIKCeZS/rljCVI7bBdzX2bccyDcudKaVy6j8judUMbTPjc20rioilCxhNC6CaUSrkLwirA88KsfXw3rLL3s8ttJSseat6+IacoyMe+q5elLQ5VIM0IJ/fzceTNRP/Q4DENIeT/ZR1U4S3llEIMI8yqDlUpaKKW58cPNQ1zq+3XR5/tyGE5T0XxJTq7l4KD8FI3VpuaMRnXl1h9kTaSnXjTFvVtmRZ9gE40ZiTNtii/00hqXsFf2q3yQdCXUtXU7SFBQeDv39gbVrjk5BbxzXZ9szpLKsTmrpMh45YvlrYDRkaUJ7yVuOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ty9OC+9Ar1c8ZyFN6LquUXPn/dj3n1ZkuHwF0gum000=;
 b=I1zXkY5Ski+olF1tsAsMV2Z/0n/5QGvIhgKX+t8aUMOyw7/C3IdILC3AVLnYuJ/ghmuLqOoNXqjA2uVSkL04Ppdc5S+lRlSyOK+u/kEX1hfZWXUJugodsEhSJ9Jw1+yBBF4+p9Hj74ZKjFGj4HlWdr23YwBVWIldhIn0jAO0zGFxBa6WMIsVURCrOYjvyGzkHojMoU8+ZI7Qm3ranuR4R6Z+IqirBZxLONczizJNiCv2O0Mpkmes2efn2otFm9gVZfSxsjYg+pTMiD2sIqAb3DG630LM/i9bMhyGIgBIt7dOCGpEcW2S0J8xekNx7XeaumLcdYE306GYERL1VTjiKw==
Received: from DUZPR01CA0259.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::7) by GV1PR10MB8494.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:1cc::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:29:22 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::30) by DUZPR01CA0259.outlook.office365.com
 (2603:10a6:10:4b9::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:39 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:15 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:01 +0100
Subject: [PATCH v8 06/14] usb: dwc2: hcd: don't disable external vbus in
 system suspend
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-6-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|GV1PR10MB8494:EE_
X-MS-Office365-Filtering-Correlation-Id: 89b673b5-b1a6-4de4-64ba-08df5609309f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	hsSotwgamJqm7uPRBQlE9JlgMM9fd92aPNwfFMDMv9Ho2LwgeCZp6YV81QJrFy7+TjScslc+uMY+qghx0LpF0AX1hf6yYBFP4s+9lIxa4awY8MmlDXUBJ3J5I5aJxfKDHgs56GNTcJzU5PyU9mpyx5JkoEb4sZhzyCIx1/aYPsXWbhMk5Ye66yQfOPfgVLn3cqL/gzR4cYa/O/NzuO6N9P0jM8AcZdYbh6USSBe1ha1Mpq7xMhjveV37751akxfKRKnu8cjmmLrDw+AkD0KOW9eImaH3Xrnrq0OdvVQuMV2DLW4V97v6Yvs8/DABl5rMrZaVa8H9CiPVIXjkVRPwDsM/P0x97BhtvM7NnvYCrlD1/jsZK/0uJhqSB7dOg4EBSBsDqvBihJnxNOzAes/rgMEuX3lYiYswkNPRbmpL/G4Lfwiumj8/XZr+n3qSyPR989S1bgr7lJKEBMslVLDNO+JpDUeAc/EjurXaRug+36PSxtgc/B8W/YwdxDsj3cp2jpso33ZifTZ5RFyFPCuBOIARubwo37UfkXx27S5H2Uo17Kz50Qo/ZgKCQjXNSWWwCaXFkJZv7yecvgAM4yUDDRF9Pwu+LTPnO17395vOJ4Zobe38KkZR3+OI6ii7lUn5HwWVZE/Vl8w0CwE7tOyNuqGQGtzrBmIiU3ZAMX17W+gs/aeg/lvRjCHVugu9BGRuftLAJhvOimXft2g+77oVYg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KfHQgb9HT08CWiRnnzmECKXIJAB0gaNtjwp+BQi6ePwQpBjr/m231aaEf+m0fqTQznu6yJUlngv4S1ymkubO2ddOREG2NIPTyld/JNi8cwefvCS1e/xgccZbJz7N8rYr0/CnofXovtXWcNqBtD/xS70gV9H4akJaT14VvjnjBZuL2fGt/emxRDGmbCD8FIwf+eESoaGwxRwUmJZHlCQqs8Svi8D3dZSfrqoj/X3EPpf44me98+hpOOL9GDEIi5K+3IxvNvsB4FB0b/RGkVC9BPjqb8vqtG5rM+/hjTOPoSgc+tn6ZJ43KBytC6t66yOKz28RD6tBGP5dUJUSxR1m8dtcd6quR3jGgX1HOKkC7UMuNF2ea3RXuiX/UUNB88JNIqipFqEDa49bnzQewVIdkEo9DxqxVvLsnxXbGryhuK8p92xFbWgSzjKb4Rue7Fa5
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:17.9117
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 89b673b5-b1a6-4de4-64ba-08df5609309f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8494

It's not required to remove port power upon system suspend, as explained
in commit 113f86d0c302 ("usb: dwc2: Update partial power down entering by
system suspend"). It can be addressed with hub ctrl (USB_PORT_FEAT_POWER).

When PM suspend flow disables Vbus while in host mode by
calling dwc2_vbus_supply_exit()) in _dwc2_hcd_suspend() and the core has
been put into clock gating mode, it triggers a disconnect and a resume
IRQ (during suspend):
  ++Disconnect Detected Interrupt++ (Host) a_host
  ++Resume or Remote Wakeup Detected Interrupt++

That starts the wkp_timer in dwc2_host_exit_clock_gating() that will
finally resume the port, e.g. call dwc2_wakeup_detected() and set
lx_state = DWC2_L0 after ~70ms.

It races with PM suspend/resume flow. During _dwc2_hcd_resume() the port
may already be in DWC2_L0 state skipping the dwc2_vbus_supply_init(),
leaving the Vbus disabled.

So remove the disable of external Vbus in bus suspend to avoid this.

Fixes: 113f86d0c302 ("usb: dwc2: Update partial power down entering by system suspend")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v4:
- Rename the commit title and re-visit the commit message.
- Drop dwc2_vbus_supply_restore() but keep dwc2_vbus_supply_init() to
  enforce vbus is present when setting PWR bit.

Changes in v3:
- Sashiko comment (state desync leaves VBUS regulator permanently off)
  Add a dwc2_vbus_supply_restore() to check regulator enable state
  during hcd resume, if it has been turned off earlier, enable it,
  so it is kept sync'ed with PWR bit that gets set.

Changes in v2:
- rephrase commit message since Sashiko review. Hopefully it better
  explains the issue, and why HPRT0_PWR is kept synchronized with
  external vbus supply.
---
 drivers/usb/dwc2/hcd.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 1d4990fc2b53..8f58e36a494d 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4408,10 +4408,6 @@ static int _dwc2_hcd_suspend(struct usb_hcd *hcd)
 		goto skip_power_saving;
 	}
 
-	spin_unlock_irqrestore(&hsotg->lock, flags);
-	dwc2_vbus_supply_exit(hsotg);
-	spin_lock_irqsave(&hsotg->lock, flags);
-
 	/* Ask phy to be suspended */
 	if (!IS_ERR_OR_NULL(hsotg->uphy)) {
 		spin_unlock_irqrestore(&hsotg->lock, flags);

-- 
2.43.0

