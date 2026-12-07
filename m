Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640621;
	b=VlqIv0YRzgfB5C6afG5OvYWzLRgYBLTwNxMCU2/clufOa1KjX5IXFaTzDyzPfCqfGvrl
	 dfHs6zD4IetbgRS44OsxK/bPZc7CTRBSdEGKZ2guEmB2ZC/T0xsfysiHY6Zs1UKLij1Sl
	 18WLbF7oyyOodCfXPMelYZDjH9YqncdjYoTUFk8hyQuRPvDObds8OcstYiZnF8jlNW6NE
	 yTT+rds+9rbiJFWXy4JHFO8RYc7Q6rBeUJ/ljBdYRpW2VhJRtCB3UYewzJm6Vk3IKsS7W
	 A55o/c3Nj2iOZwlBoWXh7lvk95M9gm9YTOr3VN3Tls+EOGdZJxjn0D2LYPbb72wSwhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640621;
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
	bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
	b=2nwv/6d2qP3+4nuQxhjRfnmQsSXXoPyTaCRfFrWxcweF6zHho9KMaRy0sXhRiNMggdJF
	 JGHoFCCp98UPa8g2EjSSd3MwyYsiJ4B2aHQAHne1zIqWp0wBJQoqbEU6RI1SbCbgYA0tW
	 qzwMG7BPextwUU9emohm4Rpne15GGi69MkI3Iodkj97xTxIGZ5c2y1pxYqP7oWH+GXRGc
	 eXp2IPSPXQO77jFydebr1gBcbTOzyQbQYMYLZ17R06tqq8A+x8LZ3tOhA9E/Kzeb7wIjM
	 8UHN8uKxg+dvHyZjcGdQyF9ec2JKcbYORsoQi09/I9Orl114lBnb7mT47PzR9lCkFmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eVX8aezF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.33
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013033.outbound.protection.outlook.com [40.107.159.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C1606A326;
	Mon,  7 Dec 2026 10:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9C1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eVX8aezF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c9qQ4U91PNOsR21rFMmP/h9Xsm9ULko6aDf6Y0QbLGdMkzviAM2hN8RtW7uB8U/IniCeavKirpumpHEtcVhd3SfKEG9s4MYY1TfKyDx3zfTOYq6gXHgmJ+yV3YWQnXU+XBQ15Kcsks6MHOYB+YZsbPwTJpjpNSd8gTs0fMyG9xRt0rz2CWsfIuuDm/O8+cPbA0Ie4fIBSc/zTpa8Nusu5zYAfHxtbar0ECLPkPHI9xV/ODssGEXuxALVkMimqm/Ddg0YorytJdVWs8BMBGsEpjnaMHCLrGvreP2vn9d9ovKuixnqNhVpE5Kvo9xhgEtvuX+pTeyNggHU31rfFQNbpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
 b=MzvFWNomvxd54ZlJfYncthKc/dbThNlsuq5R9y2VhLMlZiGG/BWHyEYDhKKrQbY6iFR9Bz0couNfCY+YFjjRT1XOIHmA0l2ocW6oGBbcmoVxNtAMY5EFMfUvhvxb5GJzPnY9CMmosoI3VRnU0UoNG+LgZj+7jyGGboH7MeumrXMI/p2JvCMNdrc7r10iwRyf/sp9GFmhujhoGNat6XRHT1ZN6O4pzwIqtyG+4cUodsA5SYo7Z1recP9fctaLwu03ibV0gln6gAJig8o1HirvclNdL9tsfgu0qJJK+vHBKeJWlAR1Q2tNXFvGu/eVeZofOsMFV1CjPsVMLXiZRP3aKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oAOIfCzlSeSM5RCwLSoasfXFqD0LOYaERaNB21SNKRA=;
 b=eVX8aezF3jK+ozGMS5nQBhQ1gY/EogqCqQSFECXhJITKkatdV4VGNNhtcODjd5dU3vdg8fUkdVxpU1rNGtZkLj3vkaL4+gHYmxguu3jJpzc9eN2evCz7Y2ohw/bNMth8NaO6suU9ezSLxn7YoWCFjnex/OhbxYriMeB/D+WaF0PfWhjY7nYFQaXFud6q37qWTqwXFCyF8I+SClG9Vv/uXYlwziWIdZHHoxc1lCf2nXkvp2IcxFKpr2WnKs4dIf0JhIv8WIeCKYfYGWezfZZya1W3VaTO/vCqsRYb89ZUhzqSPLkzUh2yElRNFRQMOvYvTckocUmNyN/m4G54gvDLGQ==
Received: from AS9PR04CA0174.eurprd04.prod.outlook.com (2603:10a6:20b:530::15)
 by VI1PR10MB7636.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1c7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:11 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:20b:530:cafe::90) by AS9PR04CA0174.outlook.office365.com
 (2603:10a6:20b:530::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:50:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:32 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:09 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:06 +0100
Subject: [PATCH v7 03/12] usb: dwc2: fix a possible interrupt storm in hcd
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-3-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|VI1PR10MB7636:EE_
X-MS-Office365-Filtering-Correlation-Id: f6c1ca87-030c-4014-faa5-08df544fde04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|7416014|23010399003|82310400026|10067099003|56012099006|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	zMSMGHEKqmLMdKWgKFHjxQYEF4UbvHjQ5IjodyLqH4nXstHS45DU35wApUlFWx9haJVSl6xelIKa33AfTA0FDodF7Gb2RVKLeW054+SM+6ISNuLvHjq/VsExtu7of9mmiJOOEzAW/sqa31cYLzfbM0iXaNQLMq/NF/4uplnea35mJAIJszAQ/KyOq9dgVs+ac9YEsYmwngVnWqO9KH9qeAdduH/paOjMKCvK2lZ8yrCOtnw1EK/V1dbvdis/ymkB2jCkiunmmrcG8Z9NZCReGj38a8j8Tn+sl0n+zXucXiX3BKn09N1vuSxIabX1KDO/zjC0Zpi3cINASH6HKeTgPvXl4IyT+IUBkqax0nuplZLgoS/EZhqXkRbZdmpfYdf5N7cMfnodiUZ9MH2N5lYQZp5gK6+ekiTPDbZ1c4VSPqvP+DTVO93c8LPBNBEhKLgbr2whT35lqYkEDwCyAELwdC51EDhMQV+lW3SS6p+oDuXZ+KgmoX1SAdt+SiJsOAZW4MMN7bvhfLuE1BD/HwJU+Pc/+aeEJi1lvUNz+JBZExtCv4WXksvkvBB4fHQgVF+Jx+/H3dPsL48xbzLcQ2zZ+wxhHeJ2qxp+epF62QrNOO5T7up03LUbeys23W0FtIW+dr1aWfy+kJ8yP3d+KleAnPh38ag5fS9zKXKKP/TTxgZU6bWfa/ZvH0GEHSsBjReHN/OZBP4/RhuZ/TgwheqePw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xpy7wYhcOKjd29VwGRMg4gFqy/bkkcU/DiIxQHcvQomy7kswCcP3f6bFk9wAEqHjxzYcZX0mJkmslkliy6oxzhEeBqYDUX8aVlpC4jtuyixfXbxc6y6HE18N5rI89rU6/NIISAts/KAaunmgG/g22NkSIEIGDpU5yf95/fKFhb4DfxXZqqYPzPWv09eMWvBHWH0q+96rhiBGMaZ0l/aRpryUEt9EgcbdA3ETqmRKetmNzzsP9avfM0jdvQ1NJgvuRqOG2jSPlXocZqm2e792sWTGtl/MDnqDCtVFDvxIiJWuDg8zX9a3SmDwGBj0I/epRAZ7RihCguKtFTw+cc1jTyugHhBP3C8pbaenSS6JLVoLCFvbSUBuamECFy8CAff0tDWAYpQou9XMhrZlIZn8RYwSHVNWSCGzEKX/eTrNtVR2U5EYIVZCsSowMcAl3jbX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:11.2733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6c1ca87-030c-4014-faa5-08df544fde04
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7636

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
index 40ab50538334..fc5eaff5b6eb 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4483,8 +4483,6 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 		 * the global interrupts are disabled.
 		 */
 		dwc2_core_init(hsotg, false);
-		dwc2_enable_global_interrupts(hsotg);
-		dwc2_hcd_reinit(hsotg);
 		spin_lock_irqsave(&hsotg->lock, flags);
 
 		/*
@@ -4492,6 +4490,8 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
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

