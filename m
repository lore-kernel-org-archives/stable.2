Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981541;
	b=uexdrZlBH1gTK9oN4yeoA/NHNbkPZoGUi1KOCzrOmXGww6kBJ15sXELEXyxTgkoAulVW
	 WatiE9XLUP+H/Rb4qmKjCq+xoMm2J06D9ciLbiRPZu1+Uw6EfWpAnjH/QDIJ6Feidz1Th
	 EIRJSBw8/PN+U4ATeTYWczprSGUpte1JsREJ3OULwDGu75mDzBR+0rNMLz6khabajuXgv
	 aK+IKkpFjroAnhUMi4h6jS6c5LBCherd6NqZeCvkWD4DnkLSU9ncRzCrDZktboDjBHshj
	 /V1p8Bk2FPmLu/HL5SK5BJw99I6luiLVI28XRlD7RS+ugZk5kiwVh2CMRIqrBdoiMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981541;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=E3a8fZahTlssNDaBuVQh8yOZIaZpG5qK3qEnQGT3NoM=;
	b=NXCdrO+XcJ9JoGBJ9Meyl4eWaW475jBWph2+Z7wipkJQnr6g6mllXHBCcUUsbUS0tqin
	 rxLibwLvrfkKtOhWJIKR339nGm72vYYH5+CdFxK+HP57/1pjLlbn6J4tPU/P7mInC20Tb
	 CjIJkSncfaOmGEmDyfx9mTVTxZO36/FX3hvn5EfajRi1hU1brpVv59OPn/h2MMVZNDl5K
	 p89nhUznUGjRSH09FqxY80UEF5hrGaEHNSyrIZuPIAYr0kmwvNHfXntr+F+PmXe/M8geN
	 vUy9C2CAF6HLgAeEu2Zmxxt5ME/9Xx/fZTivchfa3f9n+iXEE8X2/NqzJIHZyClgFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aWk9gkDY;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F76606A31D;
	Fri, 11 Dec 2026 09:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aWk9gkDY
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096e4e10;
	Fri, 11 Dec 2026 17:32:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: korg1212: request the shared IRQ after initializing the MMIO pointers
Date: Fri, 11 Dec 2026 17:32:14 +0800
Message-ID: <20261211093215.592052-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26472368a03a1kunm017df869d0cd3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR9JVk8dT0NDHx9NSk4fSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=aWk9gkDYK10enuFomPtuTRMWlPcsBhFs/+r0QR5F5L7L+iJ2GrjQmGHVjse7/XCcZjgtMJMk/9YFEQ+nPqKGyrnqSYAJ5SYirffvi+6RXxRNexn5ADp9zVqUfIfbx7cKrhgcAQHCZrQbr1otDA/FSdy7BOm6x+uX64QfSpOyAow=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=E3a8fZahTlssNDaBuVQh8yOZIaZpG5qK3qEnQGT3NoM=;
	h=date:mime-version:subject:message-id:from;

snd_korg1212_create() requests the shared interrupt before the MMIO
register pointers and the shared DMA buffer are set up.  The interrupt is
enabled when request_irq() returns, and snd_korg1212_interrupt() reads
korg1212->inDoorbellPtr unconditionally; a shared interrupt in that window
dereferences NULL.  korg1212->sharedBufferPtr, used by two doorbell
commands, is assigned even later.

Move the IRQ request after both initializations.

The crash seen when the interrupt arrives during the window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor read access in kernel mode
 RIP: 0010:snd_korg1212_interrupt+0x2a/0x320 [snd_korg1212]
 Call Trace:
  <IRQ>
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_fasteoi_irq+0x15f/0x3d0
  __common_interrupt+0x58/0x120
  common_interrupt+0x79/0x90
  </IRQ>

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a Linux 7.3 debug kernel (KASAN and LOCKDEP): with the unmodified
module bound to QEMU's edu device (1234:11e8) through new_id, raising its INTx
while the request_irq() return path is delayed produced "BUG: kernel NULL
pointer dereference" at RIP snd_korg1212_interrupt in 3/3 runs.  With the
reorder applied, the same init.sh raises the interrupt inside the window, the
handler reads the mapped register, and probe continues without any report
(firmware load then fails as expected).  W=1 and default builds show no new
warnings; checkpatch --strict is clean.
 sound/pci/korg1212/korg1212.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/sound/pci/korg1212/korg1212.c b/sound/pci/korg1212/korg1212.c
index bb442b556158..091ab9cf0e91 100644
--- a/sound/pci/korg1212/korg1212.c
+++ b/sound/pci/korg1212/korg1212.c
@@ -2041,15 +2041,2 @@ static int snd_korg1212_create(struct snd_card *card, struct pci_dev *pci)
 
-	err = devm_request_irq(&pci->dev, pci->irq, snd_korg1212_interrupt,
-                          IRQF_SHARED,
-                          KBUILD_MODNAME, korg1212);
-
-        if (err) {
-		dev_err(&pci->dev, "korg1212: unable to grab IRQ %d\n", pci->irq);
-                return -EBUSY;
-        }
-
-        korg1212->irq = pci->irq;
-	card->sync_irq = korg1212->irq;
-	card->private_free = snd_korg1212_free;
-
 	pci_set_master(korg1212->pci);
@@ -2098,2 +2085,12 @@ static int snd_korg1212_create(struct snd_card *card, struct pci_dev *pci)
 	korg1212->sharedBufferPhy = korg1212->dma_shared->addr;
+	err = devm_request_irq(&pci->dev, pci->irq, snd_korg1212_interrupt,
+			       IRQF_SHARED, KBUILD_MODNAME, korg1212);
+	if (err) {
+		dev_err(&pci->dev, "korg1212: unable to grab IRQ %d\n", pci->irq);
+		return -EBUSY;
+	}
+
+	korg1212->irq = pci->irq;
+	card->sync_irq = korg1212->irq;
+	card->private_free = snd_korg1212_free;
 

-- 
2.43.0

