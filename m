Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824089;
	b=uaVs/MaomQNgdyU49b9mpYCXuP9X5oTuYplANmucUzJmMjXr1oN3EcMUApsZOeaTZi6V
	 5deIAuKciQKwbKqvuu4vT5Eg3NWwzYuUl0j6kjPNPeABhQPQGHNg/RMKpCU8lPD9/mN/d
	 9nGycC5351Nw7mHyR3VSsS9iCJ+WThOVzMXyjAyIRwJF0ybBTV+hSBAZutYZ7Deo2dvAk
	 ZcyhKZxr0miPZb/qT02BmKHg3B2IinwEueiKy4ghK5ISShX7aeav7n6VJ8X9CuOniYyGj
	 EYlBgsR4+qbhllQrwp15ZkRUv/A/mtUEqI1cd2sS8MHFIIr45WJ/QrtlFtdqdkY6wMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824089;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dn3RfDDSwZjwj/u6lPAzMWG1144usY+UTfEurKRo4Hc=;
	b=srrWq0dTQeMSDEj6/0a5/rSLejml6lL8qAwKoDC0G6FrTD/4bV06q5XusEu4zF6m/lZu
	 OCY2tPf3PK/9eQ/nNL11rx31rFhdyTVjKDgjsjGz6SI56pbXiSejZN2uNOKXlryXFXOjQ
	 Ec/pfnenK47PX70loihojWaNCcJqge57EjqUhVh2K/dpWtoqr+B4tqq7N0z9llbwCpxIh
	 af+ON8kT0PFQ8ZPIWzKA7YRqgzZ9Gj4Wzeh9N7aDkXEFW7XkBCXp3hBesi3w1xCA/wLlI
	 YN8X2HR5l8NvOFmRt5xc6J/RuD9y3F1SVBn3Bt3SJB1Gfz8o+NGPr0WBJERaZFNhFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bCsT86sR;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7B606A33F;
	Wed,  9 Dec 2026 13:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA7B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bCsT86sR
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796824071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dn3RfDDSwZjwj/u6lPAzMWG1144usY+UTfEurKRo4Hc=;
	b=bCsT86sRA1m6UXfIskAfr4LiGbRtqTlpU2Uh8bQrauhZSH7E+C3WsURZxu1K2yDJiVOIUoI2xVG1+MevfcSpVH8kimqeGH1Ya2BoylBjjgUy7UFv2v8qnUKNTksJ35gsdtTPdgbt7EaXms7RFNl6WuFFB/Fl/oPrN/utXx5I0pI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04611435|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0171187-0.0027263-0.980155;FP=3261796619831813862|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kK3AyLY_1796824069;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kK3AyLY_1796824069 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 21:47:50 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] mtd: mtdpart: use parent_size consistently in the bounds check
Date: Wed,  9 Dec 2026 21:47:48 +0800
Message-ID: <20261209134748.71300-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

allocate_partition() validates a partition against parent->size, but
the surrounding checks and the truncation itself work on parent_size
since commit 9e3307a16953: with SLC emulation, add_mtd_device()
shrinks mtd->size while part.size keeps the original value.  This
leftover condition mixes the two size domains, can fire for a
sub-partition that fits, and its u64 addition can overflow.

Compare the size against parent_size - child->part.offset instead,
which the preceding offset check guarantees not to underflow.  The
practical impact is limited; this is mainly a small fix to keep the
boundary handling consistent.

Link: https://lore.kernel.org/linux-mtd/20261204154447.49925-1-fangxy@xiaopeng.com/
Fixes: 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mtd/next (4e5457fcb); the condition is unchanged since
9e3307a16953.

Changes since v2:
- Rebase onto mtd/next so the patch applies after the printk ->
  pr_warn conversion on mtdpart.c (506282bef).  No code or wording
  change.

Boundary analysis: the preceding check guarantees
child->part.offset < parent_size, so parent_size - child->part.offset
cannot underflow.

Testing: built and booted v7.4-rc5 with and without the patch on a
debug-only harness (fake MLC master, 256 KiB eraseblock, two pairing
groups); a sub-partition of an slc-mode parent partition keeps its
requested size with the fix in place and is resized by the truncation
path without it.
---
 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index df93f198b..ec31ce643 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -144,7 +144,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 			part->name);
 		goto out_register;
 	}
-	if (child->part.offset + child->part.size > parent->size) {
+	if (child->part.size > parent_size - child->part.offset) {
 		child->part.size = parent_size - child->part.offset;
 		pr_warn("partition \"%s\" extends beyond the end of device \"%s\" -- size truncated to %#llx\n",
 			part->name, parent->name, child->part.size);
-- 
2.50.1 (Apple Git-155)

