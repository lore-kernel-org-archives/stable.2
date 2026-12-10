Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925389;
	b=bn3Ku3P/4LqJ7SVQG8hp5HvhG/egmDf6LlxNmAxI4RN6mCP7CWr2JVsOVRFHxdWRdwIT
	 lDUw39ulx2cc7N45Tl0zZSbHH7NH1Ohdx64wKSCO7lnbHnz+zACdyNf+OexK/7cnBueIU
	 GyTEwxGoEO2s8/hR6DfG9E4wVDNd1rDSu6OhpZR9IGWI3YMcpZs8q1+nPzP/Ore7VQQoE
	 M+gs2fFR2iR9a/t7NZx2mqZw8g6E2XwQ0oHrm7FXtds9zQnVBn3cGoh++OqbPviJWLOhN
	 GWySbTI0NSGQyI/10wZjMn4H9VqiP3ogwxJ7tKTQrVbc07aXYf+wlB0r7hOkjw8C3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=scwlp4x+zNYyv3i7W40vpByKzJQKJtGDR9fr2k7Mduw=;
	b=GLgtME9t+HRPZspYADuWubV+7KM5da2nV5aUnhALoRzD/OX9ZBvJq8OF6F4+3iUwW+kS
	 9M8/6P3urTS1X536q9t6CZSnwECdoxFIzkKa5vVoyxcPv3ocJ1e6lEIb6ab/de+zWd7pE
	 2Hr1Hv6Qk0AUQAUKhLRhKEMnLmIoddnpeCnCQfE2HzXjMXkll8L0m8JAY1HHgr6zM39fP
	 kkehSmVHmun09EtCHK9/YoJxP5JlYrcrgRAUMKM0bZvs1Gi607cw7ogOFJMXkDWT+lbZr
	 xefzazygbzqcmoFK0ysSiJXWUDKSu955gqRxOaH2Gwm8IAqNPTcKy0OsuXXdxIe2NEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ksg/LzTC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9594606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksg/LzTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE2D1F0092B;
	Thu, 10 Dec 2026 17:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925388;
	bh=scwlp4x+zNYyv3i7W40vpByKzJQKJtGDR9fr2k7Mduw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ksg/LzTCtdawWee5clyuYjgsXX5yYlPZitRsRrtEQYZ6bW96SLRENsvqTtrznd/5z
	 wcCBIYYDMSUu3iGxe39/rg5SSOqC3Xz90vpywin/ZRgNJtRR+912ZfRDQrGtT5pkZw
	 e46boskT5YW8lL+TUULLg0OHA/K/T85zGpqvcLf0BsQsTlMA2J2FODOJx1+J09G3QY
	 zqB4nldPnjEDWP9Ks1ptwkZt/ATy3X++YojTu6ZglVv1KqZYg4wRz5LGG2u67QngEX
	 dX6jdz5bDm/SfAd460XpBzSAwsBJUS/rcKLXUvpO9rM7wuzF8msL/1INZsNEpI6M0b
	 hppvl4fc6obnA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Thu, 10 Dec 2026 12:56:26 -0500
Message-ID: <20261210175615.3989855-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121055-legibly-remindful-d6c9@gregkh>
References: <2026121055-legibly-remindful-d6c9@gregkh>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit b2fdb6d0bb146b84479262492cc94796b4d528a6 ]

dwc3_gadget_exit() destroys dwc->connect_mutex before calling
usb_del_gadget(), which unbinds the gadget driver and ends up in
dwc3_gadget_pullup() taking that already destroyed mutex. With
CONFIG_DEBUG_MUTEXES this triggers the following warning on reboot:

 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x4bc/0xb88, CPU#1: systemd-shutdow/1
 ...
 Call trace:
  __mutex_lock+0x4bc/0xb88 (P)
  mutex_lock_nested+0x24/0x30
  dwc3_gadget_pullup+0x88/0x150
  usb_gadget_disconnect_locked+0x44/0x1f0
  gadget_unbind_driver+0x48/0x124
  device_remove+0x4c/0x80
  device_release_driver_internal+0x1e0/0x23c
  device_release_driver+0x18/0x24
  bus_remove_device+0xe8/0x1a0
  device_del+0x14c/0x414
  usb_del_gadget+0x90/0xe8
  dwc3_gadget_exit+0x40/0x9c
  dwc3_drd_exit+0xe4/0x14c
  dwc3_core_remove+0x140/0x17c
  dwc3_qcom_remove+0x38/0x120
  platform_shutdown+0x24/0x34
  device_shutdown+0x158/0x260
  kernel_restart+0x44/0xa4
  __do_sys_reboot+0x118/0x24c
  ...

Fix this by initializing dwc->connect_mutex together with dwc->mutex in
dwc3_core_probe().

Fixes: 1ff77cbefe5a ("usb: dwc3: gadget: fix IRQ storm on invalid event buffer count")
Cc: stable <stable@kernel.org>
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20261001213905.3290308-1-m.szyprowski@samsung.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted the patch context for dwc3_probe() in place of dwc3_core_probe() and the existing kzalloc() call in dwc3_gadget_init(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index dbddc1d45fdcc..b34aa36019bf6 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2023,6 +2023,7 @@ static int dwc3_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index bb73fdd666559..ffad8ee4209c8 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4745,7 +4745,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -4837,7 +4836,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0

