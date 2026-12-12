Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047000;
	b=uTpHvMr+czPMM5e+NVt+Ea0JEZOKiEn4pVSm00mIugc0r6rHHgJf+FfTGQiZrMgOSoj4
	 vorbETCRwYieXy5iNYU92X/ZuSLIx89MBk0GQaI64PxjCr84H/jcd+ap/BePUbc594rTn
	 L2vFgKQnp8VQ9dTmZhS5WGDE2a4X5KzONBXFC5tE8qVEnqEnzGCC/MW3uOtUfAUqBcfnr
	 oJ/uiXx9kmk90Q4Cvs9L4Eh+NSEVx0YzEMXZYkg8DMwbJ6a0oqtTWTw4Co7FiSTJ7WycL
	 GJQx4BQbEt4xHjZGBLLojwvkpBSd+SwbCLjwUpWsqBqvLfqRL+Ma4HYucXhVAqc6hig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047000;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Sv3aBj9QDmXEg3mTo21WZOL+ohJglJ147f5XQVjkDHg=;
	b=p72/WAQsCWMYckZfDglIeRa3XtKYOJlkkdcW1YgPMZ/5D7vDCJXetYQvt0VgrT10LXCS
	 PjRVOwUcELSp0JG9brNXjN62uJKlEoBTY5LNuuaL9SQmVry3FKQvyCJgBYZymJeT5x732
	 5SriplLmLpDTEpWHXndFVRvUfODZvRExkRKXYcq7LdhtcqlFEaPB1vzqvwbf/M/gIqn6S
	 gZKcjbsP2sbkaIjEIRnxAnuEAMAg8i5cPe8SaHYyRmzpzE45842VwrhoUG29TAm4eAOZf
	 k3FOC5OLoWOcJTR4GdTqZOPzdOZCsT8mTHnUUzynxY4n1/9TV4LeV9lM3g2fLR59fMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ScEG506K;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60466606A31A;
	Sat, 12 Dec 2026 03:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60466606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ScEG506K
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a964f1c;
	Sat, 12 Dec 2026 11:43:15 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: pl08x: allocate phy_chans before request_irq
Date: Sat, 12 Dec 2026 11:43:12 +0800
Message-ID: <20261212034313.2877586-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26859084003a1kunmeb0230341004ee
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHRlPVkgfQkgfTkwaTx5LQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ScEG506KMDNocGUI/AqpfJkiwZUv3EQBbYyPkvpzogRaYt9fKoGj8LzL0OAUMc6cFV7OL8J/NWBntdnpqkhkxTo+sQYBAwgRJLDc8acAfb2UE9PvvVd/hNhzVZfRG5EnKFendNznztlLQy70imyQtGqvvuU7j2kHlbydgZN1ibk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Sv3aBj9QDmXEg3mTo21WZOL+ohJglJ147f5XQVjkDHg=;
	h=date:mime-version:subject:message-id:from;

pl08x_probe() requests the interrupt before it allocates the array the
handler dereferences.  It calls request_irq() at :2848:

  ret = request_irq(adev->irq[0], pl08x_irq, 0, DRIVER_NAME, pl08x);

and allocates the array eight lines later, at :2856:

  pl08x->phy_chans = kzalloc_objs(*pl08x->phy_chans, vd->channels);

pl08x comes from kzalloc_obj() (:2710), so phy_chans is NULL when
request_irq() returns.  The controller is already enabled by
pl08x_ensure_on() (:2837) and probe only clears the global status
registers (:2842-2845); it does not stop the channels.  A channel still
running at this point, for instance one left active by firmware, raises
TC or ERR, and the handler runs with the array unset.

With a non-zero status pl08x_irq() does not return early (:2300-2301):
it loops over the channels (:2303), forms &pl08x->phy_chans[i] (:2306)
and reads phychan->serving (:2307) through the NULL pointer.  The fault
happens in interrupt context, so the kernel panics with "Fatal exception
in interrupt".  From a KASAN v7.3 kernel with an unmodified driver:

  BUG: KASAN: null-ptr-deref in pl08x_irq+0x2e2/0x4a0 [pl08x_mod]
  Read of size 8 at addr 0000000000000080 by task insmod/78
  Call Trace:
    <IRQ>
    pl08x_irq+0x2e2/0x4a0 [pl08x_mod]
    __handle_irq_event_percpu+0x115/0x430
    handle_irq_event+0x59/0xc0
    handle_simple_irq+0xdf/0x100
    irq_work_single+0x94/0x110
    irq_work_run_list+0x46/0x60
    irq_work_run+0x18/0x30
    __sysvec_irq_work+0x51/0x210
    </IRQ>
  BUG: kernel NULL pointer dereference, address: 0000000000000080
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  Kernel panic - not syncing: Fatal exception in interrupt

0x80 is the offset of serving in struct pl08x_phy_chan.

Allocate phy_chans and initialise the per-channel fields before
request_irq(), so the handler always finds them.  Reorder the failure
exits to match: a failed request_irq() now reaches out_no_irq, which
frees phy_chans, and a failed phy_chans allocation reaches
out_no_phychans, which no longer calls free_irq() for an IRQ that was
never requested.

Fixes: e8689e63d4d2 ("dmaengine: driver for the ARM PL080/PL081 PrimeCells v5")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/amba-pl08x.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

Tested in a QEMU guest on v7.3 (c03c1a14507d) with KASAN and lockdep.
CONFIG_AMBA_PL08X is a bool and that kernel has no CONFIG_ARM_AMBA, so
drivers/dma/amba-pl08x.c and drivers/amba/bus.c were built unchanged out
of tree as modules (only module metadata and initcall wrappers were added
around them), and a stub module registered an AMBA device with periphid
0x00041080 plus a synthetic IRQ.  A timer's irq_work raised TC status
while a kretprobe held pl08x_probe() for 3 s after request_irq() had
returned, as a channel still running from firmware would.  The report
above appeared in 4/4 runs.  With this patch applied the same test ran
1/1 without a report: the probe completed and the handler logged
"TC interrupt on unused channel" instead of dereferencing the array.
checkpatch --strict is clean, and the patch applies to master
b3b75d4f18c4, where the order is unchanged (request_irq() at :2848,
phy_chans at :2856).

A reproducer is available privately on request.

diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
index e2bc7d5b2f31..f17477223f25 100644
--- a/drivers/dma/amba-pl08x.c
+++ b/drivers/dma/amba-pl08x.c
@@ -2844,14 +2844,6 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 		writel(0x000000FF, pl08x->base + PL080_ERR_CLEAR);
 	writel(0x000000FF, pl08x->base + PL080_TC_CLEAR);
 
-	/* Attach the interrupt handler */
-	ret = request_irq(adev->irq[0], pl08x_irq, 0, DRIVER_NAME, pl08x);
-	if (ret) {
-		dev_err(&adev->dev, "%s failed to request interrupt %d\n",
-			__func__, adev->irq[0]);
-		goto out_no_irq;
-	}
-
 	/* Initialize physical channels */
 	pl08x->phy_chans = kzalloc_objs(*pl08x->phy_chans, vd->channels);
 	if (!pl08x->phy_chans) {
@@ -2904,6 +2896,14 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 			i, pl08x_phy_channel_busy(ch) ? "BUSY" : "FREE");
 	}
 
+	/* Attach the interrupt handler */
+	ret = request_irq(adev->irq[0], pl08x_irq, 0, DRIVER_NAME, pl08x);
+	if (ret) {
+		dev_err(&adev->dev, "%s failed to request interrupt %d\n",
+			__func__, adev->irq[0]);
+		goto out_no_irq;
+	}
+
 	/* Register as many memcpy channels as there are physical channels */
 	ret = pl08x_dma_init_virtual_channels(pl08x, &pl08x->memcpy,
 					      pl08x->vd->channels, false);
@@ -2960,10 +2960,10 @@ out_no_memcpy_reg:
 out_no_slave:
 	pl08x_free_virtual_channels(&pl08x->memcpy);
 out_no_memcpy:
-	kfree(pl08x->phy_chans);
-out_no_phychans:
 	free_irq(adev->irq[0], pl08x);
 out_no_irq:
+	kfree(pl08x->phy_chans);
+out_no_phychans:
 	dma_pool_destroy(pl08x->pool);
 out_no_lli_pool:
 out_no_platdata:
-- 
2.43.0

