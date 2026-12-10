Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923297;
	b=AHwAI8pe/CwOMukMm3XVO64E2u0soTsHKPOezZR8JVsv98FP7BzevaTYWeaZGAhVMgLL
	 mgVPqrBtrBKoHfMZ8zSZVXTBIQr8MWpmbIKIZM72MdINfbiENA28q11iZXP4Q1/n/8yAK
	 tSNbbct5JUm6Q1GQsPPQCOMN4JmBQcypuas48cvPCRb6ZvIF0A4+9gtsUguo+S0c4vL3y
	 dPN+F64L782XR4cBimSubDj8RlzF1qpeHsiDkGhKFykr9SVCUxxuyyKvyyftwjYDpeRdA
	 4eWSkFOzo0Eyzx4bE9WxcIIlzkwRIJRq4yCEge0QYxyIQ49yYNfeKY3hPzwg8+SYumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0xpNwUgoOg07cuUP0RW8bu12G/VGL3RFfHmnzeyrbHc=;
	b=tFM44+/uLDkEaUWKWU99ke4m1MnwAewrU6DcZdJemkFmtrDeq/wk4r7KXJ4w4S8XLd4A
	 HU/lJIOZ2IF44MAlW4EbeewFdyg6H9sYngKu6cZS6SKlS2Z4seDgdOT+sCq2SVe8e6Cqw
	 fIAnM/19XFjMgGV8NgoNs0RrYoWuXs3XAKlkNEfhorNIZR7X+QBJXblQA8ekM4gfWrfs9
	 Lev140l6jblXCIgr0psUHhwdQKyg2/RBHB/hD7/uHb+YykAvEOS2jmwFy//F/9iQeMlWx
	 6OMqu9KrmPaKfJqpVUigTJ7OvjDSNPdnPZ8Wy99Ev7wQ59CW1vHGXQClYUyV6R3d85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmbSyqsO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03F606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmbSyqsO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A161F0092B;
	Thu, 10 Dec 2026 17:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923296;
	bh=0xpNwUgoOg07cuUP0RW8bu12G/VGL3RFfHmnzeyrbHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmbSyqsOQOEzF/X3dO5TqJWneOBIwB3wn2a1ZALjZDYpZ4KEiCc71zp84zRDGYCB7
	 y2MrC4ZSX6uX9KSNCRfJ9opZn70pfGAuBq4k2qoIZc0b+Yg3JJ+iufHesvun9m4Zzp
	 aUEQpwBtsVgFkc/cMNuB6mlXCpL0XSjddb9ghJUQWgX85uPyhn9hDT0WsOlCwx4Jtv
	 9MXzAFZkUF6iANEhE8IumoIJL7Dq8jHFFhwOXO7o49AEiWYsWn4CzljY7cBe9/dHfF
	 u7HcANaWnTOSNr5Kpo5Kw7EZjX95Ro7ZBwm/CIWQR48l4RscpxgS0za8HLzV8+rdOD
	 /hB5Q4hvHjysA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Thu, 10 Dec 2026 12:21:34 -0500
Message-ID: <20261210172125.3924241-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121054-elude-scandal-17cd@gregkh>
References: <2026121054-elude-scandal-17cd@gregkh>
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
[ sashal: Adjusted the context in dwc3_gadget_init() for the existing kzalloc() call in place of kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index f0a9bb5754a39..8ed81a05da124 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2302,6 +2302,7 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 96a9930a20d81..65dc47edd3b11 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4918,7 +4918,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -5015,7 +5014,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0

