Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640619;
	b=49JFFcn/Cr4mdt/xpqLkLZnuJCD32rUV/peXhGSdk6+TivqvdgTfnq/fy966ZWFeAsze
	 GT7Ud0FwBzCJsfldpjl53W/KWNzgJ3WZLekCUFgmgtWw0oOIPQspmPYi1bGi80PctaFPG
	 jZikbFhDI6LbboCbtKIKnqdOjzCDR1FAw+DW+peDMNP1ynzrhJeV+maNPyOzDApfNJ5BF
	 s1AVH80V8OHs1AJ0dcZKYRZSp9sJ1yLAWYMBfM+d4pF4mVWZ00g47d+eeSOj/vQmRVfxd
	 fgC1LFNPsNtfx07MBXhaP2QncXBlNgCwLUUk/HMIRe09WBzDsJ0BlWmZ/hLKDe+/F6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640619;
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
	bh=6DCLYPiui3ZowhEL/0s2Qy6u00mcy2yHI2sAc/f8C+U=;
	b=2NNk6+5S560KuIt14JxEKKRwF/5Zbx3BUHkEc0MfMQ8M1DAx5qw8fOyPV1U9lAm3q/CW
	 tBXXSdXxAWJZ5tGFCbYNMxPq7ZmWwmoLYve5sP0xt1QAezz9i65LcWQ5AaQ/CWm2zDti8
	 3sYpwTQnsak05ERJXI6j4smcEzySPriTwTLbMVcGkNk6ZwGIULsOIpAS5Tqkq0SJ+4bPB
	 +ibLdwPJMPOlDiTxv9YZefMMbSJG/ZrQfxJS83HsQToWboe+WB587txJArJNsu3GJbzXN
	 wjywhJhctzezLQsrKjp3LtHlttJpkRot80+vcGZ+mshPb1lG0DGZLFvORXH2FP3O9Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YsrSQMtd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.33
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013033.outbound.protection.outlook.com [40.107.162.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A6D606A330;
	Mon,  7 Dec 2026 10:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A6D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YsrSQMtd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SZl/vCzF0Ax+5CVKyRzYDqZZ3RUDJikD/rZoGmkrw3joCcS3FOQUytGo6NBbJ6VYWFH0QMMDFouKIJ+PUPpWMoM/Y9oQv5Flk7HCs07jlNSRJ4xC8unNhrsjWbj8oxIV9x20yWx0o31ZSGQG93Go9Ig5rnLWY0XgHd2fSrco4eM7cfb6RT0wPXZVWsf/bOfte1Bk5+MZziX1bVRyqMgxNd0mImKZdRBbwm4GUzY8ptUsvZxWmHh/Z2gG7aA5PoUFraeNHNICDJJBkcML0ihOB7KRM9Om0I+VlPVHiz4bxnICUTSvMSAszwkr+4qS3Y1YIX5lDG0NtWe4IFLgmfQ3BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DCLYPiui3ZowhEL/0s2Qy6u00mcy2yHI2sAc/f8C+U=;
 b=X4c2loQkyKCpkYSLQiEzg4+Be55AW8x7Sf+Ql6sV2ImriuHXNwDEPAZLPI9V26zIY4ru80e9jcDHz63n03GioanhILwpBxoh+1pWDorjxOBtsUIV1yzE7Px6JF6rGmZjrqyvxu8oHSBTL40cCvkPcCd0TJl3fziM2+4nrB85yU+wrU92XgsmtNely6M3s+gNwgYJBl/lUAcbeHalsFU1r0FA2UdcMnCMkKVJB33u479LT9sCqzjldLUI6Qs9+UvuBF/LNsOdQdu9nv47nhXMXElH3g5lhoQyqbadUu231OpyJ6TenF42jPZ3Cb0iXaTTeGJ7+elbI2Q8wU49/1cGHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DCLYPiui3ZowhEL/0s2Qy6u00mcy2yHI2sAc/f8C+U=;
 b=YsrSQMtdh5VVY+R6RzIrxc+Br08c4x0wyJ71nelEKZ1e5dbO0M47QbCsWVu69ErdmmVbcSdLghtjlpoLjfld+NbjWEj5R0byHO7U68nsVD4tHa4qXXEQuYLRv+H8xjWJ7upRCCN3xT/LtlS5ovrT1NDotchUTKviQzE3FAij1opOep4v2r5x/ehKk/Wkxl3d1md1v6mBB0XwiufeV7Q1fsbphkeiXj95wRI9uj5XcWXzFmlq4ca6pF3piPsLpU0k2wL0gNaRHonJsdHNzyFq65gE5urEP+QMYWEBPrCTwSLm4lVUymeYlZTRX7c3S7Y9CeUQkQcpyGyZfk5uLoItEw==
Received: from AS9P251CA0018.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:50f::16)
 by DB9PR10MB8166.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4ef::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:08 +0000
Received: from DB3PEPF0000885E.eurprd02.prod.outlook.com
 (2603:10a6:20b:50f:cafe::9a) by AS9P251CA0018.outlook.office365.com
 (2603:10a6:20b:50f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:50:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885E.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:07 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:29 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:06 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v7 00/12] usb: dwc2: fix low power issues found on stm32mp1
Date: Mon, 7 Dec 2026 11:49:03 +0100
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAB+PFmsC/4XRy07DMBAF0F+pvMaVH/HEZsV/oC78GFMjWldxS
 Iqq/DtOESIoKCyvPD53pLmRgl3CQh53N9LhkErK5xrahx3xR3t+QZpCzUQwAZyxlobRC/qWR3r
 JI3Y0pisWWvqTFJR5jgpBO6EEqcClw/tz/f98+Mrl3b2i72dxnjim0ufu494+8Hnuu0hvFQ2cM
 qqcZDLEFgTCU8yl7Eu/9/lE5qpBLDAuN7G6OG2NBmWbyB3INSZ/MM5gE5MVAx2EZWicdX9s1iy
 wfzZrKsa01d5ABQ2uMbXENo8zqBmL3LTIECSINQYLTKhNDCoWVIhSOiPRxt/YNE2f7+2Z+lkCA
 AA=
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885E:EE_|DB9PR10MB8166:EE_
X-MS-Office365-Filtering-Correlation-Id: 7899b02e-329b-49e5-709b-08df544fdc03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|7416014|11063799006|6133799003|261009223027099003|3023799007|18002099003|56012099006|10067099003|261102124527099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	/qRGnd2Tt09GMz781PlizfjpV3rBeBXIwHj2WeUVWDHkX22Z4+vj90HQzdO/vmKnWe5G0iQpxlbLbDA/jC6fkwbT+HcAFOP3JF4qeBKg6xShpaWg3p4Xi+jTVEKCyoHosh+aO1UaBeVt0lJ/I6vshZ3ObicTW6XZRgXKRTRZpE5pQRBmq73oB0M9VhyJ01Zf5uFQFeEdwiUgTpgqChJltMVlDcUHjL4ocwO8FNcYGhQ3466aWgbukfdRaEPjpdhq0MXY1GRumMeIPc/m1gCRvzwb1JhYbkME+BOFYCypxjKKwm3c6v4ReAXQsUDYLJ9yIgMC55g15nrVmThA+cUCKc75WzL/J/6uFg10Ch5GASNxa7gmAEgudn6NsqDs9G4Kqqb+TjoOz+q9zffOyBlPhfDarRpUadq7xyhcvO0QeJM/uKznrYCrb/sIDa45UitNjZs68FetzYJg5vHhNNevcW4KtOsVtfbTdSqdJLjY0pbNYjldHJa8Pm6pethspC2oR6r9UYUE3kPndUvRLV3VvsuPm445Y/L9tffXi1Q5/u/817+WDAhBHuiiljxaEgAxJYoixGJ7FsHQBUGAZ/Mz4EPlbUNQI64Mhk6FGREDuCFeeeUs5rRo/q0DFzO6J/IbdDG7KdBtIu+tc8eKK60AHQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(56012099006)(10067099003)(261102124527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mvHr+uyABK7K/+lq7cmdZ5cBj675Dosdkfis4nOsvp5cWN5xpsnfuywbHPYaGiWwyNSvLcqi+PO+Ry3UXO1Z9YWlM7azA0qIzffr5NHKponsluB6u5qHD1Z0E7yF8fiqtUiumCOSCM33d5tKWsF+8hxcsqmFtANLzxjJFWC80yyQXVJzItzjq/96h2y384nQeEjqdAEvLXa2ZpAL+BisaXcks5B1df/hFszRzdWurfh9O9PiPhNhJm5MDEhUO98fO/3tgRwFsEkXasNoa1mLFoxNgY8rY8gJU+cvoM8cmmValR+9UcM7barFcMSzlKDPiatby6GkY9vCzwPycccEcUdMLScI8WmIl6JywfMtkWLXvZzqv1J0UkbwsjQSF8dLKBBocdsBS4ZakanAAxW4kx7mXn4f49a31V3xkmCItHAMpbrB7N+DcNMBhMTC76Z1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:07.8946
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7899b02e-329b-49e5-709b-08df544fdc03
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB8166

This series addresses several hang, bad_irq or re-initialisation issues
found on stm32mp1 when going to system low power (stop mode):
- First fixes can be reproduced on stm32mp13 DK board, stm32mp15 DK
  and EVAL boards.
- Subsequent fixes can be reproduced on stm32mp15 EVAL board that uses
  an external Vbus regulator and stm32 dedicated detection logic.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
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
Fabrice Gasnier (12):
      usb: dwc2: avoid device FIFO access in host mode
      usb: dwc2: drd: restore overrides when no role is set on resume
      usb: dwc2: fix a possible interrupt storm in hcd resume
      usb: dwc2: fix a possible interrupt storm on stm32mp1
      usb: dwc2: hcd: fix possible successive vbus supply enables
      usb: dwc2: hcd: don't disable external vbus in system suspend
      usb: dwc2: keep TOUTCAL canary valid after PHY init
      usb: dwc2: fix recovery after PM domain off
      usb: dwc2: clean up old role on mode change during suspend
      usb: dwc2: restore peripheral mode on low-level enable
      usb: dwc2: platform: fix stm32mp15 detection logic power management
      usb: dwc2: drop redundant ll_hw_enabled checks in suspend/resume

 drivers/usb/dwc2/core.c      |  17 +++
 drivers/usb/dwc2/core.h      |  25 +++-
 drivers/usb/dwc2/core_intr.c |   9 +-
 drivers/usb/dwc2/drd.c       |  11 ++
 drivers/usb/dwc2/gadget.c    |  60 ++++++++--
 drivers/usb/dwc2/hcd.c       | 122 ++++++++++++++-----
 drivers/usb/dwc2/platform.c  | 271 +++++++++++++++++++++++++------------------
 7 files changed, 362 insertions(+), 153 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261007-dwc2-low-power-fixes-stm32-0c1e5e68b252

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

