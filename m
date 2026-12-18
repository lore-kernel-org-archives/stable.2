Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591933;
	b=ER6M/vcf+FwIhIZSCfWtyGr+evhkjzJLDexAHMLrbHV7j9Ou5WVz/qo49mwN6u4h4veo
	 JTJp6kqxLbY317a5PZh4JMVT0sYoY5/m33DbT6RP1qWEtrQIH3Xt7GB0sJh+WwlOslhcQ
	 s2mhaXjyIpESLGVwfg1ET55DWmRAWoS0q2/KxezUM5nArrtGro7dEsErzWyiIHMQPkmL8
	 NC9ELRrQljSfFbU+ItEAxV13JZrs6D6/l8BI5MKfYXLia4CTtYibrLcWyQx2D5oKuLd2B
	 s+DKJhYzcg6eWoRwB1BnmSzfAAP9jWqKDkyGNxjzfb4qDxEcuIFWmCWI+wfx8wDrYYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591933;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=//jUU37fgkkugV6FMJeXu9XhN7bd0GhWleGm3OzC9cw=;
	b=a3Q97fFXVrxMcdmJxU3F7JZwkvU7W/LnC1T+A+YqelydCUVTaQKNBoVek1HfcllzRouk
	 93xFglCcMECg1KFTXao4vDvqH7eBnFQGdxGHsXcu57f5Vw7J0V9ttWt7DR1NDxsEvLnt7
	 aT3ne2TgnMQqjqgX/oxBU59BXjuYfFuZNlB7QkASmBG+vid4TXfWJxr1UnbNQb1kivJZf
	 zy/9cXX5gq1KxE3XuPqjQiO8mXm0N/5c8DQfzLA5IvMuVz7+iN5DJOd4DJw/CGE9EmjtS
	 hcHhAHGd+HmTGQKr6xx7VvwZJ8efaL7gv45rxcSey7mZnecTirrSggcbc3rRK+/j8GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FuIYOXh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010007.outbound.protection.outlook.com [52.101.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148E4606A332;
	Fri, 18 Dec 2026 11:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148E4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FuIYOXh7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nvTgM+XOBqpfIj/UqFWbCMordAlmGtfhgLysT8gEquMdu5+kH/uMYTvbd0eLx1VUIwIjPxcxvL2DhpNDdwjXFS53irxp3o5v7IOyalL70E5oQipqT9E5WIpPLjZFX0MxpMT+yQfzTZDNTcM0g3Cgabg4/w13XGy1Oc710W0g9HDlAplxbjYeTxPnaZDOKDTyMrwP/3uMmrPsmAvnl7KUc/3W1AQuCrDihbw+CLKS5P8omMqzFeCdCjb9WxidSWnk3i+ReirqD51mrrzGa4VYqVCQQIzray9wmg2ZvNrkZfKZDk51L+S06cG9iw+rK3xvDIuOb71peYBNp2tifHG2Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=//jUU37fgkkugV6FMJeXu9XhN7bd0GhWleGm3OzC9cw=;
 b=wfHzxl17bjfJW3RJb4go4xaJnyEv+gjQkVoNPpj+5TgJ1CGwWDWeLuoJhntMgbIE+qPA1Yn1pdh0MRHdXYVUs5QMvOVHYxp0E78CSRzKqnCvZdM0UCD7Vjj8nD11Sg1xWKbxAUhCsClV/UqqxnxR9DqDSUnaedoTiSqkbs2ThsIfTHTa1t3ZcIvfgmNdoNVVZ0QZk2htDQAiQ3aogiKmaeoXuOILB3iZNE6nCTMdg0LXQb49u0wpH8wHHEIDu1iiCykSndfrS5MSeCZsVFc87I4Q5WHibejKazWG8VNQXculSX/OeCEN1L8qM1+K+Ifzvco1b92FsCdRarUPssL9SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=//jUU37fgkkugV6FMJeXu9XhN7bd0GhWleGm3OzC9cw=;
 b=FuIYOXh7N6TsC9OrNxooKJX5/4pghAG3t0n4kWz+dtoiyod2EO5Cz+L9lPF7h0dNz+SjsMooRHBnBYhd3q2bR08SB62up3aZmCRNwbHGus1JQAo34MSK82xzDQmeMUsiCP/ge6DlJh6ZnZAWdEQniTM7Da13F427CfPHjyPxsGHTYmn3kaHZm+woIAC6X8YX85UUqY84n2f46bIV/YvxzxG3ANVZPVlF82UgB9DRwB2KL4hSi23rGvNmbzRZff8b6L095g+Kf0Y6m6cKK6BX+ka6P8Z6616CSynBXPbn8ZJrRTH1ikVvSd9n9mlZQdjy7ZqKpN0hplwh5c9TwLnteQ==
Received: from AM8P251CA0013.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::18)
 by GV1PR10MB5986.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:5d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:05:23 +0000
Received: from AMS1EPF00000090.eurprd05.prod.outlook.com
 (2603:10a6:20b:21b:cafe::2c) by AM8P251CA0013.outlook.office365.com
 (2603:10a6:20b:21b::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000090.mail.protection.outlook.com (10.167.242.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:58 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:22 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v9 00/14] usb: dwc2: fix low power issues found on stm32mp1
Date: Fri, 18 Dec 2026 12:05:15 +0100
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAGwTJWsC/4XS0U7DIBQG4FdZuJblAOUUvPI9jBdQDq7GrUupr
 Wbpu0tnzBq74OUJ8P0/gQtL1LeU2OPuwnoa29R2pzzYhx1rDu70SrwNeWYSJAqAmoepkfy9m/i
 5m6jnsf2kxNNwVJJDI0gTGi+1ZBk493RdzuefX37m9OHfqBkWcdlxaNPQ9V/X9FEs+36DTCloF
 By49gpUiDVKwqfYpbRPw77pjmyJGuUKE6qI5eK8tga1q6LwqLaYumECsIipjKEJ0gFZ7/ydZtU
 K+6dZlTEwzjQWM2hpi+k1VnycUS9YFLYmIFQotxiuMKmLGGYs6BCV8laRi1usvmGy/G3GOmMx5
 E7gtNVwBzNrzBYxszQz0blKEED8c815nr8B3mfnmfMCAAA=
X-Change-ID: 20261007-dwc2-low-power-fixes-stm32-0c1e5e68b252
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000090:EE_|GV1PR10MB5986:EE_
X-MS-Office365-Filtering-Correlation-Id: 366eb205-ab6f-4c6a-b598-08df5cf6d036
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|36860700016|82310400026|1800799024|6133799003|18002099003|10067099003|3023799007|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261102124527099003|261102123227099003|261021121427099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	v/8u6EsXLXym5j/AhaG1uX4byxfFjQKc/kBpXqOs5HDN65dWljkqGWFEy9R8MAol1wNRLhxyd/UsHAXWgqjQJdl7oB85kGdEX7WQK0ibddF4sPG2SDc1fZHZe0eU09dLPbR3EhQwfLerjiobTb3fJZGPAMGdKOxVXM19Fk19weffEZllFRXnOEwtfvu4yS1QeQY9xLS4NNHCmSejAi18x2Kp6x7CoAnoV1GTcdZaH1AdGxickxBN52iaPjvFoOBu5Oqx6bkgA6MAP1abmeidvExQCbncqULGWhdOLixzlNf60XN1VqGM7rAvlANu5qlsqW3PHyf7Nrc6upab1QhaL1lxAU+bO9r8wfWRNpJPqB9cl2oOtRBc71AdXCXqqYmUE35lg/N4avSNut+tbBTuU7uR1YXpsSIeJTo/36ayNfjct+Hx6vETWuIuZhz/qwgpdFQIQZTDHHE4FVIsdeNjhJ4i1ZFaZq4tLbdFpQeTyY/57rDJMX5DmgzDEl5U3sWJ6Bqt82a99OHnKXfXe8brk+O4tEzkrhTeWJY3iow67rjYtANFSHlf1iAAWgFrnTQVx+Wu5m0zgnIT5ewRbQnH6AdO8XE9eTPffCgOptOzt6rS15wXkjV1W1uUy5PaKN7DREyCjEk3Fq1EwSlIqo6cAg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(36860700016)(82310400026)(1800799024)(6133799003)(18002099003)(10067099003)(3023799007)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102124527099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y+wLEyN/05WbWCdmmzoPl92+8dHnCngLA+YShuOQCoZMyFyN5ysw8O3FNGQukVChbr5YOlTGdnbrBQ31HliRQKtOhRPNKKROFrwCXpQqR1Hx/HipKJaXeuGPRNS7J2F4QLO1MNVA2n879Pe3suodswjYONrzEEKF04A63SYbBVm/7SAX+Z7F8SznAxR1DBfrqhCIbDAA24cbTN0QFRtEUReM7r6C85ysIJsBBi/qFHb6RYKui9MFl/5V/Ao0vP4IiKKP0CYQL8p4Cuo/DxunQNrTzuSFxlN4N0wf6qJMj/BJzjZevvCET04UD7qLhlL0nRLSFTZPiZ4oeiZw79zKI+niLInMWcl9i2SdMVsirt9t1wLHCCsDMfyYeUVgGUI375AO+C/LndTNG4qXp8A4+SuPO3+OVrBdEfRIPsYxnAAE9PJf1F3AXq+s/hlQYZFK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:23.3964
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 366eb205-ab6f-4c6a-b598-08df5cf6d036
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000090.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB5986

This series addresses several hang, bad_irq or re-initialisation issues
found on stm32mp1 when going to system low power (stop mode):
- Most issues can be reproduced on stm32mp13 DK, stm32mp15 DK and EVAL
  boards.
- Issues related to the stm32 dedicated ID/VBUS detection logic and to
  an external VBUS regulator are visible on the stm32mp15 EVAL board.

Several patches have been added along the revisions to address Sashiko
review findings, as requested by Thinh. Some of these issues pre-exist
this series and are fixed in dedicated patches.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Reorder the patches.
- Squash the three role-switch override restore fixes into a single
  patch: restore overrides through a helper shared with probe instead
  of a force parameter, serialize role restoration with role-switch
  updates, and initialize overrides before registering the role switch.
- Add a patch to keep legacy USB PHY suspend calls balanced.
- Hold the role-switch mutex across resume mode restoration and register
  loss recovery, addressing Sashiko findings on concurrent role switches.
- Clear stale low-power state as soon as register loss is detected, and
  keep the gadget disconnected on driverless recovery.
- Drain EP0 and reset the lost endpoint state on role change cleanup.
- Restore the peripheral mode from dwc2_lowlevel_hw_enable(), so
  dwc2_resume() restores it in all modes.
- Keep disabling low-level resources when STM32 ID/VBUS detection
  disable fails.
- Link to v8: https://patch.msgid.link/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com

Changes in v8:
- Add two patches: preserve retained hibernation/partial power-down state
  on resume, and restore role-switch overrides even when session status
  already matches.
- Harden PM-domain recovery error handling and avoid sleeping under the
  gadget spinlock.
- Move recovery interrupt enables under the lock and clear stale gadget
  state before disconnect callbacks.
- Track lost endpoint state for deferred disable after a role change.
- Protect resume override updates with the spinlock.
- Enable STM32 detection before restoring role-switch overrides.
- Retain the HPRT0 power guards to avoid introducing a VBUS race.
- Update the STM32MP1 interrupt-storm Fixes tags.
- Link to v7: https://patch.msgid.link/20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com

Changes in v7:
- Reorder independent pre-existing fixes before the PM domain recovery
  patch to ease review and backporting.
- Return to v5-style register-loss reinitialization instead of platform
  register backup/restore; keep normal low-power restore paths unchanged.
- Resume the host PHY and disconnect pending URBs before HCD
  reinitialization; clear stale state before enabling interrupts.
- Squash stale-state cleanup into the PM domain recovery fix.
- Drop redundant global interrupt disables after register loss.
- Factor dwc2_resume_mode() in the peripheral-mode restore patch.
- Avoid device FIFO register access in host mode in a new patch.
- Clean up endpoints in software during gadget role-loss recovery.
- Restore role-switch overrides for USB_ROLE_NONE in a new patch.
- Link to v6: https://patch.msgid.link/20261125-dwc2-low-power-fixes-stm32-v6-0-d5df33b93eaf@foss.st.com

Changes in v6:
- Instead of reworking the PM off recovery, rather add registers backup
  when in clock gating mode, and rely on already bakc'ed up registers
  upon recovery, as discussed with Stefan.
- Split PM off recovery fix into several patchs to ease the review.
- Address Sashiko findings seen in v5.
- Link to v5: https://patch.msgid.link/20261117-dwc2-low-power-fixes-stm32-v5-0-0f197e0e6362@foss.st.com

Changes in v5:
- Address Sashiko comments on first and last patch
- Added one separate patch as last issue raised by Sashiko appears in
  current patchset but pre-exists.
- Link to v4: https://patch.msgid.link/20261113-dwc2-low-power-fixes-stm32-v4-0-08a8c962a09e@foss.st.com

Changes in v4:
- Address Sashiko feedback on register-loss recovery: add
  dwc2_hcd_restore() to reinitialize the host and clear stale state;
  disconnect the gadget and clear stale endpoint and low-power state.
- Fix the HCD resume race by holding hsotg->lock with interrupts disabled
  across global interrupt enable and dwc2_hcd_reinit().
- Rework VBUS handling: track the regulator enable reference with
  vbus_supply_enabled and a mutex, keep external VBUS enabled across
  system suspend, and drop dwc2_vbus_supply_restore().
- Track STM32 ID/VBUS detection enablement with
  stm32_id_vb_detection_enabled.
- Link to v3: https://patch.msgid.link/20261106-dwc2-low-power-fixes-stm32-v3-0-68d2a0e9bab6@foss.st.com

Changes in v3:
- Update since Sashiko comments
- Add a paramter (need_restore) to gadget resume function based on
  canary detection to avoir possible race on lx_state as raised by
  Sashiko
- Add a dwc2_vbus_supply_restore() to check regulator enable state
  during hcd resume, to enforce it gets restored along with PWR bit
  if it has been turned off earlier.
- Introduced a new patch for a possible race in hcd resume, with
  HCD_FLAG_HW_ACCESSIBLE not being set, but host interrupts are active.
- Refactor stm32 vb/id detection, to rool back in case of regulator
  disable fails.
- Link to v2: https://patch.msgid.link/20261013-dwc2-low-power-fixes-stm32-v2-0-79865a4f1b63@foss.st.com

Changes in v2:
- Several fixes or commit messages updates since Sashiko review (see
  changelog in each patch).
- Add Thinh instead of Minas to the recipients
- Link to v1: https://patch.msgid.link/20261008-dwc2-low-power-fixes-stm32-v1-0-5b303df762e6@foss.st.com

---
Fabrice Gasnier (14):
      usb: dwc2: avoid device FIFO access in host mode
      usb: dwc2: hcd: don't disable external vbus in system suspend
      usb: dwc2: hcd: fix possible successive vbus supply enables
      usb: dwc2: fix a possible interrupt storm in hcd resume
      usb: dwc2: fix a possible interrupt storm on stm32mp1
      usb: dwc2: drd: fix role and overrides restore on resume
      usb: dwc2: keep TOUTCAL canary valid after PHY init
      usb: dwc2: fix resume with retained internal power-down
      usb: dwc2: keep legacy USB PHY suspend calls balanced
      usb: dwc2: fix recovery after PM domain off
      usb: dwc2: clean up old role on mode change during suspend
      usb: dwc2: restore peripheral mode on low-level enable
      usb: dwc2: platform: fix stm32mp15 detection logic power management
      usb: dwc2: drop redundant ll_hw_enabled checks in suspend/resume

 drivers/usb/dwc2/core.c      |  33 +++++
 drivers/usb/dwc2/core.h      |  35 ++++-
 drivers/usb/dwc2/core_intr.c |  12 +-
 drivers/usb/dwc2/drd.c       |  50 ++++---
 drivers/usb/dwc2/gadget.c    |  85 ++++++++++-
 drivers/usb/dwc2/hcd.c       | 166 +++++++++++++++++----
 drivers/usb/dwc2/platform.c  | 341 ++++++++++++++++++++++++++++---------------
 7 files changed, 534 insertions(+), 188 deletions(-)
---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261007-dwc2-low-power-fixes-stm32-0c1e5e68b252

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

