Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981676;
	b=ngt7n1PwSPdlci6G3OwJqQ6eN1pTkjnvy75nLRK6+uO6PIycnAwKWc/yI/9XGtXz6UZv
	 xJhr9kEUO8IQP8QOtjlpZnwz0H/CaRw20pHd47E/4x3fzg+ZgFOJzWmPF0lLzfMxp/iOL
	 zg32KsCbVRz7b07RxfxrP4LMYb+TmiM7I4qTvpssWuv/qoCR8dFKYjnikWlNqdEP782aL
	 NWbaUuJNLaYuCRQL5tHwdDuedjS2g4eOBAW36YqvTTicdlGTLksVqiEOKr6d5onEg24i3
	 IFh/t5ouqZcbkGerm1eac9twMvTYsHZsLbRJF6XRKPLmA291YcH0ZV8bZnOhKT9fUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981676;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=s155imQXPK9jLKvdrTJPpYV8h15tomzRyTXS8gbWuTE=;
	b=WHt+C6h7+EMBINMsk1A+ZBP+Oxh8BP1AnAjllRlltohpVNDUNC6yxEZ6FrILfehGfolm
	 91bb0zIVonnRKWku8xsXBu+Ghya1Ak0J1Nuj+65CvA06mIkeRfuOEz5QaWh0Nt6VSiRcO
	 lFiqVOCyGJH85b4GhZN2ahHTscnVDRYy63Tg77C7TbdnE1ppVAIAmwtV2EVfyHKiWrrO9
	 go7RR7Y9AZKP3F0HgRioTO/FhIgfD/8R468sF66SGsJ8emLW2PrfHBMbXZLAGdH35SebD
	 3EKPGPSbgeTofjnk53sH039Eq9V6XJPl1dOOt4I8KtYIZu9KZGivu1iF+SvrRDI0Owg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U7NhzwTE;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A363606A31A;
	Fri, 11 Dec 2026 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U7NhzwTE
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096fd334;
	Fri, 11 Dec 2026 17:34:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] e100: create the command block pool before register_netdev()
Date: Fri, 11 Dec 2026 17:34:30 +0800
Message-ID: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26474488003a1kunm08ba54fdd1777
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxkeVh1LQk0dSUsYTUwYQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=U7NhzwTE4tm5NjeknweLkM+nMTTtfR8y7aHe5yGXU2SvT5MJaP3vnO9PE5+dfr27OuJ1LAFZLrKYX44L4PGlO/DTy0vqrs51RHPPhaP07lfDbn+LE9md537GXDQ6C3VTojpy8ISHzxdqTZ+4YtJh1cDQUhMB97SlFrPPOyO78Dw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=s155imQXPK9jLKvdrTJPpYV8h15tomzRyTXS8gbWuTE=;
	h=date:mime-version:subject:message-id:from;

e100_probe() registers the net device and creates nic->cbs_pool with
dma_pool_create() afterwards.  register_netdev() publishes the device in
sysfs and releases RTNL before it returns, so the interface can be brought
up while probe() is still between those two calls.

e100_open() then runs e100_up() -> e100_alloc_cbs(), which passes the
still-NULL nic->cbs_pool to dma_pool_zalloc().  dma_pool_alloc() takes
pool->lock without checking the pointer, so enabling the interface in that
window dereferences a NULL pointer.

Found by a static analysis of probe() ordering in network drivers.

Create the pool before registering the device.  If registration fails,
destroy the pool instead of unregistering a device that was never
registered.

The crash seen when the device is brought up during the window:

 Oops: general protection fault, probably for non-canonical address
 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
 KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
 RIP: 0010:kasan_byte_accessible+0x15/0x30
 Call Trace:
  <TASK>
  dma_pool_alloc+0x66/0x400
  e100_alloc_cbs+0xe6/0x260
  e100_up.part.0+0x17/0x1e0
  e100_open+0x50/0x90
  __dev_open+0x231/0x460
  __dev_change_flags+0x2e9/0x390
  flags_store+0x11e/0x150
  </TASK>

Fixes: 98468efddb10 ("e100: Use pci pool to work around GFP_ATOMIC order 5 memory allocation failure")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a Linux 7.3 debug kernel (KASAN and LOCKDEP enabled) with QEMU's
i82557b NIC: rebinding the device while the register_netdev() return path is
delayed with kprobe_widen and then writing IFF_UP through the sysfs flags file
produced "Oops: general protection fault, probably for non-canonical address
0xdffffc0000000005" and "KASAN: null-ptr-deref in range
[0x0000000000000028-0x000000000000002f]" with dma_pool_alloc, e100_alloc_cbs,
e100_up and e100_open in the call trace, in 3/3 runs.  The report is raised by
the KASAN check on spin_lock(&pool->lock) at RIP kasan_byte_accessible.
e100 is built into that kernel, so the patched module could not be loaded to
rerun the trigger; the changed file builds with W=1 and default flags without
new warnings and checkpatch --strict is clean.
 drivers/net/ethernet/intel/e100.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..27232358e65e 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -2945,10 +2945,6 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	pci_pme_active(pdev, false);
 
 	strcpy(netdev->name, "eth%d");
-	if ((err = register_netdev(netdev))) {
-		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
-		goto err_out_free;
-	}
 	nic->cbs_pool = dma_pool_create(netdev->name,
 			   &nic->pdev->dev,
 			   nic->params.cbs.max * sizeof(struct cb),
@@ -2957,6 +2953,11 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!nic->cbs_pool) {
 		netif_err(nic, probe, nic->netdev, "Cannot create DMA pool, aborting\n");
 		err = -ENOMEM;
+		goto err_out_free;
+	}
+	err = register_netdev(netdev);
+	if (err) {
+		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
 		goto err_out_pool;
 	}
 	netif_info(nic, probe, nic->netdev,
@@ -2967,7 +2968,8 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 err_out_pool:
-	unregister_netdev(netdev);
+	dma_pool_destroy(nic->cbs_pool);
+	nic->cbs_pool = NULL;
 err_out_free:
 	e100_free(nic);
 err_out_iounmap:
-- 
2.43.0

