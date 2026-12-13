Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182125;
	b=hFAHWvtqm0oGMq9133Fzd0oqkC0+4RNBSv/6L+3VahRRVvOaYbhOm5u+lsgMpW2Hqbv/
	 FLx/NQxAMVIjhQPgIPCjLPN11NCg3gtFkUepS1yT7eGCTQdxRqGyF5/916BNW49HaqZhV
	 7b/b6PA2ePjfMY3FUYcGtCkygYm3/yohMBH2S62X6yvrbaUdoQTEsqBYR7UzKaUl91aOY
	 iBPAeFoYy7nhz+7I088nQJM8vAuafGhu5GQJcm7GoCvu53AZ1RkjzywlCC8nn0Oz8tGhB
	 SfPyVjiT+Q5hAnpqAYixOHcHJCMno7UNmfGhT9ugGsa+XlZ+1Ilfa8CjaC4Ug7BOwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182125;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Uq3sRQcNQ8vLZtGnYQh9qK3EdyzU9AYB9McheUGGGI4=;
	b=xYpIz/ZsJvaIta/8nHJKi7MTLPUOUxY6WQbe+/fytjhNbeNr3/ASoRvJQWHeqU5BtKvb
	 H4AjLl1W1m/qv7cGEGDy1+T9ZMrrqxCmb5jbdX/Ou/oz1K7fByM8MsEIBxSgZeHlb+bke
	 Vfzz+0pwTieoRTryTlTVZOdrz1y7GhcL/c+/+T8GIY0JmL2poo4m0u3uY7phjMkgFaM/X
	 iilzgFnlDwDExjW2GOx/YBTvblQOwfH9l4ZoLXrYXUJWPRlpmkaaJfUTGHuFhAkBb61Mu
	 kqmfSzZJSeEzYTxMYI9PPENjozaVIE0dfNMXHK9tkZ5G5FzIPjCWtLo5rjUmRShj21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bkpn1vn2;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A97606A329;
	Sun, 13 Dec 2026 17:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bkpn1vn2
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bc546a7;
	Mon, 14 Dec 2026 01:15:18 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Scott Branden <scott.branden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2] misc: bcm-vk: create tty workqueue before requesting its IRQ
Date: Mon, 14 Dec 2026 01:15:17 +0800
Message-ID: <20261213171517.1607614-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa27066d86203a1kunm8b963c1a16362f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSx0ZVhgZQx5JSE5KT0pIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bkpn1vn24Afjp+ff9dThwqZvZNzj15fWjOBYKI1hE7MgL6YlWqo1t+AG323EyboJkb2Ug/BqhyXtqF3zeaZslNKJezf2iBVlm2crr9Ad4nHFgW5u+drVmEdh31taLnl/sFEp9laRhq3sSgmmy+6FwTfWTYfPjv0WK+S5crnn4cE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Uq3sRQcNQ8vLZtGnYQh9qK3EdyzU9AYB9McheUGGGI4=;
	h=date:mime-version:subject:message-id:from;

bcm_vk_probe() requests up to six MSI-X vectors with IRQF_SHARED up
front; the loop that arms bcm_vk_tty_irqhandler is at
drivers/misc/bcm-vk/bcm_vk_dev.c:1386-1393 (master b3b75d4f18c4; the
file is identical to 292ac9b693fa). vk->tty_wq_thread, the workqueue
that handler feeds, is only created by bcm_vk_tty_init(), called at
bcm_vk_dev.c:1448, which runs INIT_WORK() and
create_singlethread_workqueue() at
drivers/misc/bcm-vk/bcm_vk_tty.c:279-280.  The handler itself
(bcm_vk_tty.c:52) calls queue_work(vk->tty_wq_thread, ...) with no guard
(:56) -- unlike the msgq and notification handlers, it does not check
bcm_vk_drv_access_ok() first.  misc_register() at bcm_vk_dev.c:1413
additionally publishes /dev/bcm-vk.N before INIT_WORK() (:1419),
create_singlethread_workqueue() (:1422) and bcm_vk_msg_init() (:1429),
so an open() can reach bcm_vk_open()
(drivers/misc/bcm-vk/bcm_vk_msg.c:974) and the spin_lock(&vk->ctx_lock)
in bcm_vk_get_ctx() (:218) while that lock and the pid hash lists are
still zeroed; they are only initialized in bcm_vk_data_init()
(bcm_vk_msg.c:941-953), reached from bcm_vk_msg_init().

Once devm_request_irq() has returned, the tty vector is enabled and an
interrupt from the card runs bcm_vk_tty_irqhandler() with
vk->tty_wq_thread == NULL; vk comes from a zeroed allocation
(bcm_vk_dev.c:1292).  queue_work() ends in __queue_work()
(kernel/workqueue.c:2416 on master), whose first use of wq reads
wq->flags (:2428) -- a read through the NULL workqueue pointer.

Trace from a v7.3 KASAN test kernel with an unmodified bcm_vk module.
The probe thread was held for 1.5 s right after misc_register() by a
kretprobe test module -- in this driver misc_register() sits between the
tty IRQ request and bcm_vk_tty_init() -- and a test stub kernel thread
injected the tty MSI-X interrupt every 20 ms during the hold:

 BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
 Read of size 4 at addr 00000000000001c0 by task bcmvk_stub_fire/98
 CPU: 1 UID: 0 PID: 98 Comm: bcmvk_stub_fire Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __queue_work+0x96/0x970
  queue_work_on+0x7c/0x80
  bcm_vk_tty_irqhandler+0x31/0x40 [bcm_vk]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_edge_irq+0x1a1/0x360
  handle_irq_desc+0x60/0x80
  irq_work_single+0x94/0x110
  irq_work_run_list+0x46/0x60
  irq_work_run+0x18/0x30
  sysvec_irq_work+0x6b/0x80
  </IRQ>
 BUG: kernel NULL pointer dereference, address: 00000000000001c0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x1c0 is the offset of the flags member of struct workqueue_struct in
the test kernel.  The fault is taken in hardirq context and the kernel
panics ("Fatal exception in interrupt"); on a kernel without KASAN the
same read faults directly.

Request the MSI-X vectors after bcm_vk_tty_init() and the message queue
init, and register the misc device last, so that an interrupt or an
open() never reaches state that is not set up yet.  The error paths
follow the moves: a failed devm_request_irq() or a failed
misc_register() unwinds through bcm_vk_tty_exit(), the panic notifier,
the workqueue, the name and the ida and then reaches the IRQ loop, which
frees exactly the vectors requested so far and, after the handlers are
stopped, cancels the pending tty work and destroys the workqueue that
bcm_vk_tty_init() created; a failed bcm_vk_trigger_autoload() now
deregisters the misc device first; and a failed
create_singlethread_workqueue() jumps straight to err_kfree_name,
because at that point nothing has been registered.

Fixes: 91ca10d6fa07 ("misc: bcm-vk: add ttyVK support")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213232407.xnawpc78-lkp@intel.com/
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Guard the tty workqueue cleanup with CONFIG_BCM_VK_TTY, fixing the
  kernel test robot build error when tty support is disabled.

Tested with CONFIG_BCM_VK=m and CONFIG_BCM_VK_TTY=y/n; both default and
W=1 builds pass.  The only W=1 warning is the pre-existing _ttyVK
format-truncation warning.
 drivers/misc/bcm-vk/bcm_vk_dev.c | 85 +++++++++++++++++---------------
 1 file changed, 45 insertions(+), 40 deletions(-)

diff --git a/drivers/misc/bcm-vk/bcm_vk_dev.c b/drivers/misc/bcm-vk/bcm_vk_dev.c
index 88ee3a417616..66aa1b558551 100644
--- a/drivers/misc/bcm-vk/bcm_vk_dev.c
+++ b/drivers/misc/bcm-vk/bcm_vk_dev.c
@@ -1364,34 +1364,6 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		}
 	}
 
-	for (vk->num_irqs = 0;
-	     vk->num_irqs < VK_MSIX_MSGQ_MAX;
-	     vk->num_irqs++) {
-		err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
-				       bcm_vk_msgq_irqhandler,
-				       IRQF_SHARED, DRV_MODULE_NAME, vk);
-		if (err)
-			goto err_irq;
-	}
-	/* one irq for notification from VK */
-	err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
-			       bcm_vk_notf_irqhandler,
-			       IRQF_SHARED, DRV_MODULE_NAME, vk);
-	if (err)
-		goto err_irq;
-	vk->num_irqs++;
-
-	for (i = 0;
-	     (i < VK_MSIX_TTY_MAX) && (vk->num_irqs < irq);
-	     i++, vk->num_irqs++) {
-		err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
-				       bcm_vk_tty_irqhandler,
-				       IRQF_SHARED, DRV_MODULE_NAME, vk);
-		if (err)
-			goto err_irq;
-		bcm_vk_tty_set_irq_enabled(vk, i);
-	}
-
 	id = ida_alloc(&bcm_vk_ida, GFP_KERNEL);
 	if (id < 0) {
 		err = id;
@@ -1408,13 +1380,7 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		err = -ENOMEM;
 		goto err_ida_remove;
 	}
-	misc_device->fops = &bcm_vk_fops,
-
-	err = misc_register(misc_device);
-	if (err) {
-		dev_err(dev, "failed to register device\n");
-		goto err_kfree_name;
-	}
+	misc_device->fops = &bcm_vk_fops;
 
 	INIT_WORK(&vk->wq_work, bcm_vk_wq_handler);
 
@@ -1423,7 +1389,7 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!vk->wq_thread) {
 		dev_err(dev, "Fail to create workqueue thread\n");
 		err = -ENOMEM;
-		goto err_misc_deregister;
+		goto err_kfree_name;
 	}
 
 	err = bcm_vk_msg_init(vk);
@@ -1449,6 +1415,40 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (err)
 		goto err_unregister_panic_notifier;
 
+	for (vk->num_irqs = 0;
+	     vk->num_irqs < VK_MSIX_MSGQ_MAX;
+	     vk->num_irqs++) {
+		err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
+				       bcm_vk_msgq_irqhandler,
+				       IRQF_SHARED, DRV_MODULE_NAME, vk);
+		if (err)
+			goto err_bcm_vk_tty_exit;
+	}
+	/* one irq for notification from VK */
+	err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
+			       bcm_vk_notf_irqhandler,
+			       IRQF_SHARED, DRV_MODULE_NAME, vk);
+	if (err)
+		goto err_bcm_vk_tty_exit;
+	vk->num_irqs++;
+
+	for (i = 0;
+	     (i < VK_MSIX_TTY_MAX) && (vk->num_irqs < irq);
+	     i++, vk->num_irqs++) {
+		err = devm_request_irq(dev, pci_irq_vector(pdev, vk->num_irqs),
+				       bcm_vk_tty_irqhandler,
+				       IRQF_SHARED, DRV_MODULE_NAME, vk);
+		if (err)
+			goto err_bcm_vk_tty_exit;
+		bcm_vk_tty_set_irq_enabled(vk, i);
+	}
+
+	err = misc_register(misc_device);
+	if (err) {
+		dev_err(dev, "failed to register device\n");
+		goto err_bcm_vk_tty_exit;
+	}
+
 	/*
 	 * lets trigger an auto download.  We don't want to do it serially here
 	 * because at probing time, it is not supposed to block for a long time.
@@ -1458,7 +1458,7 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		if ((boot_status & BOOT_STATE_MASK) == BROM_RUNNING) {
 			err = bcm_vk_trigger_autoload(vk);
 			if (err)
-				goto err_bcm_vk_tty_exit;
+				goto err_misc_deregister;
 		} else {
 			dev_err(dev,
 				"Auto-load skipped - BROM not in proper state (0x%x)\n",
@@ -1473,6 +1473,9 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	return 0;
 
+err_misc_deregister:
+	misc_deregister(misc_device);
+
 err_bcm_vk_tty_exit:
 	bcm_vk_tty_exit(vk);
 
@@ -1483,9 +1486,6 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 err_destroy_workqueue:
 	destroy_workqueue(vk->wq_thread);
 
-err_misc_deregister:
-	misc_deregister(misc_device);
-
 err_kfree_name:
 	kfree(misc_device->name);
 	misc_device->name = NULL;
@@ -1497,6 +1497,11 @@ static int bcm_vk_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	for (i = 0; i < vk->num_irqs; i++)
 		devm_free_irq(dev, pci_irq_vector(pdev, i), vk);
 
+#ifdef CONFIG_BCM_VK_TTY
+	if (vk->tty_wq_thread)
+		bcm_vk_tty_wq_exit(vk);
+#endif
+
 	pci_disable_msix(pdev);
 	pci_disable_msi(pdev);
 
-- 
2.43.0

