Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050547;
	b=NcTRtK4UIgFoNG5ddiuhKGX48XYKto4SN/tS9abBhkfr80bChp9BDmJMjxDqQFJgJH2y
	 j9zJyRH0EzNHRkCfKIUVmT1bMx0TYaIeTOosLtm06A6vfsmb2exC9xnYYU626Yp7i4VjB
	 zdQmXPecqa6QgKe0xr/I/KbpIuxnp1Vfo1+6/n3a+6B/HOHRwtmHvG7zzkAzsXH8Pk9+F
	 CZEGv7BcIncJ39BekeETcOr9eUftEuQz2FdRL3H8w5hQ9kd4zM9Q6iCPilURt4b+Ouwqs
	 oicDxcHkOhErkyp5WvekqEtwQfCkkCs50gHcCGw05NYyzwxYVgxNxbYKmPSVrnjORnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050547;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QYt7zyXt7dYrpZNcCOf+GAreAuUwb5hqO+YKfSRfFbg=;
	b=M6pegjptI3StB0qfYylYqSNiPXKEFmY28vjNT7SqzThRYtr5CGdspNEnlX2IG6HUsvZr
	 lW8Blm5son7De6Ox36tiMLXKdz+BGm9cuJd/G9aw/0IsdNFdi885cQyLb2C+GecZiAiwh
	 l5xfMwMOrLdM+tSulMABEJBjGY67VLvSn3PpInnFnAGlytRko5Vfg1jVe/Gqw3FAJEpYO
	 +PRsowhqj1a99RDfGRwMOBMR4jTL1k3qcYeI//becBqVgo0K7PrvRdSTryIRDQu0ZoDcn
	 +JV27O7YKLEk8kXqzvCp0n1hytWwbMY1BU9aFKlS+zOXYsjlKAMiIh0ldjEhTwck2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Y84yphty;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F130606A31A;
	Sat, 12 Dec 2026 04:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F130606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Y84yphty
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa21d74;
	Sat, 12 Dec 2026 12:42:23 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste IRQ handler
Date: Sat, 12 Dec 2026 12:42:21 +0800
Message-ID: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688f2cb703a1kunmc6668b41103552
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx4ZVhpLTxlDHUoYHU4aHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Y84yphtyJIYXmmboneT7bGBL4yv+lE8LlIGCzaoUglXFUMqq6PfcupwQiTEl0jfEp94wkxV3WuzIQWf7jBr0yfa9YVMS0o51dWaJ9F9Em3Ezaq3D12JKWCley3F+DpIVRPI7o4s23ia+JAqeTBZjva0JfrOJx/i+0RhTxOPkaKM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QYt7zyXt7dYrpZNcCOf+GAreAuUwb5hqO+YKfSRfFbg=;
	h=date:mime-version:subject:message-id:from;

flctl_probe() registers flctl_handle_flste() as a shared interrupt
handler before flctl->pdev has been assigned.  The handler dereferences
flctl->pdev on its first line:

    dev_err(&flctl->pdev->dev, "flste irq: %x\n",
            readl(FLINTDMACR(flctl)));

flctl comes from a zero-initialized devm allocation, so flctl->pdev is
NULL until the assignment near the end of the probe function.  If an
interrupt arrives on the shared line during that window, or if probe
fails before the assignment and devm tears the IRQ action down
(CONFIG_DEBUG_SHIRQ=y makes __free_irq() invoke shared handlers once
unconditionally), the handler passes &NULL->dev (0x10) to dev_err(),
and dev_name() then reads dev->init_name at offset 0x60, causing a
kernel oops:

    BUG: kernel NULL pointer dereference, address: 0000000000000060
    RIP: 0010:__dev_printk+0x2a/0xf0
    Call Trace:
     _dev_err+0xd1/0x110
     flctl_handle_flste+0x50/0x90 [sh_flctl]
     free_irq+0x34e/0x4c0
     release_nodes+0x5a/0x90
     devres_release_all+0xec/0x140
     really_probe+0x234/0x3b0

Move the flctl->pdev assignment before devm_request_irq().  The
assignment only uses the function argument pdev and has no dependency
on the pdata/nand setup done later in the probe, so no other failure
path needs adjusting.

Fixes: 3c7ea4eccfd2 ("mtd: sh_flctl: Add support for error IRQ")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mtd/nand/raw/sh_flctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on the shared forensic kernel (Linux 7.3.0, KASAN + LOCKDEP,
CONFIG_DEBUG_SHIRQ=y).  Trigger: a stub module registers a platform
device named "sh_flctl" (4K MMIO at 0x10000000, IRQ 5) with no
platform_data, so flctl_probe() fails with -EINVAL and devm tears the
requested IRQ down; the DEBUG_SHIRQ self-test then invokes the handler.
With the unmodified driver this oopsed in 3/3 runs; with this patch
applied the same trigger ran 2/2 with no crash, the handler being
invoked safely both times.  On torvalds/master b83b037f934ea2bc the
patch was only git-am'ed and run through scripts/checkpatch.pl
--strict; no build or run was done there.

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index 7d7bbf764555..0ba33ab6e2c2 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -1133,6 +1133,8 @@ static int flctl_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	flctl->pdev = pdev;
+
 	ret = devm_request_irq(&pdev->dev, irq, flctl_handle_flste, IRQF_SHARED,
 			       "flste", flctl);
 	if (ret) {
@@ -1155,7 +1157,6 @@ static int flctl_probe(struct platform_device *pdev)
 	flctl_mtd = nand_to_mtd(nand);
 	nand_set_flash_node(nand, pdev->dev.of_node);
 	flctl_mtd->dev.parent = &pdev->dev;
-	flctl->pdev = pdev;
 	flctl->hwecc = pdata->has_hwecc;
 	flctl->holden = pdata->use_holden;
 	flctl->flcmncr_base = pdata->flcmncr_val;
-- 
2.43.0

