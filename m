Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897945;
	b=5G60Opm2U8M6icEjocjlkM+9jHphPA7Ow1WVF5H4r1sHk8jcNpGhID+OyMJGI5N6xZfp
	 DLjAryCR+Nngg0llMwCRTUZ+yO8VxqOr0ewKaHfzTY1K6mX9KNjvUtg2yZ0TZLloiIfqi
	 C1WhOM11BXJbtBpF8Q+wlKKg5DlSncqyoMXurxOYOKtHk74522Jupd7G36i6Vm4oqI5eS
	 5+CZ5kbo203rYuj2ZJcoPwttuBYRLD/YZeOAQFzBkTT46+iOuMixVNVCmupcrT6kq9yRM
	 9a5O1kMP6fOkIcsqdB1zQt24nZ/H9EGptL/jJ2ANNXozAbvlqQ2w0XsOaux22NkWYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897945;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7PpnORUD0SXsVlHSff9nHyjEPoHiLhE2qo7d82sKnbw=;
	b=yzPC0QMNcDG/0hvIyI7qwSgyqOyR3Di/3GfL9ngZE0KFTr/Z/9moi5XfPKL3AzhtEywU
	 qCJ93AYvyTV8lIB6/fIjE/qBhGo7iSmCuAMuI25lzXVThjmCOZC1DfNs7q0VuKi9fjOtU
	 va2qEwwvxoS0hFYhnYNnoTITkCGW5CQPA3ILdb/3/HcFHdniL/IbzXo+nKc3HGkMPmPv1
	 d1Vz/7ovXIaNqaj82nNm9tMXFKfNZrveOqxInZlvDX9uP4uG3Da2yNbTrX1Ym326kq/vH
	 n/Fn7Rgv64ZHSD9yTX37HW5X0FUQPRn2rkjbZ4sWYgeznWopavfBMaIYIxaph33MVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d0IxnHWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742D7606A681
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d0IxnHWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78951F0092B;
	Thu, 10 Dec 2026 10:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897945;
	bh=7PpnORUD0SXsVlHSff9nHyjEPoHiLhE2qo7d82sKnbw=;
	h=Subject:To:Cc:From:Date;
	b=d0IxnHWrLH8KuUGGi9U2t0oo5IdOwnvP63V4GQSxRShVld08dSScQzquL2ePk+lZb
	 mbmqvxCLrJCPKiW3//znmk8a+GJx0USOLtJqgTEBn0Z0+P8CgthHjzbFI0VPagNZ1Q
	 uj7w+kMranCgrqlHmrklvi4CacKtqfdriN26J/mI=
Subject: FAILED: patch "[PATCH] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget" failed to apply to 6.12-stable tree
To: m.szyprowski@samsung.com,Thinh.Nguyen@synopsys.com,gregkh@linuxfoundation.org,noreply@anthropic.com,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:18:54 +0100
Message-ID: <2026121054-matcher-squid-3a92@gregkh>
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
git cherry-pick -x b2fdb6d0bb146b84479262492cc94796b4d528a6
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121054-matcher-squid-3a92@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b2fdb6d0bb146b84479262492cc94796b4d528a6 Mon Sep 17 00:00:00 2001
From: Marek Szyprowski <m.szyprowski@samsung.com>
Date: Thu, 1 Oct 2026 23:39:03 +0200
Subject: [PATCH] usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget
 exit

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

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 372737f4750b..f4aa6a01e500 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2373,6 +2373,7 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 	}
 
 	mutex_init(&dwc->mutex);
+	mutex_init(&dwc->connect_mutex);
 
 	pm_runtime_get_noresume(dev);
 	pm_runtime_set_active(dev);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index a76f669a796c..c7d82a2550f5 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4929,7 +4929,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 
 	init_completion(&dwc->ep0_in_setup);
 	INIT_WORK(&dwc->err_recovery_work, dwc3_err_recovery_work);
-	mutex_init(&dwc->connect_mutex);
 	dwc->gadget = kzalloc_obj(struct usb_gadget);
 	if (!dwc->gadget) {
 		ret = -ENOMEM;
@@ -5027,7 +5026,6 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
-	mutex_destroy(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);

