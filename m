Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001241;
	b=47z8ugu9mo0bVewvgl63SngYewpIxp+8hI8RkbTN6eZD+TXswgF8niBJyrU5n6Wm0fFj
	 u9i7CUInW1M2veZwtIrwE2Ts44H51KkuU9QSTWaCKeoo/QhEQEwaRNVME/26/p0rDf9XH
	 3lFLFTkzTw7x24mLy05D3efbN4KQTB4sdzlJS5QsFrCpXFYXNi2aNcVOxERTzxSG0+Fae
	 uJribfQoMbVU7jEun3fa+NXK+44M3uBEbP76Z8+goY7PZR8RQL4iDPbT0hO/FrwRFTRZG
	 bQxQgLVwrexmVAS5/NCqivgGYmMVYZmNYSmVMybDkski0zo8qgkJp5UtZSGbo6Wj4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001241;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bUhVbzO8cla0r6e2ie1S/fuypi+/5THGjKFm6cOD8Gc=;
	b=OSzwyGoXe7pFyvmtcBP0oKkP3dEKXn822caDftAnidspcycATnYAsrTFpUzYsK1obTyT
	 WF3ectj1Xinotk/meWrbnTyga5ZU5Ysp0u9TKBdT7ctj35HC5KAoDOMwgfFTU+dY0jiNC
	 +S1rJNf+MnpGIMvNgnQ/0w7LPVOtBTpDmv+LJ4zX8RGfma6jXfY83fj+HKkmC2U0TmGZz
	 lH/btboTYGMY6XpuVJKp5mn/yc5OOOujjOqMsq+mdz2xlFqBg8he0XNu/HwzMVM+yNgaP
	 rtIBgIS6Q/BGL2E/W/uxBWFIQ5X5P1kSbG/vjQMzsVjyUtYSd+ARiw/2xHcl7Rarv7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PYGT7Nk2;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A08606A685;
	Fri, 11 Dec 2026 15:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A08606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PYGT7Nk2
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709eb48f4;
	Fri, 11 Dec 2026 23:00:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: yangbo.lu@nxp.com
Cc: richardcochran@gmail.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ptp: qoriq: request IRQ after driver state is initialized
Date: Fri, 11 Dec 2026 23:00:32 +0800
Message-ID: <20261211150033.1661866-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2659ecad503a1kunm5780f604e2f57
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGE9CVh0fSk5KGBodThpKGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PYGT7Nk2dIfL12qphNuvQxTIz/47iBhksSlM8LmIpHX8NJDvn5SoPZFwwpINmIanzQGnJYbUncuE6kgm58wZzYIQbSb4XyGCnRYNQQJnJYQsMYtvxyaT2ip3cw36H3MWt/cQraPwvOI13fBxEK4B7Q4pSLV2I+RK/9TSEaXRESo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=bUhVbzO8cla0r6e2ie1S/fuypi+/5THGjKFm6cOD8Gc=;
	h=date:mime-version:subject:message-id:from;

ptp_qoriq_probe() publishes ptp_qoriq_isr() on a shared IRQ line before
ptp_qoriq_init() has run.  The ISR unconditionally takes
ptp_qoriq->lock and calls the ptp_qoriq->read function pointer, but
spin_lock_init(&ptp_qoriq->lock) and the ->read/->write assignments
happen inside ptp_qoriq_init(), which is only called later in the same
probe.  At the moment request_irq() returns, the kzalloc'ed
ptp_qoriq struct is still all zeroes, so any interrupt on the shared
line (or the fake handler invocation that free_irq() performs for
shared IRQs under CONFIG_DEBUG_SHIRQ) runs the ISR against an
uninitialized lock and a NULL ->read, leading to a lockdep warning
followed by a NULL function-pointer oops (RIP: 0x0).  On a v7.3 kernel
with CONFIG_DEBUG_SHIRQ=y, triggering the probe error path after a
successful request_irq() gives:

  INFO: trying to register non-static key.
  CPU: 1 UID: 0 PID: 76 Comm: insmod Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
  Call Trace:
   <TASK>
   _raw_spin_lock+0x31/0x40
   ptp_qoriq_isr+0x82/0x210 [ptp_qoriq]
   free_irq+0x34e/0x4c0
   ptp_qoriq_probe+0x1e1/0x240 [ptp_qoriq]
   platform_probe+0x63/0xc0
   really_probe+0x12c/0x3b0
   </TASK>
  ...
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  #PF: supervisor instruction fetch in kernel mode
  RIP: 0010:0x0
  Call Trace:
   <TASK>
   ptp_qoriq_isr+0xa6/0x210 [ptp_qoriq]
   free_irq+0x34e/0x4c0
   ptp_qoriq_probe+0x1e1/0x240 [ptp_qoriq]
   </TASK>

Found by static analysis of probe() ordering in ptp_qoriq_probe().

Move the request_irq() call after the ptp_qoriq_init() success path,
and route the two no-resource error exits to no_node (nothing has been
requested yet).  A new no_irq label unregisters the PTP clock when
request_irq() itself fails; the remove path is unchanged.

Fixes: c78275f366c6 ("ptp: Added a clock that uses the eTSEC found on the MPC85xx.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux v7.3 with the driver built out of tree, and a QEMU
platform-device stub that registers a device named "ptp_qoriq" with only an
IORESOURCE_IRQ resource: without this patch the probe error path hits the
free_irq() DEBUG_SHIRQ fake handler call and the kernel reports the lockdep
warning and the oops below in 3/3 boots; with this patch the same test
completes with no warnings or oops.  Built with W=1, no new warnings, on the
same tree; on torvalds/master b83b037f934e the patch was verified with
checkpatch --strict only.  A standalone reproducer is available on request.

 drivers/ptp/ptp_qoriq.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/ptp/ptp_qoriq.c b/drivers/ptp/ptp_qoriq.c
index bcd29104effe..a194fd831491 100644
--- a/drivers/ptp/ptp_qoriq.c
+++ b/drivers/ptp/ptp_qoriq.c
@@ -627,20 +627,15 @@ static int ptp_qoriq_probe(struct platform_device *dev)
 		pr_err("irq not in device tree\n");
 		goto no_node;
 	}
-	if (request_irq(ptp_qoriq->irq, ptp_qoriq_isr, IRQF_SHARED,
-			DRIVER, ptp_qoriq)) {
-		pr_err("request_irq failed\n");
-		goto no_node;
-	}
 
 	ptp_qoriq->rsrc = platform_get_resource(dev, IORESOURCE_MEM, 0);
 	if (!ptp_qoriq->rsrc) {
 		pr_err("no resource\n");
-		goto no_resource;
+		goto no_node;
 	}
 	if (request_resource(&iomem_resource, ptp_qoriq->rsrc)) {
 		pr_err("resource busy\n");
-		goto no_resource;
+		goto no_node;
 	}
 
 	base = ioremap(ptp_qoriq->rsrc->start,
@@ -654,15 +649,22 @@ static int ptp_qoriq_probe(struct platform_device *dev)
 	if (err)
 		goto no_clock;
 
+	err = request_irq(ptp_qoriq->irq, ptp_qoriq_isr, IRQF_SHARED,
+			  DRIVER, ptp_qoriq);
+	if (err) {
+		pr_err("request_irq failed\n");
+		goto no_irq;
+	}
+
 	platform_set_drvdata(dev, ptp_qoriq);
 	return 0;
 
+no_irq:
+	ptp_clock_unregister(ptp_qoriq->clock);
 no_clock:
 	iounmap(base);
 no_ioremap:
 	release_resource(ptp_qoriq->rsrc);
-no_resource:
-	free_irq(ptp_qoriq->irq, ptp_qoriq);
 no_node:
 	kfree(ptp_qoriq);
 no_memory:
-- 
2.43.0

