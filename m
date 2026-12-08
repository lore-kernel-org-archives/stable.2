Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732280;
	b=zQStYR5+O50KK7znVNTAOnyEfIsPLrUxpi1NE2BjN9u3kozBXZFWXHJG9HPYl1EnyfCD
	 qYRQs+exmlF0+A3M4JNwHbynrmClL4y2oja6khQS1LlxQ5sv5869tkHIfRsU0O6l6g+bz
	 Z0pqwaJyI6ndP+Ssm5DrEFvH2rBqNPUy+R4FNCvz4ZJmp8Bj/d/Fu82LbcLBf5JXatcZQ
	 jDh8h52YM2NIg8jEa+d96UuCayBtjsq1ENvmgI1WOVlZ2SQSvLUUMhckUZU4wxPmiKLcF
	 g661Cp2/UpDt4klkAV2DRRBJbugWFWR7Z0IIkYV6MqJEBf5TKEss5MPZSA1vvQ7Y9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732280;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=o4E4M6zy6Ht22rL2KeVTxAXVzyyRkYucfW7MQW1JjB0=;
	b=LkKocAecQwM79pDdmjY1Si9CKDMQ1JvTLETrG64hVXmJHIrvbXJs33jcNdEyxcoKw+VQ
	 Fv6Zur4OvXDp9B2aShUVT7gW65trDC+M9RzePxTAfLCat/TaycymHVmStviVgU0vJofNn
	 eNzPBCs0QuOr90DBGw5VGoc6L25/MYzZ+aw+eDEcSWKyNsRplN4K9YTq+tM/kD01n1IaR
	 sX+TY/IfCx0JNzozuUnq00JIOi1Hp6xgpyUjr6dF++sXoQKT8yVxcsdjqNrgQcF0Nx4O5
	 QGAESnUwHq9qypqu/N2nMxZuavD3FXysf9lD21Z3uYh0kn15bzzg+F9ECWYUr6EwfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Z/GtSN6i";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C7606A31D;
	Tue,  8 Dec 2026 12:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Z/GtSN6i
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029cae38;
	Tue, 8 Dec 2026 20:17:52 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] ALSA: pcxhr: allocate the common RMH before requesting the
 IRQ
Message-Id: <70D0E990-42F5-4B5D-A35E-A5BFF5FDAA7A@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:17:42 +0800
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
 =?utf-8?Q?C=C3=A1ssio_Gabriel?= <cassiogabrielcontato@gmail.com>,
 =?utf-8?Q?=22Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29=22?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Takashi Iwai <tiwai@suse.com>,
 Jaroslav Kysela <perex@perex.cz>,
 linux-sound@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25596bfdd03a1kunmf6ae918e1642c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTBkYVh5MGkIZSE9KQxkeHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Z/GtSN6iZGDYVVCNjMdZAsv3nSRgPrsI2HXPClAFYciU8/ieBtwX57+8oDuKqm83K3hmgCJeMClWlXDd4zYd8fM2wvSOtGcgEHVsRC5PoPxXWWWO1amVpLW6Oy5noG6btbHDy+qu8BfJMpZGtnJBCJXgK4dcVWtRit01UbzuutI=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=o4E4M6zy6Ht22rL2KeVTxAXVzyyRkYucfW7MQW1JjB0=;
	h=date:mime-version:subject:message-id:from;

pcxhr_probe() requests the interrupt handlers before it allocates the
common RMH buffer the threaded handler works on:
request_threaded_irq(pci->irq, pcxhr_interrupt, pcxhr_threaded_irq,
IRQF_SHARED, ...) is at sound/pci/pcxhr/pcxhr.c:1545 and mgr->prmh =3D
kmalloc(..., GFP_KERNEL) at :1558 (master 292ac9b693fa). mgr comes from
kzalloc() (:1494), so the handlers run with mgr->prmh =3D=3D NULL until =
the
allocation at :1558 completes.

On a shared interrupt line the handlers can run as soon as
request_threaded_irq() has registered them: pcxhr_interrupt()
(sound/pci/pcxhr/pcxhr_core.c:1211) wakes the threaded half on an event,
pcxhr_threaded_irq() (:1260) calls pcxhr_msg_thread() (:1324), which
takes prmh =3D mgr->prmh (:1030) and, when the event bits include
FREQ_CHANGE or TIME_CODE, calls pcxhr_init_rmh(prmh, CMD_TEST_IT)
(:1045).  pcxhr_init_rmh() writes rmh->cmd[0] at :721, a write at NULL +
8.

Trace from a v7.3 KASAN test kernel with an unmodified snd_pcxhr module,
bound to the guest's e1000 PCI device with driver_override. A test
module held the probe thread for 3 s right after request_threaded_irq()
with a kretprobe and called the two handlers from a kernel thread in
that window, as a device on the shared interrupt line would:

 BUG: KASAN: null-ptr-deref in pcxhr_threaded_irq+0x546/0x650 =
[snd_pcxhr]
 Write of size 4 at addr 0000000000000008 by task pcxhr_trig/85
 CPU: 1 UID: 0 PID: 85 Comm: pcxhr_trig Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  pcxhr_threaded_irq+0x546/0x650 [snd_pcxhr]
  worker_fn+0x18d/0x1f0 [pcxhr_trig]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000008
 Oops: Oops: 0002 [#1] SMP KASAN NOPTI

0x8 is the offset of cmd[0] in struct pcxhr_rmh.  On a kernel without
KASAN the same write faults and the IRQ thread is killed by the Oops.

Allocate the common RMH before request_threaded_irq(), so that the
handlers always find mgr->prmh set.  The failure path stays correct: a
failed kmalloc() runs pcxhr_free(), whose free_irq() is skipped because
mgr->irq still holds the -1 stored at sound/pci/pcxhr/pcxhr.c:1536 and
whose kfree() is safe on NULL.

Fixes: e12229b4d2b7 ("[ALSA] Add PCXHR driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/pci/pcxhr/pcxhr.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
snd_pcxhr module built from an unmodified v7.3 source and bound to the
guest's e1000 PCI device via driver_override: a test module held the
probe thread for 3 s right after request_threaded_irq() with a kretprobe
and called the interrupt handlers from a kernel thread in that window,
as a device on a shared interrupt line would, producing the report above
in 4/4 runs.  With this patch applied the same test gave no report in
1/1 run and the threaded handler returned IRQ_HANDLED; the
negative-control module was built from an earlier copy of this patch
whose only difference is one explanatory comment.  checkpatch --strict
is clean.  The pcxhr_probe() order is the same on master 292ac9b693fa,
where the patch applies.

A reproducer is available privately on request.

diff --git a/sound/pci/pcxhr/pcxhr.c b/sound/pci/pcxhr/pcxhr.c
index 60cc0721d0a6..cb099022b9dc 100644
--- a/sound/pci/pcxhr/pcxhr.c
+++ b/sound/pci/pcxhr/pcxhr.c
@@ -1542,6 +1542,15 @@ static int pcxhr_probe(struct pci_dev *pci,
 	/* init setup mutex*/
 	mutex_init(&mgr->setup_mutex);
=20
+	mgr->prmh =3D kmalloc(sizeof(*mgr->prmh) +
+			    sizeof(u32) * (PCXHR_SIZE_MAX_LONG_STATUS -
+					   PCXHR_SIZE_MAX_STATUS),
+			    GFP_KERNEL);
+	if (!mgr->prmh) {
+		pcxhr_free(mgr);
+		return -ENOMEM;
+	}
+
 	if (request_threaded_irq(pci->irq, pcxhr_interrupt,
 				 pcxhr_threaded_irq, IRQF_SHARED,
 				 KBUILD_MODNAME, mgr)) {
@@ -1555,15 +1564,6 @@ static int pcxhr_probe(struct pci_dev *pci,
 		 "Digigram at 0x%lx & 0x%lx, 0x%lx irq %i",
 		 mgr->port[0], mgr->port[1], mgr->port[2], mgr->irq);
=20
-	mgr->prmh =3D kmalloc(sizeof(*mgr->prmh) +
-			    sizeof(u32) * (PCXHR_SIZE_MAX_LONG_STATUS -
-					   PCXHR_SIZE_MAX_STATUS),
-			    GFP_KERNEL);
-	if (! mgr->prmh) {
-		pcxhr_free(mgr);
-		return -ENOMEM;
-	}
-
 	for (i=3D0; i < PCXHR_MAX_CARDS; i++) {
 		struct snd_card *card;
 		char tmpid[16];

