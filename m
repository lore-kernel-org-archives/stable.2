Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640644;
	b=w51mLP5+GyQlS91FO9CYvSRSjyOdpGDUoGbV7d+62Je1lQQvCbvhNNjJmC83N6sk0r75
	 BqkRTWFxevg/DsOUJ7x0DRmR21WiFwZkk6mx77NNUsQuHioYMzmVX6mVWIj3WzbQiD65x
	 sRUBD/VAc6JWji/80ZUn8OYcyfeJZ5eSpxYsUATdjYTB9S8muNj6KVx4FO7VjT8YYQTIn
	 qC0Feb4uxqIcGyu7EEZ2diYl9OGEEnhxcNjiX8fA9ukINsjUy9988pdqatmnEbvQWlEbW
	 C5aAEBUuCVfhCp+hwpeiF2CGy2b2OIFIKc+m10HxWt8fWsX7rPwxinhJifvMwGAz+Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640644;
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
	bh=xACO//MWragKXvsy/OuW9aA7muGSDEfyzAPodKsJIeg=;
	b=r5hevKwSPS0RuXPCyqFTZ32894J5iOGxnaOsCIqCUZofeYooMtYoxSiYWBOWdK3LBQiD
	 94w1qtEhbMdfXDowmrCpQafQtfEYhZ/TzlBgXFehPy3DthDWesGuuZeFx0BO3atMdOI2H
	 28zGScrzvKrRG5DEsw9L9ifl4WIB4I5br2qzCFLxxIGK7JlLCKTGeHmfr6bInGXr4xe9z
	 MbDONCtboFcQk9yeUE5nOJUQEq+HKCpXMVe0nqdrYWSqKzphDIscGtOercOq2K25f9Hso
	 nHHS6K2weIoeGzanduVj07UidryAxrwSfCeAjtOoAOJWc2AgZE66JUuMYDWkKUZxdxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=C6ShaGWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.58
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013058.outbound.protection.outlook.com [40.107.162.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F7B606A6A8;
	Mon,  7 Dec 2026 10:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F7B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=C6ShaGWL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s+qlBPIyIIw7jkPs7Z759l+N7AdPZ9W7+zHa9BiocvHbbCnPpulMASmsYRMvcw266Plj09lX+4PIS7XIRLrjR1YZLZPJy6eNNnVlPDV3Y7pbwYKr6zhjpDZZD5kJW6uzOPKk+9pkiP2Xf7YsZ33D98YXbro3VTxdt/MEm4tpNmoOkcFqF9ayjkXIFAxJtvNYfoByD0nd36MFVUJtiQjOTuTtj5UNvBb64ruJaSeG+MqkUaiVgfD3Mt+03mKZYh9L/8dGNcEWcNPvFaYfSi+xC4W7co1vMDXbqbMOcAqkSuz4N0lOlruFYmWFFV6NfHrcsEYHjcgGRA9jiBE6UZxNlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xACO//MWragKXvsy/OuW9aA7muGSDEfyzAPodKsJIeg=;
 b=F4zh8uUFpTO7g+EqVh6H8Pvvzi/ZriFW9DIBSmFmHAklZZDoHN6Tz14vhmTco6usCk8s2ayJM6lrP+ByyLzhHbRUlixVOtsAg8Q6UZ2x69UcIr7dFkQscWcaY6YPTab+8+tD44bU8zbrFv2xa8R8WY4scjyQrFfKfqdBsyDvJRSRLcGT0m1ac9yA/pDPgTNo/4P6SPVAoeWpvPrKYXjfWheMAk3ubXH16Whu8YhbkhnMFlGQqR7D+Ekdx1Lo+B0VofXibG1oT1idVNHA7Neo+3Va6LsssMu77y7/pVYLvhgiAAdbcLSfZv/ZlDpjQDaDv1mgjnJw/KbmiilbaPc5dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xACO//MWragKXvsy/OuW9aA7muGSDEfyzAPodKsJIeg=;
 b=C6ShaGWL+MScmjcwtYwCCeWYM9hww5zX+rxdrLgqhjSnIMmdltZur+cMP1o9CdwOApL0pATludhNnhoqxcbICunnGe4czMOxkRivsxiZsqPPCsVvImecWA4IoeoaJdtXLDDV8KgTlXxTn8XFjf3aLTpJsCBsnpra0T4jVyW4PpLy2I6bIxlaRH+d28FTB2Sdvkf0NONP8eKWkfRrQ1If2WrdcbqvdozCz+5ZRjp/9ZSya7CIF013I53rUYTKo+mCF9yW0KIsxfPMwR5hT7C2lLk87JlKQWP7IXJb9Kb+0rZUgiMRNgagDJpnrETU66KI+V0vaYTc1KRVQjDZ8gXleQ==
Received: from FR4P281CA0172.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::19)
 by DUZPR10MB260918.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:5bd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:36 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::1a) by FR4P281CA0172.outlook.office365.com
 (2603:10a6:d10:b7::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:38 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:14 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:12 +0100
Subject: [PATCH v7 09/12] usb: dwc2: clean up old role on mode change
 during suspend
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-9-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|DUZPR10MB260918:EE_
X-MS-Office365-Filtering-Correlation-Id: 9230b244-2408-46e0-ae0c-08df544feca6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|7416014|23010399003|82310400026|10067099003|56012099006|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	GaY2hKqHzaTDPgy/N14en7KwyOrM+Rzu2Lk6xv8QaGHGq7IKJxEpSMH5lDotzm1kH/xUGJCiaHwOF08qzyCjI5CY1f2s+NbxZRmorTbooOKdEFwU2yEj2FS79BPVPg82PrElAQ1qPahRlip8vEc7Dhp1rC5kchMAgdNPEMcL3adRX2C0E3nYsO42lBuMdxd7jftRADg10VZU2Dp7QCYb8/PL2hne1U3FEWOG7vIWBNhwPnE28r7DSWsoCogI0CFio0NOTqRgZYMgVME8cZ3fL8esHpnMfi5Fkou+H8xb84FF2mG86DB+FGr1pkuLNTQngNIVQrOn242bQPAX5qUKqTziaZnKqSgokxFZEjE7cpNmzgvitsGYHg7Ev53i/edZDbSScC14eTqpLb7Y0+oaIAPgShsrkmxniXVHu31ptw9tclH5l9BsCE/KljbwnZodU8WMKinNHdFjQvvJpCLnR4g4Zm2KbHZuPCuy++LPLarDpkDeozOmc84AFIdvMqGZvt45y7VOXk26w4EagxxwR0KZwQ0snemzqCNhPZxTI00Ohp51NVC+6s+uUOz9cnorD2XeyzYnUAAUMLRconR993T7PSapRfVyCIpH0IiRoqqyDhtL/DE1fcgnaNfqMcIh9xcsPhSYzAlJoM0MSx6s6Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iZCI5Ws0Yo81EOVYSVCxEMLiitoKwsUxvcVNh6xSRL9csIAquEb+RIISEjnh9yr3UFiI/IlH6kYFJS2UNkVMo10ngkUYQ5OnmyroNcViD1pM2F8p8Yn5zMwUqQN6q2gSorIobeSl483gGM3jpJkDFKiBGX4+Dj/UJ+71XLVgb5V99Tigx6JdxG4t5PeCoxnD5RjVaTUmay1+vHi4TPLFOIPAHc3KBBjlpcD0JAUQ0jf0rUAIIMbhTnfSAYAGK6mdTJZ6A7f78ou1ZIXKObveW6jC1D7ufY/6lHRky2Uhb7LWEedh0SXgr5yNGZ8+rfT5j6zaSXOTk8IJplM0Ac15RTMIzuiEHvQVxc+j+B4RS0vZinG8qLobRi9Z8e8uSk4OlD3N0yxfM8AjM37ArG2vYQQikdwpYiGQRulN6Bw1mI687B/FpXeQVd+VVZjo/T69
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:35.8989
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9230b244-2408-46e0-ae0c-08df544feca6
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB260918

If the power domain is off during system suspend and the OTG ID pin
changes meanwhile, dwc2_resume() reinitializes the controller in its new
mode without cleaning up the role that was active before suspend. Events
that occurred while the controller was unpowered cannot be relied on to
report the role change.

When the core was in device mode at suspend and resumes in host mode, the
gadget driver is never told about the disconnect and gadget state stays
stale. When it was in host mode and resumes in device mode, URBs and host
flags stay as they were and the external VBUS supply is left enabled.

Record the mode in dwc2_suspend(). On register loss with dr_mode otg,
compare it with the mode after resume. If it differs, clean up the old
role before the usual register-loss initialization:

- device to host: set op_state to host, disconnect the gadget, clear stale
  state and the FIFO map, and set the speed to unknown. Allow software-only
  endpoint cleanup during the disconnect callback, without accessing
  endpoint registers that are unusable in host mode.
- host to device: fail pending URBs, clear stale state, make the HCD
  accessible and release VBUS before initializing the core and resuming
  the gadget.

This addresses the second finding of the Sashiko review of "usb: dwc2:
fix recovery after PM domain off".

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-usb/sashiko-outbox-219256@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v7:
- Set op_state to host before disconnecting the gadget, so synchronous
  usb_ep_disable() callbacks do not access device endpoint registers.
- Allow software-only endpoint cleanup during gadget recovery.
- Clean up the old role before the common register-loss reinitialization
  path; reuse dwc2_hcd_restore() for host recovery.

Changes in v6:
- New patch added since Sashiko finding
---
 drivers/usb/dwc2/core.h     |  8 ++++++++
 drivers/usb/dwc2/gadget.c   | 29 +++++++++++++++++++++++++++++
 drivers/usb/dwc2/hcd.c      | 22 ++++++++++++++++++++++
 drivers/usb/dwc2/platform.c | 13 ++++++++++++-
 4 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 2793ffaf7e60..43aef0764291 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -877,6 +877,8 @@ struct dwc2_hregs_backup {
  * @reset_phy_on_wake:	Quirk saying that we should assert PHY reset on a
  *			remote wakeup.
  * @phy_off_for_suspend: Status of whether we turned the PHY off at suspend.
+ * @suspended_in_device_mode: True if the core was in device mode at suspend.
+ * @recovering_gadget: True while disconnecting after register loss.
  * @need_phy_for_wake:	Quirk saying that we should keep the PHY on at
  *			suspend if we need USB to wake us up.
  * @frame_number:       Frame number read from the core. For both device
@@ -1078,6 +1080,8 @@ struct dwc2_hsotg {
 	unsigned int reset_phy_on_wake:1;
 	unsigned int need_phy_for_wake:1;
 	unsigned int phy_off_for_suspend:1;
+	unsigned int suspended_in_device_mode:1;
+	unsigned int recovering_gadget:1;
 	u16 frame_number;
 
 	struct phy *phy;
@@ -1425,6 +1429,7 @@ void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_remove(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2);
 int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost);
+void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg);
 int dwc2_gadget_init(struct dwc2_hsotg *hsotg);
 void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
 				       bool reset);
@@ -1462,6 +1467,7 @@ static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
+static inline void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
 static inline void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
@@ -1512,6 +1518,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
 int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
+void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1541,6 +1548,7 @@ static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 { return 0; }
 static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
 { return 0; }
+static inline void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 1938abb4164e..02fe26f29b97 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -4341,6 +4341,9 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	}
 
 	if (hsotg->op_state != OTG_STATE_B_PERIPHERAL) {
+		/* After register loss, only software state needs cleanup. */
+		if (hsotg->recovering_gadget)
+			goto cleanup;
 		dev_err(hsotg->dev, "%s: called in host mode?\n", __func__);
 		return -EINVAL;
 	}
@@ -4362,6 +4365,7 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	/* disable endpoint interrupts */
 	dwc2_hsotg_ctrl_epint(hsotg, hs_ep->index, hs_ep->dir_in, 0);
 
+cleanup:
 	/* terminate all requests with shutdown */
 	kill_all_requests(hsotg, hs_ep, -ESHUTDOWN);
 
@@ -5252,6 +5256,31 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bool lost)
 	return 0;
 }
 
+/**
+ * dwc2_hsotg_role_lost - drop gadget state after a role change in suspend
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * The core came back from register loss in host mode while the gadget was
+ * active at suspend. Disconnect the gadget and clear stale software state
+ * without touching the endpoint registers, which are not usable in host mode.
+ * The op_state is set to host first, so the gadget driver can't access them
+ * either from its disconnect callback (e.g. usb_ep_disable()).
+ */
+void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	hsotg->op_state = OTG_STATE_A_HOST;
+	hsotg->recovering_gadget = 1;
+	dwc2_hsotg_disconnect(hsotg);
+	hsotg->recovering_gadget = 0;
+	dwc2_clear_fifo_map(hsotg);
+	hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+	dwc2_clear_lost_state(hsotg);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+}
+
 /**
  * dwc2_backup_device_registers() - Backup controller device registers.
  * When suspending usb bus, registers needs to be backuped
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index bb061aa52bb9..da0fc9aaacc7 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2377,6 +2377,28 @@ int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
+/**
+ * dwc2_hcd_role_lost - drop host state after a role change in suspend
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * The core came back from register loss in device mode while the host was
+ * active at suspend. Fail pending URBs, release VBUS and clear stale software
+ * state so the host can be started again on the next role switch.
+ */
+void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg)
+{
+	struct usb_hcd *hcd = dwc2_hsotg_to_hcd(hsotg);
+	unsigned long flags;
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_hcd_disconnect(hsotg, true);
+	dwc2_clear_lost_state(hsotg);
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	dwc2_vbus_supply_exit(hsotg);
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 96c4dbc0f491..425d801a95e6 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -657,6 +657,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		return 0;
 
 	is_device_mode = dwc2_is_device_mode(dwc2);
+	dwc2->suspended_in_device_mode = is_device_mode;
 	if (is_device_mode)
 		dwc2_hsotg_suspend(dwc2);
 
@@ -705,7 +706,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 static int __maybe_unused dwc2_resume(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
-	bool lost;
+	bool lost, role_changed;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
@@ -757,7 +758,17 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	 * controller must be reinitialized.
 	 */
 	lost = !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
+	role_changed = lost && dwc2->dr_mode == USB_DR_MODE_OTG &&
+		       dwc2->suspended_in_device_mode != dwc2_is_device_mode(dwc2);
 	if (lost) {
+		if (role_changed) {
+			/* Clean up the old role before initializing the new one. */
+			if (dwc2->suspended_in_device_mode)
+				dwc2_hsotg_role_lost(dwc2);
+			else
+				dwc2_hcd_role_lost(dwc2);
+		}
+
 		if (dwc2_is_host_mode(dwc2))
 			ret = dwc2_hcd_restore(dwc2);
 		else if (dwc2->dr_mode != USB_DR_MODE_PERIPHERAL)

-- 
2.43.0

