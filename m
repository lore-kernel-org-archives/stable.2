Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924066;
	b=ZU5vDk77CsUhHrqtbubMlnCQ61XmTY9NG0mWws2/yLej3KRs6RSsx+2Gpps29ovEI5Hw
	 usYTlPqclcb5x7Z8mDTTMGPp/Mjb2acM3zmYee01xNy2p8SSLA8W01JL3TipcyhDrMSdY
	 DIxINeZWNkyiDnAoE21umiixGNtLrG+N7ZkjlMfwswJeJPYAe4VnMImQMRAytBCb94vH6
	 0G/kX3LmXu1NgPpn7vFlJTfv0npxB9j7a0cv5D9Y/Bmr/fkbI5pIX2UXYUpf21z3P0saZ
	 PcAcYSsfrvQ2bATxRE3oyLlWVmFTabQcyPGTePqPH3cr5PGNnkC7yA69OSohTXMT6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xmH0Q4KpPNlpOHsizAegoGTDAhm6NXI/TaybgCA1xiU=;
	b=Po5FVqRUj6NueOxS2l+90PughaUz5Im34CrLWB978HMexGr1VX4gT4IKdMWkPqfjrhv0
	 VebuBh9C03aMxQADli6xCEAlA+30DJfhQ4pJ4cnQonthizm2feYMsSr4sjTee8iCLFp1p
	 4x6Hy8ug1woKXf0iw4Hxb+YjtaDynglFO1+q8+5OHHowWqIYHUdKch7/k1WMhFFULucqb
	 GmU1MZsHxj1NCux1jh3IvCMM2pA0MUWBuQEcYl/JYDOjdLy4MZz/+Lz2KxSquFzMpHDKr
	 zZ4v0CBiUiRcBnhyJ6jUKdi++UEqL36lmkBrPxaOKnIFrUnQg9RUSxVH7d1THQxjN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6GQgYeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED61606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6GQgYeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0800D1F0092B;
	Thu, 10 Dec 2026 17:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924066;
	bh=xmH0Q4KpPNlpOHsizAegoGTDAhm6NXI/TaybgCA1xiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m6GQgYeWDN93E4cZ2qtTfBHn8LdXQ0JgJFfork3T4ABXCihTWJbSikPBrSquyYHYy
	 W9nMXQxGoznnogKc9FrdMeAGb5MMdx3BzxraSpwfUk0jVsKEWYtoo/fMAFY5dY7RzZ
	 lK2BubBHitBRQMJOrDnp6IkTSi36PxXG42uSdMMwmoEHKeo8tS9bW3I0jMjKFFWL6V
	 gNYRsSWM5FE3UdvMdP8yOpmG+wiU8xyq99nVr2tOmgw+/qnNzVsajxHCndRg0Uiq8W
	 0k/+GzbaheWpfsNdlrr2lPvONgvpr/CyIK+NlMhORLYFiiMabyb2N3g/DNPvct4p57
	 L3c4O5RPHLfDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nhat Tran <nhat.tranminhk2@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] watchdog: core: Don't report time left for a stopped watchdog
Date: Thu, 10 Dec 2026 12:34:24 -0500
Message-ID: <20261210173407.3913018-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121015-blend-among-8d38@gregkh>
References: <2026121015-blend-among-8d38@gregkh>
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
[ sashal: Changed the bare return in watchdog_get_timeleft() to return 0 to match its int return type. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/watchdog_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index 4190cb800cc45..fc0df6ff8b549 100644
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

