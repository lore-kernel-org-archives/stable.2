Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924930;
	b=2X8bVPaeGucS5hh0X6Pf8vJf8KVc5+9t4/1FzXZq4oE7kyu5ZmYhmWWef6UwvtD9kPtx
	 kYkxI58O4O/eyeWmJwcWw+KO/SO0aQLhjwboLPPt9BTrr/kQDGKBnJ/tEFxzTkZmrUwXm
	 5OQSvmIKhM6k1Eg0mA4KS0XdtdPE6ggO8M7p+642TEKRPUcufeLcRJHs+1uQlL+fIlgx5
	 ULbmwXS38KiHyIR5IxFxs2pJEP0JG8M7lzN/u2oU+mRR1DWKgD8XFVbTjHmV+C/cxWlPd
	 1QDIs2Nuakvk/VvH6hG5loizfmiBXSjZo/rRxEr4FEtLmXQGxeGYbBi92Buy5IChTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G1itI9jsJ7QbkFl/8ROsxsdKi5P1Kzkxsw93wdhHSuM=;
	b=S75ZjFM7RJwBn7+eo0+Ov+3IcY6Udiotzj0GHmLsX7NYHjrtDwvxNnkwivAoNPPKVUPV
	 md8db43m9oPBqxWQif/4CHc4EstGa44brndizoYTJhJDcxTgK9jFNz5wdm/vQeJ8I3SjL
	 yEGUmieuEArFkHicDn0/jAi41oG2nUcq63eu9Zpkg/Ez96OMbUCouHBaF2BfGLEPrVozD
	 j0OdSKoGJEti8MqstKKfNNSdMtZkb/B1g/1sTR39DRmwPtCr0sLOLcMKlLEj13eR9dquC
	 81Wu/Dn2KmBy4eKVIhvcdOYTeBjw/o7y6Q1uSwgt6E+DOAa6CHssGAkrLEjEdqJLPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br1jSiEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D56606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br1jSiEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F5A11F0092B;
	Thu, 10 Dec 2026 17:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924930;
	bh=G1itI9jsJ7QbkFl/8ROsxsdKi5P1Kzkxsw93wdhHSuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Br1jSiEsn3wHYvY+8oGfmZyABop06fpt+cgt2501HjwVZtDIoPjx0krF9LeTtKktE
	 /94YKMOvp1w4j+yyToMEIsQlZY6wHXMbu9rugtXV7g9X5K6zaAgERvEi+MSY2YUNwL
	 YDy1FC0bafvWYfC3/BpNH87sqWQ8xjPuVZC6yz0YCDf8lesUqKxHapcA4aFQ2tw5Ok
	 xtsDsLIsBralCGMOMpBcTg2YOYFgpZIpxY+IJRM829LsWAk1BVOAQCbLEyOUeJMaOh
	 H+PCcdT23RxejiMaoL59ZTBauyNOOCgrDAW8QHLrAQ0Cg77+QNLFHz1vvewmyEA22t
	 /zy6G9lsgNTGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
Date: Thu, 10 Dec 2026 12:48:48 -0500
Message-ID: <20261210174836.3973287-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121055-refinery-ship-b2e3@gregkh>
References: <2026121055-refinery-ship-b2e3@gregkh>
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
[ sashal: Placed connect_mutex initialization in dwc3_probe() instead of dwc3_core_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/core.c   | 1 +
 drivers/usb/dwc3/gadget.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 3ac0de8351f54..60eaafdd86a39 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2017,6 +2017,7 @@ static int dwc3_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dwc->lock);
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 1faa4ae8a9392..3dc6708192c8d 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4905,7 +4905,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc(sizeof(struct usb_gadget), GFP_KERNEL);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -5002,7 +5001,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
-- 
2.53.0

