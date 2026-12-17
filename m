Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524306;
	b=vtKbFlkV1lLlXZKk87HpPlJVp4yYlfvwnFa/F3ap0UG0IYw6ZhiDWXsp7bjt5NEO5rfU
	 xyLqg4KVTTejBBGakSwXbo8G5QC49W1MOqdDwd1G1szfC4WIi9zn3kJpLNXDe632Ftz/K
	 yXt9RWqLGhln9AVh2jFdY4QnB9SIiTOUqXflG6XlR2PuhI4kKIolXjCUQPQcS65Gt1LsW
	 9s3flfDclxX667Uls5lYyoGxuMo6Z0HsC+KYwcpQPHSUVgcia9enejCdAyt4J49rFVZaP
	 TmYaxtHcYyVU5u31ProWBa0XVdJ0MtG4H02p36Ixq4XSzO83ufyzSVlqOmsbNx3Whgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sFXOqiU4dBR9kWt30vZeyrk+vNsRScj0XGNBsdndaIA=;
	b=yg65y0IGwD+gEN870Hq+bprfiZHpIRwlS/PtdHUuYFTx4bqOwAe4VhPat9NAOXdxRwMl
	 /NJNd58XS9yMWVT3p+9fe813c0ImuQujQ8BA3in0Fy77MitETEgpBiCA9sik5ZQIAPTJq
	 W59UOv8mjJiKvKOVG0zaTKJqCJ/nHm6LpyyusnLemVDmKXbSMqqeVGjayTKH9HzCpSBn0
	 MJWLmMcsqWjwtgAOqF1KCS0Q18BGcMk9oQ872kKohT32wxpFct1i1KWzvoeMPoHTvonen
	 /dycphfhUwq/xaLB2WxWUbhsMVE0d2R/eex9Rr5yKPBleDEbFztozWFfXCLSEuy6b4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+MuqK7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CB0606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+MuqK7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73B61F000E7;
	Thu, 17 Dec 2026 16:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524306;
	bh=sFXOqiU4dBR9kWt30vZeyrk+vNsRScj0XGNBsdndaIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C+MuqK7dIgV4uI5y4GYIP051MyUArKxI/1jbtou2SqOx4wexQS1iknj8/CimjsK7r
	 n/ZEJ2bzqE7Lb+x9k49Br8XncsNyzwQP+1aHdjW3D0IxUvu1xJS3NkWLJnO/qXkdx9
	 6liEpHwTWibPjrIeaHnIAmcQyVlSeuQqYQzz6D/dmf7zkupw3IbGlVxJHd447MhddA
	 VGmRuzSx+FXVi0GKN0HFMJB/8IXtt/FyYJV9EbN0zSEzu0SkaNgL09WLf4y2mB5FTe
	 S8/j4ZNurf0NjJrXzA9gLWCThxn7jwrjj+gaZSBxhO98oquvLZViX/CoGqR7kA/zaK
	 M+6zLdgYpp8FQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] watchdog: dw_wdt: Stop ping worker on system suspend
Date: Thu, 17 Dec 2026 11:18:23 -0500
Message-ID: <20261217161809.3315142-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217161809.3315142-1-sashal@kernel.org>
References: <2026121641-detonate-tanning-2369@gregkh>
 <20261217161809.3315142-1-sashal@kernel.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 050604ae00f10fe8baf633ea403c6a0b94ff5f50 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 9ad36a380d48a..adfdbc8d351b7 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -666,6 +666,7 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 
 	watchdog_set_restart_priority(wdd, 128);
 	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_ping_on_suspend(wdd);
 
 	ret = watchdog_register_device(wdd);
 	if (ret)
-- 
2.53.0

