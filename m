Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926037;
	b=YoENr8/ibc6eOF1EwYZPvyFe/0wYYaXtcU2xxkx3PgKSmzgyzNQbmRHu++tKPLERzUH/
	 T9M1JUs31oMI6ESFgVOM7Tmsa4xLYell5wS9m0Loj3y8on1mtHEIK6ypwKvqyef61BTPU
	 AbYS9/32QmXPPGO31eQIvXmBSJtUQ5WDDwVYoFAPUpB0RCCGSpHoB2A0Qxfq44RARmcNs
	 NAweaUOTSmZ8GNvmwmN+/onnbVrfA/gvv5O/uY/IImsD146w4VlXOJLupnpCG8cXyHB2Y
	 f/vj8Xd322e9EwdtFnK3E8LMN9QoMRuvR96nQzLX37w2GrAVcBvimSIB7Uxd9bmH2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jkD7e9gr6pfFlq9SdYQHdunKCjRqyRBuSOv8HIJ2hJU=;
	b=mIkC+xjXKV0B84K0oOVLGFEH64ZgH//bEE9GHhNxb28tkAb6ed8cSrd+yyufNkZbQlDQ
	 n/018ux6CaV19p8NMRQPBKSsxG9VHWvEyB1aJJenMqmuDdtPqFISTMjKcGO2FJZAyR5Xt
	 a4qNoDiFfbGVTaOU9aLCUPb1At3xSUL5r37gIV5CwjlkAp3DAzezp70YSoV9GM9ks4Uns
	 VsZpu6UijQiz8HFqGT2t6iamgPsREcflE+1gAeuzl00TTWkZlc7ptxQdAu8F8twB7Nv4M
	 Jq+JB377yFZhn5hTUnVS/OeIZxcdsNFln21iPB2jBAjqrdMJ6yAprjcKK8QNIZ5P8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RB+zm/lt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF58606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB+zm/lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379251F00A12;
	Thu, 10 Dec 2026 18:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926036;
	bh=jkD7e9gr6pfFlq9SdYQHdunKCjRqyRBuSOv8HIJ2hJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RB+zm/ltA+wzkWNCEorT4SYob3GgxQKzSWGEpmo2KDO2BLTYW+AUBJTEtN3WuriQm
	 5/uurpEALvSp8nmSljczTaxsLZwx6Lph3pvOi0+SDYAzNvcxs7quBPbV7ZXsd6YdvM
	 OUWa/ITe9Q9Wo/WxZzF8BYI5X5f99RbZRUpuAG0sMAtMmgnM/9WWUctOkt07HVkEJ6
	 Cxa9mZ1ZPfwc+7102/nnH/C9GPzFXTcHOsCxOBph7x6PEICQS970Q9DbvXyznGm/xa
	 nGfekvRYYdAusxPmk8A1LhEcJ6avHaeGmJybQBCEMLe38lwzu2J9BXR7/h+ei9giY+
	 +zwqd3BlQMRUA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nhat Tran <nhat.tranminhk2@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] watchdog: core: Don't report time left for a stopped watchdog
Date: Thu, 10 Dec 2026 13:07:14 -0500
Message-ID: <20261210180638.3978399-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121015-matador-villain-720f@gregkh>
References: <2026121015-matador-villain-720f@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Nhat Tran <nhat.tranminhk2@gmail.com>

[ Upstream commit 7ad760b1be330ae39e67fa0f405bb6518f82c861 ]

watchdog_get_timeleft() calls the driver's ->get_timeleft() regardless
of whether the watchdog is running. It is reachable through the sysfs
timeleft attribute, which is world readable with CONFIG_WATCHDOG_SYSFS=y,
and through WDIOC_GETTIMELEFT, also after the watchdog was stopped with
WDIOS_DISABLECARD while the device is still open.

Drivers may not be able to access the hardware while the watchdog is
stopped. omap_wdt only holds a runtime PM reference while the watchdog
is running, so on a BeagleBone Black (AM335x) reading the counter of a
stopped watchdog triggers an external abort. Any unprivileged user can
hit it through sysfs:

  $ cat /sys/class/watchdog/watchdog0/timeleft
  Unhandled fault: external abort on non-linefetch (0x1028) at 0xf9e35028
  Internal error: : 1028 [#1] SMP ARM
  PC is at omap_wdt_get_timeleft+0x4/0x14
  LR is at watchdog_get_timeleft+0x24/0x130
  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from timeleft_show+0x3c/0x80
   timeleft_show from dev_attr_show+0x18/0x4c
   dev_attr_show from sysfs_kf_seq_show+0xa0/0x138
   ...

and the same happens with WDIOS_DISABLECARD followed by
WDIOC_GETTIMELEFT on the open device, once the module has idled:

  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from watchdog_ioctl+0x494/0x668
   watchdog_ioctl from sys_ioctl+0x128/0xbcc
   sys_ioctl from ret_fast_syscall+0x0/0x54

If the ioctl comes before the module has idled, the read succeeds but
reports 59 seconds left for a watchdog that is stopped.

A stopped watchdog will not reboot the system, so report 0 time left
when neither WDOG_ACTIVE nor WDOG_HW_RUNNING is set, without calling
into the driver. This matches the software fallback for drivers without
->get_timeleft(), which already decays to 0 once the watchdog is no
longer pinged.

Tested on a BeagleBone Black: with the watchdog stopped, both the sysfs
attribute and WDIOC_GETTIMELEFT after WDIOS_DISABLECARD return 0; with
the watchdog started through /dev/watchdog0, timeleft counts down as
before (59, then 56 three seconds later).

Fixes: 452fafed839e ("watchdog: omap_wdt: implement get_timeleft")
Cc: stable@vger.kernel.org
Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>
Link: https://patch.msgid.link/20261121052950.287506-1-nhat.tranminhk2@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Changed the bare return in watchdog_get_timeleft() to return 0 because the function returns int. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/watchdog_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index e2bd266b1b5b3..d093b01cd4788 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -432,6 +432,9 @@ static int watchdog_get_timeleft(struct watchdog_device *wdd,
 {
 	*timeleft = 0;
 
+	if (!watchdog_active(wdd) && !watchdog_hw_running(wdd))
+		return 0;
+
 	if (!wdd->ops->get_timeleft)
 		return -EOPNOTSUPP;
 
-- 
2.53.0

