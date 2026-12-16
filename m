Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420586;
	b=k3UoRRtGsxxRjw9LBixAbDgAUQJvvSWNJA24C8go6fh3WT+MYF0XJ9+X47oe0KSvu0C/
	 dmG/hGSBoVO/EexA1TAQpXAYTMgVbSr6XbGnKbQLa175pcReiTroPCjjScCx9+qgmGtNP
	 15B61Wm1n01K9+XOWSFFe7krL9OYdbhzfaqns3mT/JEGf3yZGtYn56oasr5qBMA7/MGB2
	 9l12NSZXAxEZBvThZEda7VE0v7tlir+FZ42Yx7mDUhHshZc0FYWhovggW5k9Y/sUrXlQV
	 Rm5Vy4f/wCqN6RsmUDGIhxS9sUzOOMTZd55BcdyTniQdSI2Q6X9tN5xmKY3fCZEQjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420586;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qrh0kTm4+UUzaXFlACuzOtTLIDC2X+NqzmHEKL2fZrg=;
	b=5pblrEzcd1/LDpVkXDsHrABX1p/kyL2fGrLjgcRsJnm6LTMf6F0oNlxFgUN2KfUgGh8J
	 id/xY8rc2RsrMr7AdjeTm0igY5zgUs60wr0TmTj+9jNu2x2VAUjdyxnXgKQxIv09QqqVN
	 DReXrwVQV/I/6fzvLoRDLhpgmuhlW4PJQ/B/HsXcNTJvCLs9ToM2dGIw0efgtIlNQ0Es8
	 f3uRmMyT87ZuFimo2dWBdIrWJwI4imchc+0aqewlwFwxJF6E7GfnLTGYgfamU2GpWEl7x
	 phaOX8bNcMX2VjQeEPdUrs5oVT44/EsjT0EszunVkg3jpE+tVi0AjBnBgiA1k/IKbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Me5YrooR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA729606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Me5YrooR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B761F00936;
	Wed, 16 Dec 2026 11:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420586;
	bh=qrh0kTm4+UUzaXFlACuzOtTLIDC2X+NqzmHEKL2fZrg=;
	h=Subject:To:Cc:From:Date;
	b=Me5YrooR8//XzSAxAhoFS7ncUEEAr12tYSImo3BRSvdXcyXKLKtPKGhUYMTcRzsFF
	 Ebo07wbjBAtwDe9FApM2UoPJV+L2sAsHTvha7b4LHvfcgb+4OMn8TLIq754VdeBuYR
	 qS6X7SVg1Bf9ke+iSnCgpueZkTsOKhXtylmmlVY4=
Subject: FAILED: patch "[PATCH] watchdog: dw_wdt: Stop ping worker on system suspend" failed to apply to 6.1-stable tree
To: linux@roeck-us.net,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:47:41 +0100
Message-ID: <2026121641-detonate-tanning-2369@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 050604ae00f10fe8baf633ea403c6a0b94ff5f50
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121641-detonate-tanning-2369@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 050604ae00f10fe8baf633ea403c6a0b94ff5f50 Mon Sep 17 00:00:00 2001
From: Guenter Roeck <linux@roeck-us.net>
Date: Fri, 6 Nov 2026 09:56:54 -0800
Subject: [PATCH] watchdog: dw_wdt: Stop ping worker on system suspend

When the Synopsys DesignWare watchdog is active with the watchdog core
heartbeat worker running (such as when WDOG_HW_RUNNING is set at boot,
when the watchdog is left running after /dev/watchdog is closed, or when
configured with a timeout exceeding wdd->max_hw_heartbeat_ms), the
watchdog core arms its hrtimer so the non-freezable watchdogd kthread
worker periodically pings the hardware.

Because dw_wdt_drv_probe() does not call watchdog_stop_ping_on_suspend(),
WDOG_NO_PING_ON_SUSPEND is not set and the watchdog core leaves its
hrtimer and ping work active across system suspend. After
dw_wdt_suspend() asserts dw_wdt->rst and disables dw_wdt->pclk and
dw_wdt->clk, an expiring timer queues watchdog_ping_work(), invoking
dw_wdt_ping() to write WDOG_COUNTER_RESTART_REG_OFFSET while the
controller is unclocked and in reset. This may trigger a synchronous
external abort, bus error, or system hang.

This did not matter and actually worked as expected since the watchdog
can not be stopped directly. However, commit 1bfe88893808 ("watchdog:
dw_wdt: add stop watchdog operation") implemented stop functionality by
resetting the watchdog core, and commit 0b0ff67cbc2aa ("watchdog: dw_wdt:
manage reset line during system suspend/resume") puts the watchdog hardware
into reset during suspend, causing the potential problem described above.

Call watchdog_stop_ping_on_suspend() in dw_wdt_drv_probe() so the
watchdog core cancels its ping timer and work in PM_SUSPEND_PREPARE
before clocks are gated and resumes pinging in PM_POST_SUSPEND after
clocks and reset are restored.

Fixes: f29a72c24ad4 ("watchdog: dw_wdt: Convert to use watchdog infrastructure")
Fixes: 1bfe88893808 ("watchdog: dw_wdt: add stop watchdog operation")
Fixes: 7985dcee602d ("watchdog: dw_wdt: manage reset line during system suspend/resume")
Cc: stable@vger.kernel.org # 6737912c236a, 7985dcee602d
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-4cde70aa-2cd0-405d-a626-7b41bfe6bbb7
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 7a7ac7be270f..b9a34857810b 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -666,6 +666,7 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 
 	watchdog_set_restart_priority(wdd, 128);
 	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_ping_on_suspend(wdd);
 
 	ret = watchdog_register_device(wdd);
 	if (ret)

