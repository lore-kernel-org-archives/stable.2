Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978463;
	b=phTUXKV9+WhZaGY8qLifFddf3kOP46H3HNREMXS2dSTHSsR+O/z0qpAkO7tSRS2Ry+q0
	 y3PbpzLtVSq4jErGkhhNGkBfxRW0fR9+Tf/IqJAR66zH3LJBo6BvLRM4QPHEgPj/YuozU
	 i/Wq2AKVGy9FskiwJpyCuTnv2JqJU/AXosa/9YIxm6TynxMBP1NeQzXPhHdYs911aoywv
	 Fp12lMQyJN1Wzn6qnts860g8Is9ar3+5rn9aSP3aA1g/T2iRv4hpLPqlDLjH1VcaadyKr
	 zUKPedO/jueoVtZMncF8gGFeLjC1Q+P8ETgaY/9WA3jJc0o6LK/XUbzNWdNheQbGOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978463;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=A0Av/P+jJjgpKNv8nDoiISI53xPlt0Kte0Sny5O/XrM=;
	b=k7KMKcOD1TiGDjppzu+BI9cfD+k/hYTeozCrG6p6k3cGeY+Tnbf1qW/WckeFrIE7CTIm
	 iIXyI2x33WUVzNiyclVITxYgxKVLYtn4pL8FyGTE3cnYnoE8mMWM86nJYGT9dk6MoQDW6
	 2HuXhKhm/HexR/hnZlbowJ1X+Sxwwf7nP7FZfvhxE70xvlUCa8l/J+gqZx7pdamuGCp5v
	 neNGr8NVgd4DLQirbVdbYMLYVgQ4y366mdtl8WXy3RYrfa6qPePQVlfLt4YCZCSsqDRBC
	 fvEYfq1/AVdD69KOa3p3oTj22J3gSdgjUnhDIHRl98OG+ELxAi8kRJNJjv/x3jeGBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FqYAvSdf;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63187606A6B6;
	Fri, 11 Dec 2026 08:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63187606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FqYAvSdf
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70948888c;
	Fri, 11 Dec 2026 16:40:48 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: rawnand: omap_elm: initialize completion before requesting IRQ
Date: Fri, 11 Dec 2026 16:40:42 +0800
Message-ID: <20261211084043.434604-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2644318c703a1kunmf96e0583cd2a3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTRofVksdGEhKGR8YHx1OGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FqYAvSdf3tp+LZn/TP3+s+ueDWEjMNMqQkEzjGaA2rtavrBQToG/5nt5EVv/OdbKt2SOy9972FfDbt0AEk7Ol/tpjrKDZmU9OC1PT1zecwVIGp5OLScXdaXdZIue4OFk5tAM0s1lF5z+j9pRmqRUzBk7LJP0pitHNlLbeF2bKCk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=A0Av/P+jJjgpKNv8nDoiISI53xPlt0Kte0Sny5O/XrM=;
	h=date:mime-version:subject:message-id:from;

elm_probe() calls devm_request_irq() before initializing
info->elm_completion.  The interrupt is unmasked when
devm_request_irq() returns, and probe() then enables runtime PM for
the ELM block, so an interrupt status bit already latched in
ELM_IRQSTATUS (for example by a bootloader) can run elm_isr() while
info->elm_completion is still all zero.  elm_isr() then calls
complete() on the zero-initialized completion and swake_up_locked()
walks an uninitialized wait list:

    BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
    Read of size 8 at addr fffffffffffffff8 by task repro/86
    Call Trace:
     <IRQ>
     complete+0x5f/0xe0
     elm_isr+0x5d/0x70 [omap_elm]
     __handle_irq_event_percpu+0x115/0x430
     handle_irq_event+0x59/0xc0
     handle_simple_irq+0xdf/0x100

Initialize the completion before the handler can be invoked.

Fixes: bf22433575ef30a4807f0620498017df0f27df67 ("mtd: devices: elm: Add support for ELM error correction")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mtd/nand/raw/omap_elm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested on a QEMU x86_64 guest running a v7.3-based debug kernel
(KASAN and lockdep enabled) with the unmodified omap_elm driver: a
stub module provides a platform device whose ELM_IRQSTATUS reads back
the page-valid bit and injects one interrupt right after
devm_request_irq() returns, with probe held by a kprobe on
request_threaded_irq().  Without this change the guest reports
"BUG: KASAN: out-of-bounds in complete" with elm_isr() in the trace
(3/3 runs); with it the same input runs without any report.
omap_elm.ko builds without new warnings with W=1 on x86_64 with
CONFIG_MTD_NAND_OMAP_BCH=y (gcc 11.4), and checkpatch.pl --strict is
clean.

diff --git a/drivers/mtd/nand/raw/omap_elm.c b/drivers/mtd/nand/raw/omap_elm.c
index 6736dac26b2d..b1925c2c1124 100644
--- a/drivers/mtd/nand/raw/omap_elm.c
+++ b/drivers/mtd/nand/raw/omap_elm.c
@@ -399,6 +399,7 @@ static int elm_probe(struct platform_device *pdev)
 	if (IS_ERR(info->elm_base))
 		return PTR_ERR(info->elm_base);
 
+	init_completion(&info->elm_completion);
 	ret = devm_request_irq(&pdev->dev, irq, elm_isr, 0,
 			       pdev->name, info);
 	if (ret) {
@@ -415,7 +416,6 @@ static int elm_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	init_completion(&info->elm_completion);
 	INIT_LIST_HEAD(&info->list);
 	list_add(&info->list, &elm_devices);
 	platform_set_drvdata(pdev, info);
-- 
2.43.0
