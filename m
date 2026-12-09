Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830157;
	b=dNYD0yTfJQscfWR49NdOZmLO0dET14bO6oLVFg28tkrt+VNEjZ0KbzmvprKq7W5m92jl
	 8ehQJKGMdKFDE7BS5fKJQJTGuoOIyidsajAfSa55EDtu6OJ7LLKnFPwXLY/z7ZB95zoxL
	 QRuZ6gtyeqMtkV8I52fTEGRf/iUAd1G3oYa0icXWyvd4o7pK3ASECdWKvTE1iUOvqd5uR
	 g1vhCuMg93ND64AmTEOaCxQ5M/eJHr5OqeRuBGLRqVZXoCnamp41hkWHegEUXKNj8Oy4z
	 4C67V/UmfA6N8PxVcA89lz1qAGU69XijP/huM1XF/mPE0zmRlKcTZUe612VqOED+Kfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830157;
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
	bh=rmfWai9+XkSJbrVOoD41C19sHGU0Xuj9qFgkjLZ1fk4=;
	b=h0nAlOBe58AYuIxGMsrPPbA7kU+sO15ZyKNZ880i6Wl3VB48Bt1ZPrxFl183E9r1f6Jy
	 5WSHMPdzGNYqVMI8IpSbDVMnk+R+AXK5bC65VApx1YKqyE5Usgu86+X38l9WOyEF21DT8
	 21jsgTB5sSNCF9rS3R0wyF4dXEhXXlXpibe15/IuRlMOK/UcFv3REhTUtF5iJH4x7Cl0M
	 IKfx7gl9B7hffPEVwBJOB4oeqEDCPDcqSCocyv9x/eU9JzCkpqcArGnLJjhUh//F6zg0F
	 q9foVtmQWVxrwNEVji65a0dZPvgPOwZo/AUnc1U/vTnRLlza8lT0opcFWq49+323nTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="Ee6CDs/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010023.outbound.protection.outlook.com [52.101.84.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E760A606A68A;
	Wed,  9 Dec 2026 15:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E760A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ee6CDs/e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ufkhTPw9xZdYORHBpK20kAAyzoL5K9/tBdHJj+lSE3KbK5hxCxPetJW18UihYnOqNVK42ZCkvsXsl9mAXRDRKOhRYQuorJrV4lzyAO5d+2XIqCL1Pbi038/22KPrXHJW6KGLzzd4zJEs1P7kDUxqh0H99+Q7tXqS25O9jfWTKpFNZAx33MKHlGU2muxAhUOp7CKCFeL8UkA+97Mgmzl4KYC+xcDwBKtbU0FKLRt68VxtE6Rpo5uySqsIQeZeuiMYylX6DJeLPRBYex2am/GmIpP3ydOtLZVaBgwUrixeLEgSsT0zNyrjnzqY4KYQ6Sz808LDOIha93WOK3bNfj4viQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rmfWai9+XkSJbrVOoD41C19sHGU0Xuj9qFgkjLZ1fk4=;
 b=yEQA7Dd5xOEwFrPhaSHBAze0f1jdDojvjnc0KaogF+AjfEfyg0pfu86hVBkvaKQEYWPdEuuTkNtKRKfTJ/ujg0LOAchOM9Nx1WQOjZmvTr0d2wXg6YXdOjoOMzTGzQXe8G55Naakt3MBuq+jcRI9lxnkjChF0Loyk9aFVcg2G8C60pXEc1ADGtiNuKpeX7HcFpLu+cwaFeMc7VLHvDCNnvFPONzwOXy5iGcAFUu1nCaSb8i02wQvn6Oksh8VaivehDKjpwyumhyVphXXFYjJvK+5rPDY6lDHbSaTHpL+tc0/vYpV7B4E8alvNLqmUJrSkJdnkuttxG64X5tVmTKOIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rmfWai9+XkSJbrVOoD41C19sHGU0Xuj9qFgkjLZ1fk4=;
 b=Ee6CDs/e6VlBt4roU0QG1+EOo+0OxUiOSQySgZ9Y2wRBBuZS7bXZqDrPMDbz8SzcoJet24zUdIOkH6TZRcppRY3rLWQmyIbA8GWSn2dskks+3JQs713+Z1h5aIB0i/mCgFZG5neoaRZF7y5N8IOgNrxVNpbNtY+yk0hamVT+GGwNWOaCIO+Ov/bQUzbHK5N7iPax7OfJ0PQK5qzejxM7xm3PYlIU1K5biS66Ee5+gwsdcLi+XrjEyAqNgLzazCxiSEq99ENGwyzyskfzoQhyVsSo/8VzR+SmXoLQr7rig/RAOacNuUiQ8ca1p5xR7xta/F35qZ/b/Cl3eXoHeB6zaA==
Received: from DUZPR01CA0278.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::23) by CPHPR10MB119360.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:380:104::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:12 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::ad) by DUZPR01CA0278.outlook.office365.com
 (2603:10a6:10:4b9::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:34 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:11 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v8 00/14] usb: dwc2: fix low power issues found on stm32mp1
Date: Wed, 9 Dec 2026 16:26:55 +0100
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAD9zGWsC/4XSy27DIBAF0F+JWJeIhxkgq/5H1QWPoXHVhMi4d
 qvI/16cqopVV+5yxHDuleBKCnYtFnLYXUmHQ1vafK6DediRcHTnF6RtrDMRTABnTNM4BkHf8kg
 vecSOpvYDCy39SQrKAkeFYLxQglTg0uHtuN5/ev6ey7t/xdDP4rxxbEufu89b+sDnvZ8gsxU0c
 Mqo8pLJmDQIhMeUS9mXfh/yicxRg1hgXG5itTjV1oByTeIe5BqTd4wz2MRkxcBE4Rha7/wfzZo
 F9k+zpmLMOBMsVNDiGlNLbPNxBjVjiVuNDEGCWGOwwITaxKBiUcUkpbcSXVpj+o6J7W8z6IqlW
 Dsxp6xiv7Bpmr4ACfGAXKYCAAA=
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|CPHPR10MB119360:EE_
X-MS-Office365-Filtering-Correlation-Id: 213f71c8-8249-4c75-9e0d-08df56092d02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|18002099003|56012099006|261026140227099003|261028144727099003|261102124527099003|261026121527099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|6133799003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	GxEbNT85e3JFZlUAD12jlt8C88YODcXZF0Xky4vESmg7vt6mikBr/PDmd4TF8NrSIj6m0SeP3oJ3wQEdTliyqKVUYJ0XNe6PIRAkd2Qfz9I1YYlaxsW5iws2zh6naFfAMdKSLg/AfR7zxWVbCR36x3W+nCu9DBoXB+uOo8ZGSVSRnIAmIMp7XUKNVi/nGZ/Qhrs3o/uBcXa6X/YnaVC7em8A3VnLpWjluEFprcxua9PNkepDKFjtroA5Vn7jDfuPd3dlcJuD0jC3yJtbJOC7AvI0uL+/pb1D4zGzZ3iaBOcRi71Nfh8vQ02vZ515OzCO33UryQBub8SvgHb82bfbJDbfSLEJXv5jdZYnAK2Le401ntKDAwHFzmu7oo04ImkaiFocc2q4tYgWHtScGJkZJZ54jJbA+buSOQLgxzXvCVb0+MlRLTt0czMsfNuLXQqbkKo1+GqI+kV+jCd++vYTmm87JCEibah2vpVvhJkGSO5tcU5pKrXjuGOUL3BeFByC+LSLLeMLaP0tCWPsvKfHZ9OumbHMCtfQ805FtlgoVaIas6JRP+7lcDYP9dBCzHg59iqjuo+kpz0rRrwqKB1m1SPIc1e7b3qrnVVt9D2aKtAdTHZFr2/VxhZ7VFa7Z9H4/x0BKIgLuC8n7o16LfhD2w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(261102124527099003)(261026121527099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pGTkB6AKPgo85aACtdzW/R2F3MK2cjyCYMxkV6Q+NuhaAcnEBaC58h3TfkZ6a2nuLkE6Si4rF2keCixPyZ0X7gtVcNwzJ/la3GJZUn2xU63avU8OTDk3CLpFW+gMd6iY1W9eQSpwKBrUE+zvGUhVmRqNvdVNzE3c4BUOm8mV5ewKtJRnwtT8gko6znWTW5kt1rmsMn8m7ms5ullrVLeOxWPL9NgGwnRYYg+HbewwOn8SJ5Aho0gOwAGZ09Sj3XWmmh+Vq8ur6F47m1IwXjtV+OegMlBEo7lLzdMzrycxbyl6Dprg2SzIamHymD40s6Rg5Wclop07Z8MS8dGrZ2SxGKIETbAVOmvIHhRbjt0yMs23bvQb+pT8xoHxETjcK39hL18Xd5QahaXBpzJUy9yGj10GLALBQ0hAHvNEV2UtOsAzVfYisqKz9tTwsVovHgMG
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:11.8610
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 213f71c8-8249-4c75-9e0d-08df56092d02
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR10MB119360

This series addresses several hang, bad_irq or re-initialisation issues
found on stm32mp1 when going to system low power (stop mode):
- First fixes can be reproduced on stm32mp13 DK board, stm32mp15 DK
  and EVAL boards.
- Subsequent fixes can be reproduced on stm32mp15 EVAL board that uses
  an external Vbus regulator and stm32 dedicated detection logic.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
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
      usb: dwc2: drd: restore overrides when no role is set on resume
      usb: dwc2: fix a possible interrupt storm in hcd resume
      usb: dwc2: fix a possible interrupt storm on stm32mp1
      usb: dwc2: hcd: fix possible successive vbus supply enables
      usb: dwc2: hcd: don't disable external vbus in system suspend
      usb: dwc2: keep TOUTCAL canary valid after PHY init
      usb: dwc2: fix resume with retained internal power-down
      usb: dwc2: fix recovery after PM domain off
      usb: dwc2: clean up old role on mode change during suspend
      usb: dwc2: drd: restore overrides even if session is valid
      usb: dwc2: restore peripheral mode on low-level enable
      usb: dwc2: platform: fix stm32mp15 detection logic power management
      usb: dwc2: drop redundant ll_hw_enabled checks in suspend/resume

 drivers/usb/dwc2/core.c      |  17 ++-
 drivers/usb/dwc2/core.h      |  27 +++-
 drivers/usb/dwc2/core_intr.c |   9 +-
 drivers/usb/dwc2/drd.c       |  40 ++++--
 drivers/usb/dwc2/gadget.c    |  82 +++++++++++--
 drivers/usb/dwc2/hcd.c       | 126 ++++++++++++++++---
 drivers/usb/dwc2/platform.c  | 286 ++++++++++++++++++++++++++-----------------
 7 files changed, 427 insertions(+), 160 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261007-dwc2-low-power-fixes-stm32-0c1e5e68b252

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

