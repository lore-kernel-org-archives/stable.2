Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923720;
	b=vwvC6s7xnbkP4bmQUTlSke64V0vOee9BWEcNRcRYRKjYYRQJNknkgIu+v8mL1J4hAtTQ
	 DZfb05wpa76eSGpUXy14Mu9+dxIa4HBBO2BBZe9FlRvNP2A30MUEwVUVspJoFXn1g8GhI
	 YvrEY0h6QvsIx8BAuOGA/5TBlNMpVyXhJtUA8oLXLfW80K9MzkAuEfzN7kzTIAOQY58gl
	 Hqz2lULiKVwVeboggKM8vk8ZGDMEfbndpFi5yIxyyqRhjPhQ2DPwiSOWF3iu6Vwe3JME0
	 et6SalrTtRFkkDL485bp5pRV5Jh+EAS+RRMZ+kEL0pvlouL8FhQGt/jRM6OxLSYcnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QhM2H4vYbXDhMibehQe192B2u1/xQlERgZ5MLaRkHmU=;
	b=00TD6iWQpCeeY3PP86l3DdBwY26tw4l/WPZeNpbcwSuPdQrSe8jnp05Z8/r8Jj2Y/mlX
	 As2dBfKXU5i8VirSDL1mCkx0VN2Hi7YOx3Ru89/nF2r/Jjep0fZHsfMXUJx6Ful2vAKtE
	 bOJT3rY+vIJ4r0bGO+1MZSxwW5IOO7zBhkfmS1PW6sOAc/aMlr1/wKjhfVjX4DOkPgzfh
	 CdTMyYl50es+ZLmSgMui3hWTIj/qEpauawQa44IGqGDn4IXL2RezJr5gp57fztDYJnQpR
	 Q2VROqKorlcvkq7gN649E9a0Y7wciupK9pHZehPO1pERvBOPBXwF0oz1mTbfsoxR9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NG/Pg6rU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76832606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG/Pg6rU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37EC41F00936;
	Thu, 10 Dec 2026 17:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923720;
	bh=QhM2H4vYbXDhMibehQe192B2u1/xQlERgZ5MLaRkHmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NG/Pg6rUJAuW6lVFYEo5WHCC26ScH8n2YibBi4GfSeRITTkWpfuzFZ1Vm+mHcVMtD
	 fzwBwra5Gjvncvp7QB5f9oBTMtOhvjaHlPiS/MW29dJC2M4TIpRkNJckvFecTEKCxc
	 USEzaiK2qKIieIwB8P12cL5EHYYnQSkdcSn/1GDkrBy5KKxSvw577tEFM51l5HWsFg
	 HuC6WBp1tBAMBY+yMX5AZtDGf5Vkw0bbo9M5g3LiT88SZW3YKnVX2wgYxv/JYm8fHl
	 ssPBGZBkr4yFQiylV1D4rPbtcXqn+FHkR+BrGDRH3mkQvpDNStzcSAUq0R1iIc/0fq
	 KWr59LroAZEHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Thu, 10 Dec 2026 12:28:37 -0500
Message-ID: <20261210172827.3966762-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121054-matcher-squid-3a92@gregkh>
References: <2026121054-matcher-squid-3a92@gregkh>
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
[ sashal: Initialized connect_mutex in dwc3_probe() instead of dwc3_core_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 2cdb073aff724..b371cccfe0688 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2252,6 +2252,7 @@ static int dwc3_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index e43071e188115..73f4f8e24bbd9 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4891,7 +4891,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -4988,7 +4987,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0

