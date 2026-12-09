Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830161;
	b=sX97PfuZx4So1/qdALkjep9zQ4dddvNkNqPrUcUY1vg+X50FlNu3lA/7OKALLngAm/PY
	 si4fWkDnPqLBTg9WNftMMZazzPGDRhfpN9gJ865OGq2rNdf0/dtk3ZIbOjxJ4GJ/8D71i
	 0+K0QkDoGWqcukO1PZeqbCu0Z1PsPZF1IzOLDkaisogDprei0lqi/MnpvSk2t1aqU7QMK
	 xS2mKC8f4UiFRSdnh+MCNf1Ah3I4xLYA3WeZUGUZLTPEZg9WGCVhpBFDeg0+WI+c6sUZ1
	 0OVUhAv9ap3tMkSfHRhl47XRNo3TUG4mArrCdXDd5D+cZUeH+Zk0lTfrBa5kqY+Z9PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830161;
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
	bh=6uWAQIhypk/aevSjFkfUYIrJkF8JOuy2Yoz7WOcXs34=;
	b=FwL3P+3BQs0gUftOrYp5udEqQRn7Cv4GviAvf6olPeOQ/I0eqfVccqzHnL0sRIzyyqxz
	 uZgARdzEUhYC48dpirf0RbShzDTALx3XbvF21/j088p5E9RgrDtXDH7dY/MUR2zGo6wTb
	 ybvNv7JIDty4jjOQAVtTHGJQLQTWAQMIKPY3GuODtig6Gu0lwECXHwYgaOGhHaahMHd16
	 z0Xt/Jh+j1dqVHa4scf2YSG7FadQlp+sTebSvEcWFgztD4OY+zkWCD/+RvngdfdS9NbQH
	 6Kz1Mk4IYFmEfGL4yQi38lNnCy30b0gwYHO4LFMCsiEbJEcRRgj5+3OsvexWYi2N+Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TGNMOVdp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.60
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011060.outbound.protection.outlook.com [52.101.70.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA41F606A68C;
	Wed,  9 Dec 2026 15:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA41F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TGNMOVdp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aAf5Eom/aJGvbqbzgxPygpqhoGRLN740Ix04CLhSk9EAZIJfgXGEYKcR02fMxRJDDpuRFQNWenNuIl2zlIQTp+DTaoSzekRt734SjtijgfXgQ1nAxW/JB2KOf8dI3EODRZqk7EMd0X/mzW2kCl46FUmZH65j++7q8od16n1dalaLWo9c0Swmb6NHR8OCWfk43I2nBii7Zl0IBSY+2hZaQPPE8RSDZBpAyeJVoTO6FJKuEJvLX55c3O693cLSUdq6Bf2aBgPsW9BpUYbHeZJ+3BAOP7vmG0IguhVCh7ITK9abj1hvzWhxWPVt1qct1b5QY2aOAMDizQHHtCvmH4J+7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6uWAQIhypk/aevSjFkfUYIrJkF8JOuy2Yoz7WOcXs34=;
 b=HP10oWXTvDeBWpphRU6QP5nrSM384S8fB+gBDUz7Xtd+UFsUNPZgdP95hSeh/HNwPSXd1a+vJWjnNQ1iXeYDWXWRx26FS1tMWSMNpKdebtXnkmOj+FrjOowgvZV2IJBraDEiRVJ/tlAFU4woysYxytz3p3QH/ZMgrBzCxRQXcYuOiTr/5cNJiBBhAL3oT9RsTJ+CZ/8TyFmFtKHTav2s1ktNmoJfZrgMeRaLGjzi/c2VkqwJDYf5ZdAhDKG4jnZJi8re3YKC30NwaxS2pYRReFqyi1MC+t87/IZ8iqxjHH0nsY7aWFtw8UMjnGW8iH/lDUiczQ1StzZL2S+9YthIQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6uWAQIhypk/aevSjFkfUYIrJkF8JOuy2Yoz7WOcXs34=;
 b=TGNMOVdpYf0x7mCgeybSyq/ahfVmhiSYwTzBAK2Jk3gdtvVamIrEz2Oh9AqVoMktCNfalXmNNJ9XbbRhfce1vnyPs7gqdMg9Aleka/Ly3a/IcunHNAb+f0W+tUL/fja5JGZ9rFwZRTZ64xOILR67Ze3tHbrGHOJs9DCUUbS377oyRG3ntr083QRwraFTspQ+NVXJmxxGsdinZ5ZslIcGzBhYnvSkxW3bjFNa0Te4yGNaoe1hpBMeOkAyWgFkH/dAg0xWau8DHtZ94TeSYBbpq2nMwJkWXaZ/nB24xm3fZ2IBrPuSlqY0btywBJrX+SSHBG7wSs8MC2moS0tGKHwmwA==
Received: from DUZPR01CA0262.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::24) by GV4PR10MB017102.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:41c::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:14 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::98) by DUZPR01CA0262.outlook.office365.com
 (2603:10a6:10:4b9::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:13 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:36 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:12 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:26:57 +0100
Subject: [PATCH v8 02/14] usb: dwc2: drd: restore overrides when no role is
 set on resume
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-2-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|GV4PR10MB017102:EE_
X-MS-Office365-Filtering-Correlation-Id: a0d6785f-0f05-40d5-4f45-08df56092e31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|56012099006|11063799006|3023799007|13003099007|22082099003|261022105027099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261102123227099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	QgcJlUSdXnRIajcrYrwWuUhrZKsRsw5OHCmT7F1Ncu9NnAP/mrE/x9SBot9pjkzS/K9akrikeQAqGpZPJr8oKKIE8nL1Pn6M1f6zLOMB/Yi1lJrsLb4CRQdPfWSYFEHNoh6HZnZB9AjR0MT90pvBN3aysf1ScKUg33g4VKix2k3+uf2VqKzMTG30+ajRyXYBUwe/zA3rEyawiWoi+efmy5zx8pl37pmJ4oXVmDdRLS5SAhkpzPPGVD//P+wSLXoTwJkRDawVs+ioQqUt50+7rica86bqRau7N/2V7yakbDqyxjkqtd6jgai0u6PYo8F0DJzSO/0hvmdCNeSGcp36v5VIO8ZhBtBSH5vgSCUiyCSlGslI57YeZ0FwMV1tyI9uczHEkvupxdSkMes+9/0tp7rLGx5uYPUK2Ccc+JYRvBZkni5JpGH6MiHLP+U48v6pLFrcquZZPNHd4FiouLv9Z0QfV01k/YmvRVUsr0DeX+of1S6YtrznoVBRoiH1mwz+6nhlfoYFSF9ui/LW9Ot/xAak2JjJiXxQhfutruqhfabE0ELp2PFBHXGgQCK0+rc4cdKTVm0HgFnZstNW1/yr69VXeGEnQCds9ffICoXQxWUoF1NLX8FvQZCk++43u512ypBzlHE2sgf4UC6w4NhnKw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(3023799007)(13003099007)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	foGF4/ECkoZ2AWN9YUVXD/k95vGIbdOWrl6NUrlr+1ymtJFIHIXoPc9apDaofR2yYEDK1l5SS7JQscY03g2toInBhiBJESu1z9vJvSy27lPIhnZ7WtWDw4IGRX5wganCCzwK5jjAjJicZsNACBtlKHln8ZsTp9bnRWcV8bC7cZq+3YmIv6/u7LVd7TI58Oq57cvxcBI0Q3LePmq0a1f8WI9oxqSd/DUw9rOiwP0+fzyXEGvQ8WzOu4N7IqgwpZ0mCs+ThcH3+uG3n6ZYNzR19IFt1eceF6dPqvvwPdYeSUQjEYvksyF7bZtDtdFJrYq0b3MDE98WWUm/oYqJquSdYycmQhgLBiIOmVC8zQMW00iDEUhq+T6mTPWvoi114zDkxoOCx5xcHi2rnk9EGzHk7DveyHV9hpqsGjwgaGhQhIR5SEpcrVSsBHb6cWcI62Le
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:13.8449
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0d6785f-0f05-40d5-4f45-08df56092e31
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR10MB017102

With usb-role-switch, dwc2_ovr_init() enables the GOTGCTL overrides at
probe. After register loss, dwc2_drd_resume() restores them only for a
host or device role. With USB_ROLE_NONE and no default mode, they stay
disabled and the core reads the raw PHY session signals.

Re-enable the overrides with no valid session in that case, as at probe.

Serialize the GOTGCTL override updates for all roles with hsotg->lock
to avoid losing updates from the interrupt handler or role-switch
callback. Release the lock before dwc2_force_mode(), which can sleep.

Fixes: 3ad02e0e5241 ("usb: dwc2: drd: restore role and overrides upon resume")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-233807@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Protect resume override restoration with spin_lock_irqsave(), releasing
  the lock before dwc2_force_mode(), as reported by Sashiko.

Changes in v7:
- new patch that fixes a pre-exiting issue raised by Sashiko
---
 drivers/usb/dwc2/drd.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
index 1ad8fa3f862a..bfbec02b3efd 100644
--- a/drivers/usb/dwc2/drd.c
+++ b/drivers/usb/dwc2/drd.c
@@ -39,6 +39,15 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
 				(hsotg->role_sw_default_mode == USB_DR_MODE_HOST));
 }
 
+static void dwc2_ovr_session_none(struct dwc2_hsotg *hsotg)
+{
+	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
+
+	dwc2_ovr_gotgctl(gotgctl);
+	gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
+	dwc2_writel(hsotg, gotgctl, GOTGCTL);
+}
+
 static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
 {
 	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
@@ -216,6 +225,7 @@ void dwc2_drd_suspend(struct dwc2_hsotg *hsotg)
 
 void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 {
+	unsigned long flags;
 	u32 gintsts, gintmsk;
 	enum usb_role role;
 
@@ -230,11 +240,17 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 				role = USB_ROLE_DEVICE;
 		}
 
+		spin_lock_irqsave(&hsotg->lock, flags);
+
 		/* restore last role that may have been lost */
 		if (role == USB_ROLE_HOST)
 			dwc2_ovr_avalid(hsotg, true);
 		else if (role == USB_ROLE_DEVICE)
 			dwc2_ovr_bvalid(hsotg, true);
+		else
+			dwc2_ovr_session_none(hsotg);
+
+		spin_unlock_irqrestore(&hsotg->lock, flags);
 
 		dwc2_force_mode(hsotg, role == USB_ROLE_HOST);
 

-- 
2.43.0

