Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830170;
	b=QAHPd3++M4yPp9ndJck7CXTzWug6hRD7xUn3FpEJRHSxZYR3DguqZL/cv/2+b2hesHC9
	 dLVP2rkxvXgvBumqeEppzfYtrMyz2pqon1sRoQsAl2hHCI/sOQoWzdKeOCjsZnfAGyqi9
	 w/zrnR2WxVxGq+NgiTsivK4i3uagVQSZAYliHOgSOxta2aeSVqGjXwfAK4L2b9Wm9934g
	 KU+rFZanyJUXuhtmeY091C8IGqOhha4zi9P0WtM5fI8ggWD7UD6JgKngvsaMhboGjwxqb
	 aZG2Nd1vY3DJsgOhzrPbNF1INehc1pdBsPVy+wsl2FYWjitXEBECjADr65O0vQdudRA==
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
	bh=6ao8j/kPBqerV6sNiLkXSqZuIQSdhZVu1W0mvjK/Qc0=;
	b=FgXwvcoHQnF4RQ0hn7hxkF5KBBWGouvq5htoU2Sb/7Glk8/oFMf5+JocqBA1HAvCxWiN
	 /Q1AgITgbX5SBcG2VX/SNthIh68qtDD7DFqXTqsmarF5ikBAxLLgECkESZC9BsOTNre9s
	 oq//wn4jvWSQwUZWsijTnhmt7PzLfrMhwPmtDyubJ9HKMPN/3YhQFQS1V0NhQNcZg0xln
	 kxXdFl7NjPM/Hfahj9jzj9Klwz0pDg4CpuuMafARMBvhMUaHFoBgfFJ3A3tSOT8Ht5s52
	 TILN4DNsrcztKv8pxOYOcsD/iHvuZGyNbQNNIJPIa7xF8fACaTOM5ckm9F7EoLEeinA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jEJ5bVRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013044.outbound.protection.outlook.com [52.101.72.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE22606A33F;
	Wed,  9 Dec 2026 15:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE22606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jEJ5bVRM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YGG465Pw1Q8u4Nlj9SlkQ9tmaKuwkHZGaOjTN2PvjGMzUwt2bn5KeOrvZmOa3NUcKtElx/xT6rkuh+A+lgOdxyYEb+Uf9irD8u8nGCZlWbsdSa5/ZkacwxS4iFnNLv8eYkM9/clz0Wu4qhrMBXNUeRTx1YFdY2txM9bbXtwgYfxXBFF8P0O+TIL2+ccFejt+YtQuGRfzrwl6M9tVJEBm4jQLvfFZ6vghl+njUXVyglrxyYtPjAbLnG4bC6N3LL4hg+hCmF4+9a41jwvG4TCY2uvF9hnSlQqiRYNQPRWCFl13lrFU/rWDVs8RKQ/DpjtmvgITWPcq7nEckbXTMMWr1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ao8j/kPBqerV6sNiLkXSqZuIQSdhZVu1W0mvjK/Qc0=;
 b=JECkCcuQrJWz/LfWC+TXxSLoVCv8qYnVr6VrimxN6k+vFZwUYRsc4mpi7uFHruy3Ft3YTZOzvN2sQmWahPXxQ6jBaNC/WHVzgYIxuCRhMFoRhY/3T/pTDaDAlE0E+ECjrZfOQsI0TBmSSLYP1Hi12XXc/3iI75m+Hmhq0XC8CNZk1nW2LXbJ4IseKluG5yqiowgqfyD3jFvnwOIivDe1iQ8q7TjCKVSo/CCCTyocRgmxmZFyySGXS1+opYonoX4zRXd597mZyVbIJoyKacmKTUO3n/YOZliydsGUsMWlHhCwC0+i0iHxHmNT/cQBt4WFi18W5uEY+80KbqHFkOtmrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ao8j/kPBqerV6sNiLkXSqZuIQSdhZVu1W0mvjK/Qc0=;
 b=jEJ5bVRMp95y3a9L+ytRAfczlVrdl2g9UkGmOpjW102jaS8A8VmxP9E26BVrijyOvCtOOcs4So+p4iZRm25GGVKPSt76TQ3Q7AtQIfIFf2aGkIekz2FslY0PjeIfr1eQHMWMyE6MWr8ATJUPMNovF05Tf1zevYjcisb1U0W1ZTlJ4cr86HidyS3GOUb9lbLz7iS7lh4sDD2MM/wPaxJ/zdP+MXlSO07/4vKphNWfN/lBCD8w2IdIJ/W8fM9bjfCAr9xbdJgbX1RNjS3z2CIgiLxa1JYRqvnUltlBFouTq7s6KJWLteFgvlmzUTmEoEbpwnqA35T26SSe+HY1DQFFQQ==
Received: from AS9P250CA0018.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:532::21)
 by PA2PR10MB8509.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:425::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:29:21 +0000
Received: from AM1PEPF000C1AD8.eurprd02.prod.outlook.com
 (2603:10a6:20b:532:cafe::6f) by AS9P250CA0018.outlook.office365.com
 (2603:10a6:20b:532::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1AD8.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:21 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:31 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:20 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:08 +0100
Subject: [PATCH v8 13/14] usb: dwc2: platform: fix stm32mp15 detection
 logic power management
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-13-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD8:EE_|PA2PR10MB8509:EE_
X-MS-Office365-Filtering-Correlation-Id: f1c5f636-c8fa-49a1-4295-08df5609328a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|7416014|376014|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	8AyXn/6/b6seNv7WkoBnsGavbqCE43gfDq2N2PEIBRznhn7cqlToG6e/RZXehpC9cOsX86aesp4trrQQ0mMvV8OAqCLzJAbam/SGxMZArZauuFMiZJQt15JMZk19Jab7aBf5N0iN9gm2g/wtmoQNMYOQHaqjMZmSjyKgkKY40mSLY12xG95akcL7AU5kIwYOIF/j60d6vRaTWnUSBjuiq6bQ4JOM+wEgyA38FFc6TBEa/GaYT50MH51fYpnQluLjnYZpb1JmhcG5rjBI+44DVkwzqY8hmRCY4PkfpxZtMvCdpAAhGKh2w2GNGQoh6GnnG0ZSIoU4yStAgiu93SIHL4+QPWX8GZm9FukAWQotwvq7izY9PKNyC/y87bh1GY/IxRB0QC76ZkYihJeQflYJKT4up9lM/qI3WBsE8MMwJii7T7X0MAZDGfNrVpvOQ99IA2EXhPAVZBkDRaEdfRKaahIp7bR5F1WWiIlmAequH2AXiBchc89Umc3DLwkkOtZUmRYHnmRJwEpO/G8ZPjwrVQf2QbbF9dHGUiGFJaWd2duriyYBwf2HOvJwv12KMuh2S/wAv0hviIYjc5QNImqHyxVquJ4fDnEG8ctNKN8geKjQFNxxgxzznNq71WZ+kn51ooRySKOREL5MoLKgVODzId+Mvlnp7UiFSGor5bEYmpBEPerwJIg5R4nBEAyGcodYsccfGd+gjZc2Pw0KN763dw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(7416014)(376014)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wweTNc5GaN1BwcYQ1ARralm/+Rqtpsh8HBZFWaCccY9hiOEMR6kA4sCGIUxkJBPaCfJQ/vx4HY8uvkHOEuni3Ehgr1QFV6s0dDzpV7dGKz9mtbw2i23fOqJMFXNqVDrUB6MeJ7yxqz7Wc8IYoQ015L9FActw69j3JCF2a2E9wm0wCJiNQ/wKlrtIMu2gNjGdlL7lUAZsg6dWaFCTIC7MjMNZXuUlvI2DkWPMfmzQiBF1FH2b40u6GpSlkuNju+nMX3lmBzzxge9MNNSagdOXqbR4kb/lC9O/ggLR4Td5rdRESkyqc3ccW/9UKKMstG3z1a5FuxugFJS7UdvWw/DKwJvUIe8iaL+GpQQgNEAzaEw5tXBMn1BVvRxMaxL3nFS3frjdVRU8/8Dd/pNoPXwu+hfofjqwLXqzxd0N+rQCwFk+LXH2hqhHB0wAnccFXNfV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:21.1711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1c5f636-c8fa-49a1-4295-08df5609328a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8509

On stm32mp15, the STM32 detection logic can remain enabled even though
the other hardware resources are disabled during probe in peripheral
mode:
    /* Gadget code manages lowlevel hw on its own */
    if (hsotg->dr_mode == USB_DR_MODE_PERIPHERAL)
        dwc2_lowlevel_hw_disable(hsotg);

When entering system low power, the detection logic resources would then
remain enabled because dwc2_suspend() checks:
    if (!dwc2->ll_hw_enabled)
        return 0;

If the stm32mp15 enters standby, the register contents can be lost and
not restored, leaving dwc2 unusable. This can happen when no gadget
driver has been bound.

Move the STM32 detection logic enable/disable procedures into dedicated
dwc2_stm32_hw_[enable/disable]() routines and call them from the
__dwc2_lowlevel_hw_[enable/disable]() routines.

Factorize the probe code by replacing regulator_enable() and GGPIO
register access with a call to dwc2_stm32_hw_enable(). The earlier
dwc2_lowlevel_hw_enable() call during probe cannot do this because
activate_stm_id_vb_detection is only known after dwc2_init_params() runs
and the usb33d supply is acquired.

Track VBUS/ID detection state in stm32_id_vb_detection_enabled so it
is disabled only after successful enablement.

Fixes: 2b94b054ac49 ("usb: dwc2: fix hang during suspend if set as peripheral")
Fixes: a415083a11cc ("usb: dwc2: add support for STM32MP15 SoCs USB OTG HS and FS")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Enable STM32 detection before restoring the role-switch overrides.

Changes in v5:
- rebased on ("usb: dwc2: restore peripheral mode on low-level enable")
  intended to address sashiko comment "usb: dwc2: missing forced mode
  restore in dwc2_stm32_hw_enable()"

Changes in v4:
- Track successful STM32 ID/VBUS detection enablement with
  stm32_id_vb_detection_enabled, avoiding an invalid regulator disable
  during probe error cleanup, as reported by Sashiko.

Changes in v3:
- Roll back if regulator_disable() fails in dwc2_stm32_hw_disable(), as
  reported by Sashiko.
- Add a note in response to Sashiko's v2 review.

Changes in v2:
- Fix the probe error path if devm_regulator_get() or
  dwc2_stm32_hw_enable() fails, as reported by Sashiko.
- Describe the hardware-disable error handling in the commit message.

Notes:
- If STM32 detection disable fails, its state is restored and low-level
  disable returns without releasing the remaining resources. Existing PHY
  shutdown errors similarly stop cleanup. Broader disable-error handling,
  including callers that ignore errors, is outside this patch and should
  be addressed separately.
- In host mode with remote wakeup enabled and a descendant enabled to
  wake the system, phy_off_for_suspend is false. The STM32 power domain
  is not expected to turn off, so registers should not be lost.
---
 drivers/usb/dwc2/core.h     |   2 +
 drivers/usb/dwc2/platform.c | 185 ++++++++++++++++++++++++++------------------
 2 files changed, 112 insertions(+), 75 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 8ffe6828e997..6e5d973eec75 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -878,6 +878,7 @@ struct dwc2_hregs_backup {
  *			remote wakeup.
  * @phy_off_for_suspend: Status of whether we turned the PHY off at suspend.
  * @suspended_in_device_mode: True if the core was in device mode at suspend.
+ * @stm32_id_vb_detection_enabled: True if STM32 ID/VBUS detection is enabled.
  * @need_phy_for_wake:	Quirk saying that we should keep the PHY on at
  *			suspend if we need USB to wake us up.
  * @frame_number:       Frame number read from the core. For both device
@@ -1080,6 +1081,7 @@ struct dwc2_hsotg {
 	unsigned int need_phy_for_wake:1;
 	unsigned int phy_off_for_suspend:1;
 	unsigned int suspended_in_device_mode:1;
+	bool stm32_id_vb_detection_enabled;
 	u16 frame_number;
 
 	struct phy *phy;
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index a719dfce3adc..e919adb03ee7 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -91,6 +91,95 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
+static void dwc2_stm32_hw_activate_id_vb_detection(struct dwc2_hsotg *hsotg)
+{
+	unsigned long flags;
+	u32 ggpio, gotgctl;
+
+	ggpio = dwc2_readl(hsotg, GGPIO);
+	ggpio |= GGPIO_STM32_OTG_GCCFG_IDEN;
+	ggpio |= GGPIO_STM32_OTG_GCCFG_VBDEN;
+	dwc2_writel(hsotg, ggpio, GGPIO);
+
+	/* ID/VBUS detection startup time */
+	usleep_range(5000, 7000);
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	/* Remove overrides when resuming from the disable */
+	gotgctl = dwc2_readl(hsotg, GOTGCTL);
+	gotgctl &= ~GOTGCTL_DBNCE_FLTR_BYPASS;
+	gotgctl &= ~(GOTGCTL_BVALOEN | GOTGCTL_AVALOEN |
+		     GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL);
+	dwc2_writel(hsotg, gotgctl, GOTGCTL);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+}
+
+static int dwc2_stm32_hw_enable(struct dwc2_hsotg *hsotg)
+{
+	int ret;
+
+	/* params are only known, once dwc2_init_params() has been probed */
+	if (!hsotg->params.activate_stm_id_vb_detection)
+		return 0;
+
+	if (hsotg->stm32_id_vb_detection_enabled)
+		return 0;
+
+	ret = regulator_enable(hsotg->usb33d);
+	if (ret)
+		return ret;
+
+	dwc2_stm32_hw_activate_id_vb_detection(hsotg);
+	hsotg->stm32_id_vb_detection_enabled = true;
+
+	return 0;
+}
+
+static int dwc2_stm32_hw_disable(struct dwc2_hsotg *hsotg)
+{
+	unsigned long flags;
+	u32 ggpio, gotgctl;
+	int ret;
+
+	if (!hsotg->stm32_id_vb_detection_enabled)
+		return 0;
+
+	/*
+	 * Need to force the mode to the current mode to avoid Mode
+	 * Mismatch Interrupt when ID detection will be disabled.
+	 */
+	dwc2_force_mode(hsotg, !dwc2_is_device_mode(hsotg));
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	gotgctl = dwc2_readl(hsotg, GOTGCTL);
+	/* bypass debounce filter, enable overrides */
+	gotgctl |= GOTGCTL_DBNCE_FLTR_BYPASS;
+	gotgctl |= GOTGCTL_BVALOEN | GOTGCTL_AVALOEN;
+	/* Force A / B session if needed */
+	if (gotgctl & GOTGCTL_ASESVLD)
+		gotgctl |= GOTGCTL_AVALOVAL;
+	if (gotgctl & GOTGCTL_BSESVLD)
+		gotgctl |= GOTGCTL_BVALOVAL;
+	dwc2_writel(hsotg, gotgctl, GOTGCTL);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	ggpio = dwc2_readl(hsotg, GGPIO);
+	ggpio &= ~GGPIO_STM32_OTG_GCCFG_IDEN;
+	ggpio &= ~GGPIO_STM32_OTG_GCCFG_VBDEN;
+	dwc2_writel(hsotg, ggpio, GGPIO);
+
+	ret = regulator_disable(hsotg->usb33d);
+	if (ret) {
+		dwc2_stm32_hw_activate_id_vb_detection(hsotg);
+		dwc2_force_dr_mode(hsotg);
+		return ret;
+	}
+
+	hsotg->stm32_id_vb_detection_enabled = false;
+
+	return 0;
+}
+
 static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
 {
 	if (hsotg->hibernated &&
@@ -150,6 +239,10 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 	if (ret)
 		goto err_dis_clk;
 
+	ret = dwc2_stm32_hw_enable(hsotg);
+	if (ret)
+		goto err_dis_phy;
+
 	if (hsotg->dr_mode == USB_DR_MODE_PERIPHERAL &&
 	    !dwc2_in_power_down(hsotg)) {
 		/*
@@ -162,6 +255,16 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
 
 	return 0;
 
+err_dis_phy:
+	if (hsotg->uphy) {
+		usb_phy_shutdown(hsotg->uphy);
+	} else if (hsotg->plat && hsotg->plat->phy_exit) {
+		hsotg->plat->phy_exit(pdev, hsotg->plat->phy_type);
+	} else {
+		phy_power_off(hsotg->phy);
+		phy_exit(hsotg->phy);
+	}
+
 err_dis_clk:
 	if (hsotg->clk)
 		clk_disable_unprepare(hsotg->clk);
@@ -197,6 +300,10 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hsotg *hsotg)
 	struct platform_device *pdev = to_platform_device(hsotg->dev);
 	int ret = 0;
 
+	ret = dwc2_stm32_hw_disable(hsotg);
+	if (ret)
+		return ret;
+
 	if (hsotg->uphy) {
 		usb_phy_shutdown(hsotg->uphy);
 	} else if (hsotg->plat && hsotg->plat->phy_exit) {
@@ -377,9 +484,6 @@ static void dwc2_driver_remove(struct platform_device *dev)
 
 	dwc2_drd_exit(hsotg);
 
-	if (hsotg->params.activate_stm_id_vb_detection)
-		regulator_disable(hsotg->usb33d);
-
 	if (hsotg->ll_hw_enabled)
 		dwc2_lowlevel_hw_disable(hsotg);
 }
@@ -573,33 +677,23 @@ static int dwc2_driver_probe(struct platform_device *dev)
 		goto error;
 
 	if (hsotg->params.activate_stm_id_vb_detection) {
-		u32 ggpio;
-
 		hsotg->usb33d = devm_regulator_get(hsotg->dev, "usb33d");
 		if (IS_ERR(hsotg->usb33d)) {
 			retval = PTR_ERR(hsotg->usb33d);
 			dev_err_probe(hsotg->dev, retval, "failed to request usb33d supply\n");
 			goto error;
 		}
-		retval = regulator_enable(hsotg->usb33d);
+		retval = dwc2_stm32_hw_enable(hsotg);
 		if (retval) {
-			dev_err_probe(hsotg->dev, retval, "failed to enable usb33d supply\n");
+			dev_err_probe(hsotg->dev, retval, "dwc2_stm32_hw_enable failed\n");
 			goto error;
 		}
-
-		ggpio = dwc2_readl(hsotg, GGPIO);
-		ggpio |= GGPIO_STM32_OTG_GCCFG_IDEN;
-		ggpio |= GGPIO_STM32_OTG_GCCFG_VBDEN;
-		dwc2_writel(hsotg, ggpio, GGPIO);
-
-		/* ID/VBUS detection startup time */
-		usleep_range(5000, 7000);
 	}
 
 	retval = dwc2_drd_init(hsotg);
 	if (retval) {
 		dev_err_probe(hsotg->dev, retval, "failed to initialize dual-role\n");
-		goto error_init;
+		goto error;
 	}
 
 	if (hsotg->dr_mode != USB_DR_MODE_HOST) {
@@ -669,9 +763,6 @@ static int dwc2_driver_probe(struct platform_device *dev)
 error_drd:
 	dwc2_drd_exit(hsotg);
 
-error_init:
-	if (hsotg->params.activate_stm_id_vb_detection)
-		regulator_disable(hsotg->usb33d);
 error:
 	if (hsotg->ll_hw_enabled)
 		dwc2_lowlevel_hw_disable(hsotg);
@@ -694,37 +785,6 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 
 	dwc2_drd_suspend(dwc2);
 
-	if (dwc2->params.activate_stm_id_vb_detection) {
-		unsigned long flags;
-		u32 ggpio, gotgctl;
-
-		/*
-		 * Need to force the mode to the current mode to avoid Mode
-		 * Mismatch Interrupt when ID detection will be disabled.
-		 */
-		dwc2_force_mode(dwc2, !is_device_mode);
-
-		spin_lock_irqsave(&dwc2->lock, flags);
-		gotgctl = dwc2_readl(dwc2, GOTGCTL);
-		/* bypass debounce filter, enable overrides */
-		gotgctl |= GOTGCTL_DBNCE_FLTR_BYPASS;
-		gotgctl |= GOTGCTL_BVALOEN | GOTGCTL_AVALOEN;
-		/* Force A / B session if needed */
-		if (gotgctl & GOTGCTL_ASESVLD)
-			gotgctl |= GOTGCTL_AVALOVAL;
-		if (gotgctl & GOTGCTL_BSESVLD)
-			gotgctl |= GOTGCTL_BVALOVAL;
-		dwc2_writel(dwc2, gotgctl, GOTGCTL);
-		spin_unlock_irqrestore(&dwc2->lock, flags);
-
-		ggpio = dwc2_readl(dwc2, GGPIO);
-		ggpio &= ~GGPIO_STM32_OTG_GCCFG_IDEN;
-		ggpio &= ~GGPIO_STM32_OTG_GCCFG_VBDEN;
-		dwc2_writel(dwc2, ggpio, GGPIO);
-
-		regulator_disable(dwc2->usb33d);
-	}
-
 	if (dwc2->ll_hw_enabled &&
 	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
@@ -754,31 +814,6 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	if (dwc2_in_power_down(dwc2))
 		return 0;
 
-	if (dwc2->params.activate_stm_id_vb_detection) {
-		unsigned long flags;
-		u32 ggpio, gotgctl;
-
-		ret = regulator_enable(dwc2->usb33d);
-		if (ret)
-			return ret;
-
-		ggpio = dwc2_readl(dwc2, GGPIO);
-		ggpio |= GGPIO_STM32_OTG_GCCFG_IDEN;
-		ggpio |= GGPIO_STM32_OTG_GCCFG_VBDEN;
-		dwc2_writel(dwc2, ggpio, GGPIO);
-
-		/* ID/VBUS detection startup time */
-		usleep_range(5000, 7000);
-
-		spin_lock_irqsave(&dwc2->lock, flags);
-		gotgctl = dwc2_readl(dwc2, GOTGCTL);
-		gotgctl &= ~GOTGCTL_DBNCE_FLTR_BYPASS;
-		gotgctl &= ~(GOTGCTL_BVALOEN | GOTGCTL_AVALOEN |
-			     GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL);
-		dwc2_writel(dwc2, gotgctl, GOTGCTL);
-		spin_unlock_irqrestore(&dwc2->lock, flags);
-	}
-
 	if (dwc2->dr_mode != USB_DR_MODE_PERIPHERAL)
 		dwc2_resume_mode(dwc2);
 

-- 
2.43.0

