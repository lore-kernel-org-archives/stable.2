Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591942;
	b=wFymadC5z1LbG2W62Es6iMeN2oC75Ck5FIF1py9zEAYQvEM/F8jJtISHQbuBCzngrMee
	 98mVPnZS7X5JKB8rneJR89es1L/EulPPpf1+DLRKN59O97uNAfUaNnakU1+C/Iss7767k
	 EVIABHJkSYqjp5LoqwVja5H6QJetDwtDkERPk2NR7nQrxahEktaJWl7w7D1SXvPU/b51M
	 xOm+RM7U/xURXn+vssN1P4n5Grjv2538qiXHMsi6yc5mHDZNY5dDUMVWiPwd2wrbimFc5
	 QtnzgkljX/YZI5FkfcIVMiAmdHLQrqVqi8++YLCAP2zreb/XdQwECIyvHpi711mNgqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591942;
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
	bh=1RtAPDjvykptXzIZWFC7cM2h378gDP/+Ox+rUcxssr8=;
	b=Pq/LM0zqpxGs2H+Sp70maDx2oybI1kdE2mXWRbK0DHpJnlNBtkc03J5rDVJwIyCCq+1d
	 VNxcE0b9UsEAb58Z2KtEbQAut4tLytt3h9NOCIJWCEHTL4y5oc1Rp98kW+p4VAwf7ZySH
	 XsNblIslIfcR8b7idkYVOfKQlh3Sv708EukbPr5yKuMi9p8vVbGYi0DPliRpqbwMNu/ls
	 S1TkPdh13Kvm9B0POP6Z3+HlFCIx7a7qk9gGzgQ25r60a/1+zzuM/2Gu+9K+jdtEwIx4i
	 clUhwgUge5DT14NzgpRQj9QOJ1Hs99ZUaCLOpEALRkRSJ2T/LEWSLSzPkPt03Iiauiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="F/0WBK+R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.56
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011056.outbound.protection.outlook.com [40.107.130.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2968B60A263A;
	Fri, 18 Dec 2026 11:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2968B60A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=F/0WBK+R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EyeYX0PuwHwa4qeHEY4EOjHY8/Xjj/61J6b98J8pNd9xgRtXTXhw1dN0noLQrU40jEipgtZjBdUFJTYvCr2ymUPzxSmy4z/mxew+rog2CvaCgCNYLVbmencZO7AbVB0Q33CTZoVf7A6rI8oHwwtxP7Yg3TAX/j8BjIf739rf8O+wbJMjve3XV8+EoQdKD5UFOQZ7vZz7h+vK4oQIRg6YkxwQqNr53K3FvfLQhki+iFp/HhdPKqYN3xiMtGrbb0eRvG7TJzwGWwCY0/gxaR7N8m6m1vWq1hnKbP5H6X4+ertbY5tTxa3M0Ja/JinCdjboQKqMjd17NDJND8LylXZOgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1RtAPDjvykptXzIZWFC7cM2h378gDP/+Ox+rUcxssr8=;
 b=LK32pJ10TcU4arTOv+tTrA5sFoYguIGlPuHx5Z5RQoeZDKk3RrZC1UqQH9kJNnzBKWuNMGOlxdiVArcetTQ6gAaHcKXqMiNvT7LHV2BUBYmUpsgDQDzj9ROZGZ5XsjfG3pOAdE8QhTg5rrnPgnp5QVq7fsZsGneE7Hkd0LSK8toaC2GxmoSFzfK8XYPmR43ipAkzuay/HfstqY4/rCt7+uOJBlETwsJGgiwCvOu3DVDSyGASq+Tzu3X6Cln/MdRbTz+QE8zQPynwqD7HjoTGkBLohev97H3QV9iuZPiLQslH0bVUX7mKlsRZogO7Vt8SXu48usi+UvOBFp0dZEy6og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1RtAPDjvykptXzIZWFC7cM2h378gDP/+Ox+rUcxssr8=;
 b=F/0WBK+ROJfDQ/gXk8UPEq3FNJfpvWrcdWpbHqpXr45AqnMXAp6OhziWj8hBAvD/X4xLRYALuX0XyNglT9sdYPEfb7CHyZrUl5T5kfyMxa8Xnrag06JdluvJJ5AxfvvanKz2F8gUz56BEwsulqfUdU9c5HHj9Dc7ncKpE0z3bkq+Xkz4Vvqsqem/i0o/H9cAC1GRbedcEZ6qiBx7p/GmtqvvDN1O3huQAww0jK9/9brjYBYCuz9/1oLQ1//IOSJqUEJ511Eh0YhKKT0CKRz1BdqLiXEn6VRU4doYm5tTIasH4BzjtdxUDWh+cDfNd4o9CgxoPE3Sa0k8vfZCdBX08w==
Received: from AS4P195CA0002.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::6)
 by VI0PR10MB747752.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:2bd::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:05:31 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::38) by AS4P195CA0002.outlook.office365.com
 (2603:10a6:20b:5e2::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:05 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:29 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:25 +0100
Subject: [PATCH v9 10/14] usb: dwc2: fix recovery after PM domain off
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-10-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000092:EE_|VI0PR10MB747752:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fbeb9ac-cd01-453e-0481-08df5cf6d46b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|11063799006|6133799003|261009223027099003|13003099007|18002099003|22082099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+IgIBa/B4eCQFMPz9WTeWZoqSteKTICV9qFQaY8UVt5DfFxY1CeYEzmtYw7Wm5uABr/8h2ZTAupDFnX2hXkLApgD79quc3M2vvAyYbpEPkp4GbM6Jt9UBq6zDaNyw7AyHvgPKAF5mKR/yjvkb8agoAIgWs1YdcbHV/a8LlpmFf5QAROW+fgEr2u/4MhCbAj9gtz5cvvVSp1SJQf5IQGpAedTyWJdQXOkamlg/Ph7xm09O3KeQFbTGpoWzA/AV1abi2DcHEGAVydZcuPvu15qrMQPFWPOYn6eHbUNQK/UTVBVFxCbq0sl/em5ZqVx1UUCxCgiUYVcUBwJnXjCKFja1d730UamIQfFe7LzTWeiftaY6xJMJT0rjb24+JSONeLl7qHaYBxYHRj9K+Vi69yeStMZ1a09mhnYL/a8q7sx9AXSMwwHMX361OO4/QOL4DiapFUYLfBF+ZbrWj/IO5tJF4mt0J928JlEomoULO3JEdDJPQCZKh7BxPoYhvQv9Pt9ZTzXA9BVgV1RsGpGRdMnATsfdb9Hi/LvybJ+s6KtaPBy+kgmVJYiHimkuwPr3zSnEekNqaBEb2EiU792vr9Ji9Pd0l59mD4fT2P7t2K2numEfNvyTN2ycYOMdZrFtKVe0UBZT4YxBE8H/cVbH1eyPg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EqL4n6xGjFSoJl4jxbHM9K2rQFIyLbqbfzWddSMgk6Xy4or/XQcEHEYYefQucf8zJXIyXIvXdZgzkM+oxEC/HzfB1RK0+djIJgwIbd3jvnAqJ/z1jR8PJRq8/b84Z5hwlcwDnkLA/19AmpLp298qhJqOvYJxmiJoptLdzOOfaWq0NojaV6XbIj/dXFnl06FXXKmVmbzEghFJYdGplQEpZKN5kdx4IydDujJMsdlq+6XLP7pQzAuY/Egd7SRsFmIffWBDC838NPlqZXPR+fKOVjJ5IN34gBWa97jfdY9kvKmLUUxBd27ZK5q/yVJpgxKg9EcGBTz3eaMMzexyiBchM0gzD6VCI8AhQbW0ae1W63nBx4mlPiwictPGYPOS7y09lUwoTElPnx2mk8pHS6HsSe56iBODUJeoCWNNgb0GhzTtzRbt2ynB7ZViZZqCBohG
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:30.4507
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fbeb9ac-cd01-453e-0481-08df5cf6d46b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB747752

When the DWC2 power domain is disabled during suspend, its registers
are lost. Backing them up from dwc2_suspend() after clock gating can
hang STM32MP1. Host suspend enters clock gating directly; in device
mode, the host may already have suspended the USB bus.

Keep the GUSBCFG.TOUTCAL check to detect register loss, but move it after
restoring the host/device mode. Reinitialize the core and role-specific
state instead of restoring stale registers. Drop the unused platform
suspend backups and resume restore. Clear the stale low-power state as
soon as register loss is detected, before any sleeping recovery step.

For host recovery, disconnect pending transfers and reinitialize the
HCD. Mark it dead if recovery fails.

For gadget recovery, disconnect and disable endpoints before
reinitializing.

Core and role reinitialization can sleep. Hold the role-switch mutex from
the mode restoration until recovery completes, so a concurrent role switch
can neither change the controller mode between the mode checks nor run on
stale low-power state.

Fixes: ba6e518d136b ("usb: dwc2: Implement recovery after PM domain off")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Hold the role-switch mutex across mode restoration and recovery,
  addressing Sashiko's mode transition and stale low-power state findings
  with a concurrent role switch. dwc2_drd_resume() callers now take it.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=9
- Keep the GINTSTS backup, now used by dwc2_suspend() in power-down.
- Hold vbus_supply_lock in dwc2_hcd_restore(), as VBUS supply helpers
  now require it.
- Resume the legacy USB PHY in dwc2_resume() on register loss, rather
  than unconditionally in dwc2_hcd_restore(), using dwc2_uphy_set_suspend()
  to keep it balanced. This also resumes it on a host to device role
  change. Issues raised by Sashiko.
- Set DCTL.SFTDISCON on unbound gadget recovery: older cores (e.g.
  BCM2835, 2.80a) reset with it cleared, while it was set by pullup(0)
  when the gadget driver got unbound. Issue raised by Sashiko.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=9
- Clear the stale low-power state under the lock right after detecting
  register loss, instead of in each recovery path. Concurrent VBUS or
  shared IRQ paths no longer see it while core init sleeps, and a
  device-mode init failure no longer leaves it set. Issues raised by
  Sashiko.
  Link: https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=9

Changes in v8:
- Move the global interrupt enable into the locked host and unbound
  gadget recovery paths, addressing Sashiko's unlocked GAHBCFG finding.
- Avoid host recovery when no HCD was created.
- Remove the unused GINTSTS backup and read.
- Clear stale gadget low-power state before disconnect callbacks.
- Clear stale state and mark the HCD dead on host recovery failure,
  addressing Sashiko's stale-register restore finding.
- Initialize the peripheral PHY before taking the gadget spinlock,
  addressing Sashiko's sleep-in-atomic finding.

Changes in v7:
- Return to v5-style core/HCD reinitialization after register loss.
- Drop platform PM backups and the backups added to clock-gating entry.
- Do not restore stale DMA state or DCTL before gadget recovery.
- Enable global interrupts after host recovery.
- Squash stale-state cleanup back into this patch.
- Resume the host PHY and disconnect pending URBs before recycling
  channels; clear stale state in dwc2_hcd_restore().
- Drop redundant global interrupt disables after register loss.

Changes in v6:
- Basically keep original approach instead of reworking it as discussed
  with Stefan.
- Re-visit the way to restore registers: add registers backup in clock
  gating entry routines. When controller is suspended (bus suspend) and
  platform PM suspend is requested, the registers have already been
  back'ed up so the problematic backup phase becomes redundant and can
  be skipped.
- Address sashiko remarks on stale variables in subsequent separate
  patches to ease review.

Changes in v5:
- Sashiko comments: stale variables in device mode, possible race caused
  by early call to dwc2_enable_global_interrupts during dwc2_resume(),
  drop outdated note from the commit message.

Changes in v4:
- Disconnect the gadget and clear stale endpoint and low-power state.
  Sashiko comment "usb: dwc2: incomplete gadget state cleanup in
  dwc2_hsotg_resume()"
- Reinitialize host state and clear stale backups after register loss.
  Sashiko comment "usb: dwc2: incomplete host mode recovery in
  dwc2_resume() after PM domain off"
- Revisit commit message
  Link: https://lore.kernel.org/all/sashiko-outbox-202003@kernel.org/

Changes in v3:
- Add a note in the commit message since Sashiko comment on
  _dwc2_hcd_resume() check on HPRT0_CONNSTS bit.
- Add need_restore flag and pass it to dwc2_hsotg_resume() to avoid
  possible interrupt race with lx_state update as raised by Sashiko,
  instead of updating lx_state to DWC2_L0.

Changes in v2:
- In case registers have been lost, ensure the device mode resume takes
  place by updating the lx_state to DWC2_L0, as reported by Sashiko. Note
  in case of error in dwc2_core_init() choice is made to leave the low
  level HW init, as it is the expected state out of the resume routine.
---
 drivers/usb/dwc2/core.c     | 16 +++++++++
 drivers/usb/dwc2/core.h     | 12 +++++--
 drivers/usb/dwc2/drd.c      |  5 ++-
 drivers/usb/dwc2/gadget.c   | 32 +++++++++++++++---
 drivers/usb/dwc2/hcd.c      | 50 ++++++++++++++++++++++++++++
 drivers/usb/dwc2/platform.c | 79 ++++++++++++++++++++-------------------------
 6 files changed, 139 insertions(+), 55 deletions(-)

diff --git a/drivers/usb/dwc2/core.c b/drivers/usb/dwc2/core.c
index c6eb1bd4aacf..b736ed849bad 100644
--- a/drivers/usb/dwc2/core.c
+++ b/drivers/usb/dwc2/core.c
@@ -600,6 +600,22 @@ void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg)
 	}
 }
 
+/**
+ * dwc2_clear_lost_state() - Clear software state made stale by register loss
+ * @hsotg: Programming view of DWC_otg controller
+ *
+ * Must be called with the spinlock held.
+ */
+void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg)
+{
+	hsotg->hibernated = 0;
+	hsotg->in_ppd = 0;
+	hsotg->bus_suspended = false;
+	hsotg->gr_backup.valid = false;
+	hsotg->dr_backup.valid = false;
+	hsotg->hr_backup.valid = false;
+}
+
 /**
  * dwc2_uphy_set_suspend() - Suspend or resume the legacy USB PHY
  * @hsotg: Programming view of the DWC_otg controller
diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 9db8bb841011..c0cb643eb80a 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -875,7 +875,8 @@ struct dwc2_hregs_backup {
  * @role_sw:		usb_role_switch handle
  * @role_sw_default_mode: default operation mode of controller while usb role
  *			is USB_ROLE_NONE
- * @role_sw_lock:	Serializes role-switch updates and role restoration.
+ * @role_sw_lock:	Serializes role-switch updates with mode restoration and
+ *			resume recovery.
  * @role_sw_role:	Last role successfully set through the role switch.
  * @hcd_enabled:	Host mode sub-driver initialization indicator.
  * @gadget_enabled:	Peripheral mode sub-driver initialization indicator.
@@ -1432,12 +1433,14 @@ void dwc2_dump_dev_registers(struct dwc2_hsotg *hsotg);
 void dwc2_dump_host_registers(struct dwc2_hsotg *hsotg);
 void dwc2_dump_global_registers(struct dwc2_hsotg *hsotg);
 
+void dwc2_clear_lost_state(struct dwc2_hsotg *hsotg);
+
 /* Gadget defines */
 #if IS_ENABLED(CONFIG_USB_DWC2_PERIPHERAL) || \
 	IS_ENABLED(CONFIG_USB_DWC2_DUAL_ROLE)
 int dwc2_hsotg_remove(struct dwc2_hsotg *hsotg);
 int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2);
-int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2);
+int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost);
 int dwc2_gadget_init(struct dwc2_hsotg *hsotg);
 void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *dwc2,
 				       bool reset);
@@ -1473,7 +1476,7 @@ static inline int dwc2_hsotg_remove(struct dwc2_hsotg *dwc2)
 { return 0; }
 static inline int dwc2_hsotg_suspend(struct dwc2_hsotg *dwc2)
 { return 0; }
-static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2)
+static inline int dwc2_hsotg_resume(struct dwc2_hsotg *dwc2, bool lost)
 { return 0; }
 static inline int dwc2_gadget_init(struct dwc2_hsotg *hsotg)
 { return 0; }
@@ -1524,6 +1527,7 @@ static inline void dwc2_clear_fifo_map(struct dwc2_hsotg *hsotg) {}
 #if IS_ENABLED(CONFIG_USB_DWC2_HOST) || IS_ENABLED(CONFIG_USB_DWC2_DUAL_ROLE)
 int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg);
 int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg, int us);
+int dwc2_hcd_restore(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_connect(struct dwc2_hsotg *hsotg);
 void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force);
 void dwc2_hcd_start(struct dwc2_hsotg *hsotg);
@@ -1551,6 +1555,8 @@ static inline int dwc2_hcd_get_frame_number(struct dwc2_hsotg *hsotg)
 static inline int dwc2_hcd_get_future_frame_number(struct dwc2_hsotg *hsotg,
 						   int us)
 { return 0; }
+static inline int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
+{ return 0; }
 static inline void dwc2_hcd_connect(struct dwc2_hsotg *hsotg) {}
 static inline void dwc2_hcd_disconnect(struct dwc2_hsotg *hsotg, bool force) {}
 static inline void dwc2_hcd_start(struct dwc2_hsotg *hsotg) {}
diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
index 549e5445ca85..b7381fe13042 100644
--- a/drivers/usb/dwc2/drd.c
+++ b/drivers/usb/dwc2/drd.c
@@ -235,10 +235,9 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 	u32 gintsts, gintmsk;
 	enum usb_role role;
 
-	if (hsotg->role_sw) {
-		/* Keep the role stable until both GOTGCTL and GUSBCFG are restored. */
-		guard(mutex)(&hsotg->role_sw_lock);
+	lockdep_assert_held(&hsotg->role_sw_lock);
 
+	if (hsotg->role_sw) {
 		role = dwc2_ovr_init(hsotg, hsotg->role_sw_role);
 
 		dev_dbg(hsotg->dev, "resuming %s-session valid\n",
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index b7cb97147006..9133df359a63 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -5227,26 +5227,48 @@ int dwc2_hsotg_suspend(struct dwc2_hsotg *hsotg)
 	return 0;
 }
 
-int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg)
+int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bool lost)
 {
 	unsigned long flags;
+	int ep;
 
-	if (hsotg->lx_state == DWC2_L2)
+	if (!lost && hsotg->lx_state == DWC2_L2)
 		return 0;
 
-	if (hsotg->driver) {
+	if (hsotg->driver)
 		dev_info(hsotg->dev, "resuming usb gadget %s\n",
 			 hsotg->driver->driver.name);
 
-		spin_lock_irqsave(&hsotg->lock, flags);
+	spin_lock_irqsave(&hsotg->lock, flags);
+	if (lost) {
+		/* Host likely saw a disconnect: drop stale gadget state */
+		dwc2_hsotg_disconnect(hsotg);
+		for (ep = 1; ep < hsotg->num_of_eps; ep++) {
+			if (hsotg->eps_in[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_in[ep]->ep);
+			if (hsotg->eps_out[ep])
+				dwc2_hsotg_ep_disable(&hsotg->eps_out[ep]->ep);
+		}
+		hsotg->gadget.speed = USB_SPEED_UNKNOWN;
+		hsotg->lx_state = DWC2_L0;
+	}
+	if (hsotg->driver) {
 		dwc2_hsotg_core_init_disconnected(hsotg, false);
 		if (hsotg->enabled) {
 			/* Enable ACG feature in device mode,if supported */
 			dwc2_enable_acg(hsotg);
 			dwc2_hsotg_core_connect(hsotg);
 		}
-		spin_unlock_irqrestore(&hsotg->lock, flags);
+	} else if (lost && hsotg->dr_mode != USB_DR_MODE_PERIPHERAL) {
+		/*
+		 * The gadget core init enables global interrupts when a
+		 * driver is bound. Keep them enabled for driverless dual-role,
+		 * and stay disconnected: older cores reset with SFTDISCON clear.
+		 */
+		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
+		dwc2_enable_global_interrupts(hsotg);
 	}
+	spin_unlock_irqrestore(&hsotg->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 1aed3d082100..927f3c641868 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -2342,6 +2342,56 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hsotg)
 	dwc2_core_host_init(hsotg);
 }
 
+/**
+ * dwc2_hcd_restore - reinitialize host state after register loss
+ * @hsotg: Programming view of the DWC_otg controller
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
+{
+	struct usb_hcd *hcd = dwc2_hsotg_to_hcd(hsotg);
+	unsigned long flags;
+	int ret;
+
+	/* Keep HPRT0_PWR set by dwc2_hcd_reinit() in sync with VBUS. */
+	guard(mutex)(&hsotg->vbus_supply_lock);
+
+	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+
+	ret = dwc2_vbus_supply_init(hsotg);
+	if (ret)
+		goto err;
+
+	ret = dwc2_core_init(hsotg, true);
+	if (ret) {
+		dwc2_vbus_supply_exit(hsotg);
+		goto err;
+	}
+
+	spin_lock_irqsave(&hsotg->lock, flags);
+	dwc2_hcd_disconnect(hsotg, true);
+	dwc2_hcd_reinit(hsotg);
+	hsotg->lx_state = DWC2_L0;
+	hsotg->flags.b.port_connect_status_change = 1;
+	hsotg->flags.b.port_suspend_change = 1;
+	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+	dwc2_enable_global_interrupts(hsotg);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	return 0;
+
+err:
+	spin_lock_irqsave(&hsotg->lock, flags);
+	hsotg->lx_state = DWC2_L3;
+	hsotg->flags.b.port_connect_status = 0;
+	usb_hc_died(hcd);
+	dwc2_kill_all_urbs(hsotg);
+	spin_unlock_irqrestore(&hsotg->lock, flags);
+
+	return ret;
+}
+
 static void dwc2_hc_init_split(struct dwc2_hsotg *hsotg,
 			       struct dwc2_host_chan *chan,
 			       struct dwc2_qtd *qtd, struct dwc2_hcd_urb *urb)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 41e65363bb85..69a0ab9ce672 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -724,17 +724,6 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 		regulator_disable(dwc2->usb33d);
 	}
 
-	/* Keep the backup taken when entering power-down. */
-	if (!power_down) {
-		if (is_device_mode)
-			ret = dwc2_gadget_backup_critical_registers(dwc2);
-		else
-			ret = dwc2_host_backup_critical_registers(dwc2);
-
-		if (ret)
-			return ret;
-	}
-
 	if (dwc2->ll_hw_enabled &&
 	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
@@ -744,27 +733,10 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 	return ret;
 }
 
-static int dwc2_restore_critical_registers(struct dwc2_hsotg *hsotg)
-{
-	struct dwc2_gregs_backup *gr;
-
-	gr = &hsotg->gr_backup;
-
-	if (!gr->valid) {
-		dev_err(hsotg->dev, "No valid register backup, failed to restore\n");
-		return -EINVAL;
-	}
-
-	if (gr->gintsts & GINTSTS_CURMODE_HOST)
-		return dwc2_host_restore_critical_registers(hsotg);
-
-	return dwc2_gadget_restore_critical_registers(hsotg, DWC2_RESTORE_DCTL |
-						      DWC2_RESTORE_DCFG);
-}
-
 static int __maybe_unused dwc2_resume(struct device *dev)
 {
 	struct dwc2_hsotg *dwc2 = dev_get_drvdata(dev);
+	bool lost;
 	int ret = 0;
 
 	if (!dwc2->ll_hw_enabled)
@@ -777,6 +749,9 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	}
 	dwc2->phy_off_for_suspend = false;
 
+	/* Keep the mode stable until the core and role state are recovered. */
+	guard(mutex)(&dwc2->role_sw_lock);
+
 	/*
 	 * Keep IRQ-driven power-down transitions out of the checks below.
 	 * Re-enable the IRQ once the register state is recovered, so pending
@@ -790,26 +765,15 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		return 0;
 	}
 
-	/*
-	 * During suspend it's possible that the power domain for the
-	 * DWC2 controller is disabled and all register values get lost.
-	 * In case the GUSBCFG register is not initialized, it's clear the
-	 * registers must be restored.
-	 */
-	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK))
-		ret = dwc2_restore_critical_registers(dwc2);
-
-	enable_irq(dwc2->irq);
-	if (ret)
-		return ret;
-
 	if (dwc2->params.activate_stm_id_vb_detection) {
 		unsigned long flags;
 		u32 ggpio, gotgctl;
 
 		ret = regulator_enable(dwc2->usb33d);
-		if (ret)
+		if (ret) {
+			enable_irq(dwc2->irq);
 			return ret;
+		}
 
 		ggpio = dwc2_readl(dwc2, GGPIO);
 		ggpio |= GGPIO_STM32_OTG_GCCFG_IDEN;
@@ -835,8 +799,35 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 		dwc2_drd_resume(dwc2);
 	}
 
+	/*
+	 * During suspend it's possible that the power domain for the
+	 * DWC2 controller is disabled and all register values get lost.
+	 * In case the GUSBCFG register is not initialized, it's clear the
+	 * controller must be reinitialized.
+	 */
+	lost = !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
+	if (lost) {
+		/* Drop stale low-power state before any sleeping recovery step. */
+		scoped_guard(spinlock_irqsave, &dwc2->lock)
+			dwc2_clear_lost_state(dwc2);
+
+		/* The PHY may have been suspended in host or device mode. */
+		dwc2_uphy_set_suspend(dwc2, false);
+
+		if (dwc2->dr_mode == USB_DR_MODE_PERIPHERAL)
+			ret = dwc2_phy_init(dwc2, true);
+		else if (dwc2_is_host_mode(dwc2))
+			ret = dwc2_hcd_restore(dwc2);
+		else
+			ret = dwc2_core_init(dwc2, true);
+	}
+
+	enable_irq(dwc2->irq);
+	if (ret)
+		return ret;
+
 	if (dwc2_is_device_mode(dwc2))
-		ret = dwc2_hsotg_resume(dwc2);
+		ret = dwc2_hsotg_resume(dwc2, lost);
 
 	return ret;
 }

-- 
2.43.0

