Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640641;
	b=yhXxdBjLMEy4gcOBRz43uZxq/VIyWQBWHeMDWoURCbxh829KoUPPMa6byPl1/H4nQ19T
	 e5WnnyFw/rGr7tteiSyHH+zjqmE1185KML2QUBtxAGZ6gWTBKlJYACpDbc1HTjy+fGPDs
	 tquRYAvLx9thJpoT9bysMMhqamLN1e/1PVxp/+pk+7JlMPQzWzxeuHzJOmG/FzK71auwc
	 1mdIm7qm3KlbVs2kNx3yxXNyxQbcprSfn7uWPdQFckne3HoC328y/1xbW1rvdKfEachBh
	 gvzs67AbiGLxUFTbKPJkkqqwyNl80I1V71GslukNX+s3msAdKleWzv4BKhTUKO4vKiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640641;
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
	bh=ANT7JzswY32G80UPH3GKuYb39VCj+6KcxI/xOWuDAZg=;
	b=0zsHOvqFqG7mxD1M7+WmXCutx8Qn0/rJHlrhp7FZk/40rwqg4ZbulzPWZUVw0yzmRLZS
	 BJgzb3k+am8eFDFXV/mIiiCtqt90Z4RBjeihFRneRDMZhR+0zkozs1MJz0nIbNp5vQC4Q
	 lKah6c5tBVEywLxzDTEpyvZfkaMxV1Gl6/ZuVSw78tU/wFromr4OprF0Zce5WsyPTxTo9
	 iy7n4GloHlVh1sqwwhAcpE0Q9f2Ac9B3T0HchgCODcVcmJe3QdzMEBCljXq7ouq0TMi/E
	 GHDydpIGPvp+PwuB8vMyvL3eeefqP7mzNsc/C760eQNc95Z4pDiWqc4/J7ZJPXVQTnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Q8mRVBwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.9
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011009.outbound.protection.outlook.com [52.101.65.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B52606A335;
	Mon,  7 Dec 2026 10:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B52606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Q8mRVBwu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IfYYaTySc0hoMJABk6zdu9y9IgOOiPVyA9xD0ORJq9w8Ctlz3YeJTiw7YiGn7BeW+BDQpPApKJux0gdkjSVvLwxtgaDE9axSDz2YtGlq3y8eQLScG1ILEmigIB9JsZkrqGIifO6245tevtdiddvOn6IhdbNrtZHPhiwV0iYuwtcG8m8S4ZbbmH+mVAcc39uuo7CVA6VIBmIAuju31Alh4Jr0ViwVPFKuvEm7t+37lvdwA1R86Ozk41zB+AhNbL/NvgF4J4i4UhzyLlDE/rQsm8UqPs2pTorgn/pzHfOUg9OkFIk6kQA08axA8vVyuzxOorhMQEivUJijjX1FQY+ugQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ANT7JzswY32G80UPH3GKuYb39VCj+6KcxI/xOWuDAZg=;
 b=T76hMz0GUa+SK7qWtrHODo/AgJBHhvybJfK6EKpLrmq+lTUrQ7hD7cVjUEvUQIOlpYeFl871tl0D6Y8OLGvPog/+c69Y3pADF118+enUBZoxG5QkKtXFEDBv9cSUBIhZNZl7f9UUeQb5DiLWQ1MuPrdBKBz4YfwImKk69UzWvwcnak1jcrp4obUTeD0fUXBKq+NYJwzfg/xux30m2HdTDNBSXMkJpsuktqpNT2dJa60mFABz6pJwwZh9+8l8hVhmqfKq5NR7WeCrilr+h/CltcVR9uJEkLt0erFtlgMeo2x2tkYcmsiTLBZYD+p0tvvBIJ00xtXVjZRZ+RkLpW6nKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ANT7JzswY32G80UPH3GKuYb39VCj+6KcxI/xOWuDAZg=;
 b=Q8mRVBwuim0o15Uz+UkPcwR/4r8spYinC/waBeidmJO8cFUZoQSRh6VNhSYvoATfAuBRCK6Ot7WKHckaShHSLFZDAaxYdK+NSB3HkVun5Z+L89suVd5RDx+kL5SjJejPOw8FAbWa84s7EXTVOg3flIxBFHsskFP2PEkoRQCyPrBuG6cI2Ky6i/ICF1eeV9Rw2G/gkFrU6J63DoDG8wcsXxYs2BKZxsTPPyf3jhLmzwX8o2I5IV1MDdZTPzlZno6DvFPv+8h82Ma0Rwuw+zq2s9eVAgs2co7MUXr75tBZ5/827KwQg0iplQP91wcH/mcOXht/YeEo7SUfNX/7ptcgog==
Received: from FR4P281CA0172.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::19)
 by GVXPR10MB8297.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:121::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:33 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::73) by FR4P281CA0172.outlook.office365.com
 (2603:10a6:d10:b7::19) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 11:51:37 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:12 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:09 +0100
Subject: [PATCH v7 06/12] usb: dwc2: hcd: don't disable external vbus in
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-6-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|GVXPR10MB8297:EE_
X-MS-Office365-Filtering-Correlation-Id: 993e0157-d675-4463-092c-08df544feaf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|7416014|376014|1800799024|82310400026|22082099003|18002099003|261026121527099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	E11XyHz5BN+jzOAMwWMS8Gk2tyX52MU7XGNKeFa35JmWmasFG/YMvFctWDncGlTtD+4YQqdPWpKkHZpwbMF5w5HIDiBvO1Y5WAEOTy8rmfC4ftt4XZudPfYmWlC0XluiYFWHukaqIU8EGVCpAnM42W0xkZgrRfHDdia9HOIGOQCrSKE+a3tLOHUHnukhGjyeb+KHlZO3amyVyNrv8WY0+mL81NnD8sRX3tJLBsfh4jM1+n4ZqG7LxtAwfAo32TuvmSd842KB+8gKLOI4jv7+7XiAF2HnpOxCSOXKbY+TenRiPewVF1XXE9uj9ipBBQixYk7HXX30qkBEYNxMbbIO2eaiywwXWzeSw0GmmH+GaFK9KH9aOKH8sHqAY7ls2YanKZINkHBLujp6qQ63xI7YIO0PH16qZxB/Y5FoEgEK5UGdXDyRIDPmelvNTr0nVo8SCxpxbEH4gR3nujwL5gXZqR5uapuugK2G6j3SYtAraTFdKMtNQwDdOIZyseAzxDYFhmelGpENgM8E0pWMdg3Q0UB2J5znvVFAPBDAYWDSRCohq0UL5YfCkWjppI0n3gVFskGe5aToAZkCha8OPBgQOidCJADuG8doSSEUtNRDKgPPo4hWHTvovGjUa9MH/LOsV/9Mg87z/i41y4Ll96OEi8anNs7xk7rvna6NVTtJfDhL9yGcgfvDg0WFRpulf5UVItgVr8ulpsASWOjwyLyA4g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(261026121527099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1JPB3VysZrlk0HOJ3G5DvEd4tPTQNinA28CdrFTKEW5vfGRAx2iFqgkrv8zqHl4d3f6g88Fuk09P8mg5LO4nkQt2HDZr29S0N0/SzkzVXdebZpPPYgDDc7bBlXZdDSVJLZ1V2uRn18I7H6qUAhPhNtclFmabuWzCK2yuqMHjoULXgXqjFXJe3LsBQuS4FgdJ4gDG7w+NxRO+m7kTav/lPIElkK40QKy3d/X/vMGtC7PIcd+BjiKBPKOi5BFEukIXoJbDXhSogviVNnQUQV1F61gY7HdSgTIh63NqHpDwc3uUYlb//iZ8PxzfXy18IRQJXpOHvMLWRgjPVYx10Wdgicl9wOLRbEKJkVwh1IW8MK1dO1RVXos6ZCzCyv3y2FXrFWbbkS6CJe2OcN7WnipyCQTtL0OoDs8uZyUnrvxbmQTYhi1COiRBgwjSjfWqCjnI
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:33.0262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 993e0157-d675-4463-092c-08df544feaf0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8297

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
index 1820ffbd7c99..94c06521e2ff 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4403,10 +4403,6 @@ static int _dwc2_hcd_suspend(struct usb_hcd *hcd)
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

