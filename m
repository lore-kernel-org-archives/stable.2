Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001270;
	b=jbhbXPf1eoIKaG4g1EB7zqDZIAdUGnXi8NhrsgsjZm/2BXTmmVma900GZ7uLcL9ySvQn
	 k5/VYSYkbyEjZBdA50/UJVOytncYmf5R2+LkxHXUY1upYs+uKz0cbEZGzWsiBXXaVCMdU
	 isocX9MrP6LLHYyZLnkBHOfrIRcNXEBLKL1lLHNV5rr/AZ2PKo1yVGucDKMxAeSVoPmR+
	 v7hErUbye0HPfgtEpgCXn+mxtGNcWh83h4sJeU15z8hJ9o1g0AHX3U60CQE1T0wx4aHD0
	 NaiP3qsRmNsgB+RZXceqELoSWlta/OnROfbsrTyj8dIG5LZ3UivXix1OJXbCZfKc7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001270;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=W+TpyNwG0RepQtBNrMNQ0KjC4dXX66ZM+f+xKwwCPmE=;
	b=dnvonbm60x+qLAjmatQF3JbxI/2e3U26WEedY0BVqziyST2OlzB/mrXIwbhrkCC06IYw
	 pH1kync8QzfOBsEbZppzJiNW5bx5Rvyvf4ltiCObNwWIhuN1/tkEsd4G+ag0I52NbGXY2
	 Ww1QrD8V9NjHG2oXIFD9StU4/8SMn1hIpQsMrgHHUToH0uewI9LnrIBcs72cgBFiYFTF6
	 XHuWw4HwM635mSXKvQL1A9JuV7F+cD2rlw2M+JwMTh5e4IgZ8r5Oul563RbqVrZPo4Dg/
	 6OxCh16jXZI4jJhKMglGFnYjLUYwP3WcmSwVVCudnGBDvWhf22DDXS9Mp4093OuUdpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hGbmgq+o;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4EF606A31D;
	Fri, 11 Dec 2026 15:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hGbmgq+o
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709eb8172;
	Fri, 11 Dec 2026 23:01:03 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Cc: u.kleine-koenig@baylibre.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: mixart: init mgr->lock before requesting threaded IRQ
Date: Fri, 11 Dec 2026 23:00:58 +0800
Message-ID: <20261211150102.1665071-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2659f3aec03a1kunm67861832e2fa0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGB0eVhlIGEMZQ01ITEpCSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=hGbmgq+op6XoK4jmdKeS0jZ6+CMMsRSXue7z0+GVHUJ3TbpW3NzSMdZN4vSH0WqEbjhEspt6TnhWmh8T2ZdW5dlag6a4NN3e/W4q59ni+3zeJd1PG3F4q+WyJOwE7TrMonnTNrHlv12q+aS0tvOfTJBRCiXnsJM0ymdc4ZXtMjo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=W+TpyNwG0RepQtBNrMNQ0KjC4dXX66ZM+f+xKwwCPmE=;
	h=date:mime-version:subject:message-id:from;

snd_mixart_probe() requests the threaded IRQ (request_threaded_irq() with
IRQF_SHARED) before mutex_init(&mgr->lock).  mgr is kzalloc'ed, so until
mutex_init() runs, mgr->lock is an all-zero mutex.  On a shared interrupt
line, an interrupt from another device can be delivered while
request_threaded_irq() is still running, and the IRQ core may run the
thread handler snd_mixart_threaded_irq() before request_threaded_irq()
returns; its first statement is guard(mutex)(&mgr->lock) (mixart_core.c).

Locking a zeroed mutex trips DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
__mutex_lock() on kernels with CONFIG_DEBUG_MUTEXES; without the debug
checks the lock is silently acquired, leaving the mailbox state
unprotected.  Observed on Linux 7.3.0 (QEMU i440fx, a snd-mixart device
sharing its interrupt line with an e1000):

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#0: irq/10-snd_mixa/250
  Call Trace:
   <TASK>
   snd_mixart_threaded_irq+0x92/0x790 [snd_mixart]
   irq_thread_fn+0x45/0xb0
   irq_thread+0x275/0x470
   kthread+0x1dc/0x220
   ret_from_fork+0x3ca/0x530
   </TASK>

Move the initialization block (msg_fifo pointers, mgr->lock,
mgr->msg_lock, mgr->msg_sleep, msg_processed, setup_mutex) ahead of
request_threaded_irq().  These initializations depend only on mgr itself
and mutex_init() cannot fail, so no error path changes.

Fixes: 8d3a8b5cb57d ("ALSA: mixart: Use nonatomic PCM ops")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the shared v7.3 forensic kernel (QEMU x86_64, CONFIG_DEBUG_MUTEXES,
KASAN, LOCKDEP) with the unmodified snd-mixart driver bound to a stand-in PCI
device sharing its interrupt line with an e1000: the WARNING at
kernel/locking/mutex.c:625 in __mutex_lock() fired in 4/4 runs before this
patch and did not appear in any post-patch run.  On torvalds/master
b83b037f934e only git am and checkpatch were done.  A reproducer is
available privately on request.

 sound/pci/mixart/mixart.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/sound/pci/mixart/mixart.c b/sound/pci/mixart/mixart.c
index f451554cff5f..6bb354fe82bf 100644
--- a/sound/pci/mixart/mixart.c
+++ b/sound/pci/mixart/mixart.c
@@ -1270,15 +1270,6 @@ static int snd_mixart_probe(struct pci_dev *pci,
 		}
 	}
 
-	if (request_threaded_irq(pci->irq, snd_mixart_interrupt,
-				 snd_mixart_threaded_irq, IRQF_SHARED,
-				 KBUILD_MODNAME, mgr)) {
-		dev_err(&pci->dev, "unable to grab IRQ %d\n", pci->irq);
-		snd_mixart_free(mgr);
-		return -EBUSY;
-	}
-	mgr->irq = pci->irq;
-
 	/* init mailbox  */
 	mgr->msg_fifo_readptr = 0;
 	mgr->msg_fifo_writeptr = 0;
@@ -1291,6 +1282,15 @@ static int snd_mixart_probe(struct pci_dev *pci,
 	/* init setup mutex*/
 	mutex_init(&mgr->setup_mutex);
 
+	if (request_threaded_irq(pci->irq, snd_mixart_interrupt,
+				 snd_mixart_threaded_irq, IRQF_SHARED,
+				 KBUILD_MODNAME, mgr)) {
+		dev_err(&pci->dev, "unable to grab IRQ %d\n", pci->irq);
+		snd_mixart_free(mgr);
+		return -EBUSY;
+	}
+	mgr->irq = pci->irq;
+
 	/* card assignment */
 	mgr->num_cards = MIXART_MAX_CARDS; /* 4  FIXME: configurable? */
 	for (i = 0; i < mgr->num_cards; i++) {
-- 
2.43.0

