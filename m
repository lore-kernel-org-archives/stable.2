Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896889;
	b=HMCiZVXfRQmkolnjg0ESRlNw9gQ0SWOOvOLKsaC06ZTdWNUGXFu1biyLaWAV2jTecWOu
	 FvAIRLT0A+BagI87sZxh9JyZrcAzm/yCkx5Khf/zTB/34k70LnBLjSUFNo16Q4WXyYx/j
	 o/lY4icpctkAkspoMmvguLzTkSIRfJ7KNUJmBKelWaADS5ej4cbdKKZLKyHgZXzE+9rhD
	 2qHcEWFIUNN2mwiNeTR68JQy9g3ko08Iq0NiklKjLsKNx3yDHylyg4MuLMDp5+WjTnqgg
	 kCgwxwZ+pu9kBrKFYA6glafP53BBpOUvRSWZ0IOGzFggRj+ZT26O4t2H4n3cWUk9EFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896889;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eX/xd6ciDZQiGPeH8nJEh3dcwqCMSoqonTcgId45BoA=;
	b=ONsYt/zNrL85gYGPY3TmZD6lw+xAhE7dN1tft1uUSaCQSu+sPLiWZw3K5rLo8D9/YjIh
	 S+9Xw4bzBftrECpWAUH79Ajgv1UUi15E309eXiFL8CVR7kPjD0Zri14KT7HKjbLs4F9aT
	 BAux/Z/Ov0aU40TArjtvdTU+fNAiNs3Z57URp+wS8kYwRcszYwJoWBNBRKojrf9RkIS+Z
	 7cM3XMdcT9ek7dAHYgiIH5hzSA4bfvA9orp+lzKwIWRxu72ipF2o36RtoE9zg9diQ58MR
	 RP0fLCrUCORFlS9NPG2Q1YpuqhCUdaqwYeRfTpOcp50vf9aoF5cu9qLx03RV+xZwUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zSABNnyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D1E606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zSABNnyt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF701F0092B;
	Thu, 10 Dec 2026 10:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896888;
	bh=eX/xd6ciDZQiGPeH8nJEh3dcwqCMSoqonTcgId45BoA=;
	h=Subject:To:Cc:From:Date;
	b=zSABNnyt7vaE0QkW9BnwN1u68YLV+gW8chEigvHQYZDZ4PowSahh73aoHphRqz/lN
	 zlt4W/nTxNjikyikOYLp7WXRieEmvt484pkir1Od+wkuIu5yd0FF2/7xThMuuqydAG
	 xDD1reRFnztDzYysuxnEDKFy/q2cmzZvmJvZREGk=
Subject: FAILED: patch "[PATCH] watchdog: core: Don't report time left for a stopped watchdog" failed to apply to 6.12-stable tree
To: nhat.tranminhk2@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:01:15 +0100
Message-ID: <2026121015-blend-among-8d38@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 7ad760b1be330ae39e67fa0f405bb6518f82c861
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121015-blend-among-8d38@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7ad760b1be330ae39e67fa0f405bb6518f82c861 Mon Sep 17 00:00:00 2001
From: Nhat Tran <nhat.tranminhk2@gmail.com>
Date: Sat, 21 Nov 2026 12:29:50 +0700
Subject: [PATCH] watchdog: core: Don't report time left for a stopped watchdog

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

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index aad3f1f1b4ce..9b175730fa98 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -445,6 +445,9 @@ static void watchdog_get_timeleft(struct watchdog_device *wdd,
 {
 	*timeleft = 0;
 
+	if (!watchdog_active(wdd) && !watchdog_hw_running(wdd))
+		return;
+
 	if (wdd->ops->get_timeleft) {
 		*timeleft = wdd->ops->get_timeleft(wdd);
 	} else {

