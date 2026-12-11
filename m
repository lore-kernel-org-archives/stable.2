Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980714;
	b=NQRlhEYNG3eoJwArkYq5OZrxb3SdRNbIkJt+jxpq4utHx/ZM5LfzREaomfT/f47xT69O
	 cLxMl/HSjVPBCOswhM2wIpeEeLPxRZ39ce2x5MMDDlaQ6gldfmMTMTGpnkgnByfLV1TZa
	 ZRHAe9gMmege3eAW4RD1FfqxTBO4mIlsbWBUwgdaKUaVdqmu+7bQwgTLX4+7lr9ApUauV
	 j6TPsht4jYl/l0wHZqt/kSV2uiQ5gP3GIj5kSvOw0dki065ujZn8JnexyWFemtM29I6x3
	 RTsgBwzKtZjEJJVjZfLjf8nWeSgBBnGD6NB6OIl0hhJhNKcBIDP23njgHSFGrgkEOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980714;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=98g538xhv0iPzdXCt2XlbwzWrifqrzHEbu6rvMp7gaI=;
	b=bLTnksls4Nn06EtatKOUKuxsI2VFmL93EX6KEgjb3DRQ5FNg1BnfrkDhSWyBx4k4FbOw
	 gjJK5Ggx1PuJRjOdUVKjQovpLdkvCw+CFivyG05bDvKxJnCwZ7yxy9KmUYiS4/DdoaHUt
	 NSBZdUbAa9bCrieGRO/im3Bot6LoJlCflO/9lwLNPrfTuULsAzbeC2kNJPmFAmXCAhjV7
	 rx1Uxuj5zLDQasJN5f6Qe1P1KLlRHayjW5og4BcfO/ffpC70NuMYSM+AizwCR9WEE59VA
	 26cbAP70geQEGijqYt3C5d3rndt7XbEW5747Wvxiqp5vyrb83TzQe/yh87RyU/5DyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B3azTAOO;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12BE606A31A;
	Fri, 11 Dec 2026 09:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B3azTAOO
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709646eaa;
	Fri, 11 Dec 2026 17:18:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-kernel@vger.kernel.org,
	Alexandru Ciobotaru <alcioa@amazon.com>
Cc: aws-nitro-enclaves-devel@amazon.com,
	stable@vger.kernel.org
Subject: [PATCH] nitro_enclaves: initialize cmd_reply_wait_q before enabling MSI-X
Date: Fri, 11 Dec 2026 17:18:27 +0800
Message-ID: <20261211091828.555778-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26465993303a1kunm4601c6eccf7f9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGk9NVk5IS0hLTU1CTE9CTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=B3azTAOONj+3Hw9JdUefjEwGHIh7nXDOSI2xQ/m5b6XSAm8vuxR4P1lMCYGuJkwL3X5vXjSPD1EuRDSaJLzDZQ/YQOx0U1KD+SxXQj5bG9dMomu3sFwM9NL7PkF1v2W9zhiTCNTzUTjgdDUHdsqjmesINkVdyuIM9peDsZoANhg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=98g538xhv0iPzdXCt2XlbwzWrifqrzHEbu6rvMp7gaI=;
	h=date:mime-version:subject:message-id:from;

ne_pci_probe() calls ne_setup_msix() and then disables and re-enables
the device before initializing cmd_reply_wait_q, the enclave list and
its mutexes.  ne_pci_dev is kzalloc'ed, so a reply MSI-X that arrives
after request_irq() reaches ne_reply_handler() with an all-zero
waitqueue and wake_up() faults in __wake_up_common.

The device is enabled again at the end of the same sequence
(ne_pci_dev_enable()), which is exactly when a hypervisor reply or a
leftover notification can be raised, and nothing in the probe
serializes the handler against the initialization.

Initialize cmd_reply_avail, cmd_reply_wait_q, enclaves_list and the two
mutexes, and record ne_pci_dev->pdev, right after pci_set_drvdata()
and before ne_setup_msix().  The teardown paths do not touch these
fields, so their failure handling is unchanged.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
 Read of size 8 at addr 0000000000000000 by task sh/90
 Call Trace:
  <IRQ>
  __wake_up_common+0x62/0x110
  __wake_up+0x36/0x60
  ne_reply_handler+0x3d/0x50 [nitro_enclaves]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_edge_irq+0x1a1/0x360
  </IRQ>

Fixes: 89308c11ae3b ("nitro_enclaves: Init PCI device driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with a QEMU e1000e
as the MSI-X stand-in (its MSI-X table lives in BAR3, which matches
PCI_BAR_NE); a stub maps the OTHER interrupt cause to vector 0 and
raises it through ICS, and kprobe_widen holds the probe after
request_threaded_irq.  Before the patch three runs crashed with
"trying to register non-static key" and KASAN null-ptr-deref in
__wake_up_common (stack ne_reply_handler); with the patch the same run
delivered the MSI in the window and the probe continued with no splat
(it then fails at ne_pci_dev_enable() because the stand-in's MSI-X
table does not return the NE version register value; that is an
artifact of the stand-in).  Compile-tested before and after with W=1
and default options, no new warnings; checkpatch --strict clean.

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 3e1455d50526..c20c3247abd1 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -499,6 +499,13 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	pci_set_drvdata(pdev, ne_pci_dev);
 
+	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
+	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
+	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
+	mutex_init(&ne_pci_dev->enclaves_list_mutex);
+	mutex_init(&ne_pci_dev->pci_dev_mutex);
+	ne_pci_dev->pdev = pdev;
+
 	rc = ne_setup_msix(pdev);
 	if (rc < 0) {
 		dev_err(&pdev->dev, "Error in pci dev msix setup [rc=%d]\n", rc);
@@ -515,13 +522,6 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
-	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
-	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
-	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
-	mutex_init(&ne_pci_dev->enclaves_list_mutex);
-	mutex_init(&ne_pci_dev->pci_dev_mutex);
-	ne_pci_dev->pdev = pdev;
-
 	ne_devs.ne_pci_dev = ne_pci_dev;
 
 	rc = misc_register(ne_devs.ne_misc_dev);
-- 
2.43.0

