Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591933;
	b=FPO1dZkRp044oWg0a/f1bVmcDgY0lnP/MmpGtWltyybxxHl/sgrRJAy04n7IOEhvgkhd
	 a42xcj3tLucvm8rQZw7CoK8t3B0lA0Ne4RDGql5Ij/H3TQwUc57w5eRIVysjaJ69W30xf
	 IL1lkQfZlW7igjQTvgIyzBvbrdi5+AJjUGm7MYvUoDCoZQM3c+uSF6eJrI8QdH7rlp4cQ
	 fWjNxUPIwS0cWTwA5Erw0Af0RZqeRtL6JVem/09XJbiAcSAabWMt26Be7x6ns0QTlkvG9
	 HoAjH5+r9XO2uZgAJD2OJk9TXvg+J6oiENHpkP3MCgAgPpEhpJJTHKbxhj3RQTC/6Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591933;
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
	bh=krZI7O9KhZ2oz9eEMnUKKffGK68ummmpoP6i5K0I0jU=;
	b=2zyQtEBhSPlMDFvQUS4gV9QaC9qJedpexTSfvykji5DnUgJNe6U7JKnbb9StQh+tx8+K
	 n8Um+m3Z00nYRZoj/Q6bhi6OAsstEwoLxib+Vccx9soso9hUQgB50Tz8stBI3zWFZo9Rs
	 RgD6W5jv6Hklx0NjXuGbfj1EdzF7FndIFl3sSZKbiTvCjiqb7lgp/uCv7jQcJMNbASFja
	 kHUNjP5de8UXgP8XL0A9LXBMWzTJ21GU0Un/whCCHXxy73IW8VXvb+7upSr3Er1WW6Es0
	 cVKQ/c9I2TquXh0fFWnXtENJa9T/+ahcGeLVxzN4zlbj8aHhL5ZlAdQbGeuibqPLgVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=M+XUJ+Xl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B6C606A33F;
	Fri, 18 Dec 2026 11:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B6C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=M+XUJ+Xl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GdcW6Wgj3UV9UUv0GhtfYXptZCRipbCZZ+7H0YUCLjAR4/ZmRGU9RV0ELi4R62ftXU/CoI3dHH+eCdIYSMIm9RhyAEqshBqKSaUe3X5QC5kYDXiBWALwDKxcqjy83T0AL2Mi6TEXlZ4Z8ItO781ctEEIwF83QvmDeVm+9i5rsl1boK6c3V2VAUsMGyn8yJrEb+1SlytWSHMZ8lrexqTtf8VLjvgqwGu78B3++P5TO6i9HSWm9Z8HqRysuetSDHADddK2qUMrspikq2jI1QOhcnvFv0PQZb37GXyWo7pDrwCOmgIkeGQMe6AJy34V+DnxA2t5u7ecHkXhm+Ser30+VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=krZI7O9KhZ2oz9eEMnUKKffGK68ummmpoP6i5K0I0jU=;
 b=UtgvjPAFHrRN8kyfDDc1lXQe9CKkDv0eRsHnEMWPkvbrMCQHEFTlR1naiOCgzH8ZR8HBmiCf2RUy0Jlds9VA/Jo+BPaOZmAPN1mFXkknn6D4U0+tI6Fi98K1HLAzYl0cugu+7yVlCe9q3Vqs3xw+xmlQJSC2GHVmK+QD/gI518pR45T5Uj4n7kSDouOt19gMrGLkHGyYnS3hKQDDkQWnNjewivTrY+1sZPbmisG0xTHUCMGJxiognKW0oMD9zgnExdAIIy3tQn83j2kGckOv7zXkXnBREQ8IVEJcFzjpATqZnfCwUhV/RhXWbPvvwnusYmmaJouSPq+Rx7k2W3/wkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=krZI7O9KhZ2oz9eEMnUKKffGK68ummmpoP6i5K0I0jU=;
 b=M+XUJ+XlL3vPSzIgOEP7ZHg25cymvR76MWmkcfQwOsX/f0z2QObFPh4RcSBwM/PjyEvjXBXuHctbi7zpjbn7/oq639zjXqBpmmbU5wGlQXaxYQAybkQbEFm8IsdaaYPZLKBr712NOkaZLWSsP8eGWvrJ9OIcbfG/sLClHyOokx3edWVzY1owbAFy58qdFR8gWjfMptgOtoFH4YS3Go9WyztHXA+vrvfrT5oL6KOtJQ4sz4JGn8ldCgtsBWg9xL7MYj00PiNCfBcLJ/zKuMDZg+A/GmWsWq9bYerAio2BZOkT+zG+Bm/uohjidWNC4yQKKLrMkf8ni/ABtRa67l3fdQ==
Received: from AS4PR09CA0016.eurprd09.prod.outlook.com (2603:10a6:20b:5d4::8)
 by DBAPR10MB4137.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:1c5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Fri, 18 Dec
 2026 11:05:25 +0000
Received: from AMS1EPF00000093.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d4:cafe::a0) by AS4PR09CA0016.outlook.office365.com
 (2603:10a6:20b:5d4::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000093.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:00 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:24 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:17 +0100
Subject: [PATCH v9 02/14] usb: dwc2: hcd: don't disable external vbus in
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-2-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000093:EE_|DBAPR10MB4137:EE_
X-MS-Office365-Filtering-Correlation-Id: bc1552e5-4cf9-4dd4-dcda-08df5cf6d11f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|7416014|376014|1800799024|18002099003|22082099003|10067099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3BF9CHtSk6DYwCM5nohIKF0M/tg27MulxtSS/GH0S1uvKtg9a96fCTbpmIBdaOebEBeyWSuzkQq9I6820JlhtvJMi3cXaYnlCaWRKMP3w14zWqFUIeKplzL08Vf8d1gj+sTiSvJdGZjqajCBGdEzwLfpwvaL0VKbumKRekcp1oraZ2FMJJD9TXcJl7JLCPf65cqTBOKNI1/JpLmWRh1BxN5dn3cl6HjWxjN239OigtJPlpQIeCMgODEmVnpdS6cKxJwJqfzGkhHyChj+v4imD79kR1HQdc9CjIUmEyAjLRpSDDDE5EkQ9Mkyr4ezhw2LbYcK3gEvJQn6hc8C1gBvf+Uk1ncrPyOzPossUdEj5pFwePCxdd3lNAdxNXUvY1MX2PCzr4o9mKnulrHGHFHsing3urQUv1P3LWDuqyzY8sZIACHQKOSl9+UFpCTnz/qOHnwZ+J28y9wsVAmDUsvsbMBGcgazep5Mxs725+o96ZSDTMB6Po2FzLKyi2tAewR3DLnKZY277MYvYJeW9d9rJaVck4GmuXEzSO/WRQN2Pyhw54my0hvCwAp+5yr7BEy/7zr/jMTn0yjuRSEktmT9n+25pblq064VDtmqLDNOs9JV3NFBZzdlNN663AJTh/X/iQCNm6Y1vLYbluMzn7fqwDdb5/UD6Wyk1bOfc75c+xMe/FkSAQlocawbaKdul5WGzpuAv8cweGaD5akGhoAuwQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S1ABWV+wlEhzqjLhH2m4xyGhuNpJPxyg7tTOsy7uD/fdHwyNFGmLMGRVJkpPAxXSUCqMqVHe0JFou75avFg7eRdDC3pkTJDdUdmEJsYeMIZ4VJsDUxOqXbn/f3lqMQ3S/LtSpo6E8AOabbR281i/68lDOAPP9zH9XRJOg+rG+s0cBaKj7mIIB36hdbN5ps6RvAb+UaYwT4qIOqc5WN8bu0kTPOSgwdqeB8no1Md3l7fFcunqaxaai1gX2GdkwWi3xXCAB8CBZ9SuDfEztO8WMmM3n8zCo2Wfm2RF8LFnHiSI+T5Hz6VnZlbGgubkxiZcW5aRP4izpiRBkmneOk9TSKQHZZkOVyYmf4R5A/fWw6Dbe6YExHryKFagj7fxtq2JD8vGCh0WmjuEKz2Nkpx0N7oK1XOxo6zXqACZhqXAZkd9JedkRXNo5PzqQ/lfKNAB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:24.7604
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc1552e5-4cf9-4dd4-dcda-08df5cf6d11f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000093.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR10MB4137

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
index 2d1ae507f0ce..e01011c17275 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4400,10 +4400,6 @@ static int _dwc2_hcd_suspend(struct usb_hcd *hcd)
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

