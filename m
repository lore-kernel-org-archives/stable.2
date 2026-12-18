Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591940;
	b=4eJ6zdsECGVRNjWCL3FWkymDha4P9YBzmMlL47lWyuJAfoggM2vUjHnYO8w57X09ltSk
	 kSDoDt0EU8Fq0MsFThC05/oWZBaGWQjqg9lsiLudGdROJFmMYK69FFdhlE6h9F2E2y+BQ
	 vKvsuGmCA3Hs0ZmlBUTdcJz1So7tUcdqxcf5N2NK2XLxvbqaWqI5l1lUYlJiJSF4Ik4kj
	 JfnBBK79RFX9zcd7jdq+zbPiBku5CJqPPmqs6Jd8gme5QiIkUANbl+UvOgabFZKLeWqO6
	 a/fK7PtbELWV3piy0ieAETTp/kyDPypzzXCRh4ZurJVxu8qG6G5VftNXY7Y/v5DkpBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591940;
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
	bh=KTLG6xRGt/bd2UyXdqjH5g1CldgwAleptr5yK4B5Ozw=;
	b=Man6QMJYrSLT/r0CwbjomLrgktMNyGDhQDfkRZDAzdwOg5x90kHAPQY4j2XiYuaDumMt
	 MNJwnJ7/PblN6RJek0f0AnLzYpXUf+4Lv5fimU4XhHOlhogmCrFxDaTYWba69faSsoeD1
	 /BU1xNxoC38KEP3nEys809fi+dFTfjb8hfnmwB6pwchPWX5ErjnHBQ49atuMracGxRipw
	 kxFAWRXVpVbOBPSC67eO8RAo9Yod8gHgHV0dGE69TNCDEUvf66rJAXZQKRu1vMKONprJO
	 mxerT44BdafhzYuxFjyZ853JyctI11l4gU6LxUBWI0U38Fgm5cA1ChGqopWLenZVB3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=U9d0jQmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.36
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011036.outbound.protection.outlook.com [52.101.70.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758C8606A68F;
	Fri, 18 Dec 2026 11:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758C8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=U9d0jQmr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UigzfVMnwaOyUIqiQQS1RDC5v/eGrUA1nWX9M2LHPVzof9ICkJScuBPMdtfRCeoE9BQR5CYmYxQ+vZZFgLNehQz+t7jjD2okaMqJa28gUUKk+TEXJQw08V1kOj1zjen5o5+4BNAJYVvu3Gi7x3LYXKZTSl0TGvTUa96HNO2YbADz3hcsccRJjbrCBvsLE9kT/LfvC1+XxyCRD0pmrtaRSqieb9Om70b883qgG+IoA8ljYTrHk9NlwsGmnhsflUrphLZ37xEznFWL1GJzYtb7AQrAOd6saXYoKEuw4IspgOf/5CWaUz5MnUIaVRsCicuDjUfdjxWG+CulwpITjyZUsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KTLG6xRGt/bd2UyXdqjH5g1CldgwAleptr5yK4B5Ozw=;
 b=MBKNJIsi2rPb7Db1d2CHRqgbuPaKXtqQ2qdTIhChSQDQyj/NPcovUjJCHDX1Mn3dhXGDHRjr+1vg9ck+tzzzcP84Zd8Fp9sAZPcnRdOiZ8lTYSXZ5rHF0RCpL10KbPtrCML+uOXP3M+7WpUoAU9bbO5+gqto2ZK8LW+v+xTVovkzrdKwYXsqMyCkoV0xsE1naX7vZbpT4wSqUBFH6rDsBwPSIgUMHfdE2UtZQk3CZs5tHK6e0qumfCrn6z5TgTuhG7MynIVj35/5ACAUBFIgX7skk855wVbZqQvgbhZaJNqJ/Feq7LI10pockoE3uzLlupTNQKokVLfD20u6rd8oXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KTLG6xRGt/bd2UyXdqjH5g1CldgwAleptr5yK4B5Ozw=;
 b=U9d0jQmrLjqXlH89GB6tw/6iD8b2SdavdQtIHf9opQ8UB1NUgD1U9smF+c4e/k1rkW9Ldi3keLWHCexqGIVGK/gZ0yCRhkVbNrlVjr8tn3KdHkqR6fAahO98NZwprjLwL6teWwmVhB5AR20WJY1SRh7D6Sq8yKdthIAZcAC/dfc3jf5gthEOtnWsBkzC8ObeQddsd4S3TS8KwSv8eNihI10NuY3eel23zofnZBVn10Rj4gRldBio7W/2aXup2jPexb/RexwIetUVuuDuVIsqBCQmzfoiar20KqaEDJ6VthkyoZaQjXTcK3bAy66+MZkocFWCf8RFscb3aeEllt6OuQ==
Received: from AS4P189CA0019.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::10)
 by AS2PR10MB6544.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:55f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Fri, 18 Dec
 2026 11:05:33 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5db:cafe::83) by AS4P189CA0019.outlook.office365.com
 (2603:10a6:20b:5db::10) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:53 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:29 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:24 +0100
Subject: [PATCH v9 09/14] usb: dwc2: keep legacy USB PHY suspend calls
 balanced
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-9-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F7:EE_|AS2PR10MB6544:EE_
X-MS-Office365-Filtering-Correlation-Id: e174f59c-4f35-4350-4f26-08df5cf6d617
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|36860700016|23010399003|1800799024|376014|11063799006|5023799004|56012099006|261009223027099003|13003099007|22082099003|18002099003|261102123227099003|261021123027099003|261022075727099003|10067099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Ex8vWvL58s4rlziuHdVba1OCgkLG9UyEuX8RkGiI/19XBLJr2SkXy5aItwv3zoKdR+AWtDDtOKwUAAR3ONQvWiC8AaSRK0Ti/tEzgKWl32Z3De6wwMfbq1+OmbBlb12n3Ts1leVu7pIqItK7IoItFPPEQ8VjNIbbG7joqU6AmPMmF+gQrbM8RVe9x1AH14ewPS4xE7OC/XrQNOvatGXdXpwBaoN330rcCMt6no4ffGl0cOg4CPaWk9bhJWOUVL0cpxl2brW0nM+fEvXnT4Ti4mwxhRbc5uvW3RDwyyfyNVTDNi8Ow+J7f+Jy2NhRh8mkiTUTQIdbcHaRfwvXrclbVXtihMRa9Z2Jc+Hw3nCH8fxhCm95LA9nN77T2RB/scjdgYUamp0ZdFxhyTbCUTw+MhbQ4OzDrxbQi7Yhele/V+nwWGv9Ms1qigE7VlQxNgkLu3mjml5TM5//SH5aqKD9nEi5/Jf24nwzttphkbMKGrM7RYJZXSk41mQ47H/XTq6wgS3UNS2uMfAKflckH9yw8tYj54KrCKfYiWGsFun/MVsfzw8Riktxk2hf3EmXMYd+KBfHwR8eiReXlqMpADMrRDNl060O0+nq+WtbhDKKWTovB/f0zH0Knb3sW6k/vJ+B6lQ3DjXGQGgryD71YU1YOw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(56012099006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D5pDH0D5u3rGxUzrUXHXRDUpGqdkdAcvIzNERQ976wvJNNURGyQdfjFNbb8EzO72p8ufMC/s0lItkDlwZzfevINcBi6/1iQ7e8a9R6UPHDEJ8KsYQSsTpFd2gPN/978KC1UkiueuCIO6yx+RmXBU0EvJBhCrQiiICFN41bLf14rqLouJF+1yOsvta3+LkVB+F+24RgT7QN2tKMHeA/kxtEH9cifw9TOvQLt+Tv5bY5UZaMIdg4rty2is82bYc25hSM9rjcci3h+KEwPh9/CzupukXJDyRk1N9IB34GSIX3UQzFUB1qEMbKKuQ/XbdLNJrnoi3vAHFUSEG8XoTk4SZI4FR6tlvfBP/IU+xtiPv1g2cdsR2L/mNWwHL/SoGcu53x+IssYIvd32oqe9NGWShSx3vWojqXxIreqik3BJdA4NUtYRKf+WSuGODcAJJn0x
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:33.2310
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e174f59c-4f35-4350-4f26-08df5cf6d617
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6544

_dwc2_hcd_suspend() only suspends the legacy USB PHY when it enters a
power saving mode, e.g. not when the bus is already suspended or no
device is connected. _dwc2_hcd_resume() doesn't check this and resumes
the PHY when nothing is connected. PHY drivers such as phy-generic don't
track their suspend state, so each unbalanced resume leaks a clock and
regulator reference.

Track the PHY suspend state, and only forward state changes to the PHY
driver with a new dwc2_uphy_set_suspend() helper. The state is only
updated when the PHY driver call succeeds. This also allows the
PHY to be resumed safely when the controller is recovered after register
loss, as done in subsequent patches.

Resume the PHY before shutting it down on low-level disable, so its state
is kept in sync across usb_phy_shutdown() and usb_phy_init().

Fixes: a2a23d3f9e6f ("usb: dwc2: host: enter hibernation during bus suspend")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Note: gadget partial power-down exit still doesn't resume the legacy PHY
suspended on USB suspend (IRQ context); left out of scope of this series.

Changes in v9:
- New patch to address Sashiko findings about unbalanced
  usb_phy_set_suspend() calls on the legacy USB PHY.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=9
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=10
---
 drivers/usb/dwc2/core.c      | 17 +++++++++++++++++
 drivers/usb/dwc2/core.h      |  3 +++
 drivers/usb/dwc2/core_intr.c |  3 +--
 drivers/usb/dwc2/hcd.c       |  4 ++--
 drivers/usb/dwc2/platform.c  |  1 +
 5 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/dwc2/core.c b/drivers/usb/dwc2/core.c
index 7b98c3e1338a..c6eb1bd4aacf 100644
--- a/drivers/usb/dwc2/core.c
+++ b/drivers/usb/dwc2/core.c
@@ -600,6 +600,23 @@ void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg)
 	}
 }
 
+/**
+ * dwc2_uphy_set_suspend() - Suspend or resume the legacy USB PHY
+ * @hsotg: Programming view of the DWC_otg controller
+ * @suspend: True to suspend the PHY, false to resume it
+ *
+ * Only forward state changes, as some PHY drivers don't track their suspend
+ * state and would otherwise unbalance their clock and regulator references.
+ */
+void dwc2_uphy_set_suspend(struct dwc2_hsotg *hsotg, bool suspend)
+{
+	if (IS_ERR_OR_NULL(hsotg->uphy) || hsotg->uphy_suspended == suspend)
+		return;
+
+	if (!usb_phy_set_suspend(hsotg->uphy, suspend))
+		hsotg->uphy_suspended = suspend;
+}
+
 /*
  * dwc2_enable_acg - enable active clock gating feature
  */
diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index d34d4f4941e2..9db8bb841011 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -886,6 +886,7 @@ struct dwc2_hregs_backup {
  * @reset_phy_on_wake:	Quirk saying that we should assert PHY reset on a
  *			remote wakeup.
  * @phy_off_for_suspend: Status of whether we turned the PHY off at suspend.
+ * @uphy_suspended:	Status of whether the legacy USB PHY is suspended.
  * @need_phy_for_wake:	Quirk saying that we should keep the PHY on at
  *			suspend if we need USB to wake us up.
  * @frame_number:       Frame number read from the core. For both device
@@ -1090,6 +1091,7 @@ struct dwc2_hsotg {
 	unsigned int reset_phy_on_wake:1;
 	unsigned int need_phy_for_wake:1;
 	unsigned int phy_off_for_suspend:1;
+	bool uphy_suspended;
 	u16 frame_number;
 
 	struct phy *phy;
@@ -1346,6 +1348,7 @@ int dwc2_phy_init(struct dwc2_hsotg *hsotg, bool select_phy);
 
 void dwc2_force_mode(struct dwc2_hsotg *hsotg, bool host);
 void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg);
+void dwc2_uphy_set_suspend(struct dwc2_hsotg *hsotg, bool suspend);
 
 bool dwc2_is_controller_alive(struct dwc2_hsotg *hsotg);
 
diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
index 1381b2a6b1e8..0c64bd72e975 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -567,8 +567,7 @@ static void dwc2_handle_usb_suspend_intr(struct dwc2_hsotg *hsotg)
 				udelay(100);
 
 				/* Ask phy to be suspended */
-				if (!IS_ERR_OR_NULL(hsotg->uphy))
-					usb_phy_set_suspend(hsotg->uphy, true);
+				dwc2_uphy_set_suspend(hsotg, true);
 				break;
 			case DWC2_POWER_DOWN_PARAM_HIBERNATION:
 				ret = dwc2_enter_hibernation(hsotg, 0);
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 32e2cc38d9ca..1aed3d082100 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4435,7 +4435,7 @@ static int _dwc2_hcd_suspend(struct usb_hcd *hcd)
 	/* Ask phy to be suspended */
 	if (!IS_ERR_OR_NULL(hsotg->uphy)) {
 		spin_unlock_irqrestore(&hsotg->lock, flags);
-		usb_phy_set_suspend(hsotg->uphy, true);
+		dwc2_uphy_set_suspend(hsotg, true);
 		spin_lock_irqsave(&hsotg->lock, flags);
 	}
 
@@ -4539,7 +4539,7 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 	 */
 	if (!IS_ERR_OR_NULL(hsotg->uphy)) {
 		spin_unlock_irqrestore(&hsotg->lock, flags);
-		usb_phy_set_suspend(hsotg->uphy, false);
+		dwc2_uphy_set_suspend(hsotg, false);
 		spin_lock_irqsave(&hsotg->lock, flags);
 	}
 
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 89777cd4c546..41e65363bb85 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -180,6 +180,7 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hsotg *hsotg)
 	int ret = 0;
 
 	if (hsotg->uphy) {
+		dwc2_uphy_set_suspend(hsotg, false);
 		usb_phy_shutdown(hsotg->uphy);
 	} else if (hsotg->plat && hsotg->plat->phy_exit) {
 		ret = hsotg->plat->phy_exit(pdev, hsotg->plat->phy_type);

-- 
2.43.0

