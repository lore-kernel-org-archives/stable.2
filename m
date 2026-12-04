Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399106;
	b=QoJ4ckK1YRcfOrp7YYMYZcgIExckF+ykV//rB1rwySExyhKw+zwxXJquRDOLkyFkHNca
	 IH2M8wMqFoij3E0jqrT8kdU2zH3ATqochH+X7QP4P+HJybi2xvbL5YC8mHg84+085qHjE
	 ja1omlY/Re6TOW6Zghx+UIQ8ZOGv7abntRoMubMiNSL0H7C1MTIzsvAW4O6687BdJ1RsB
	 m2uuR5TISBbGCMqouOayWnq3xC5gtbLwSvZBqpY3NVzOlktCOScq+/pbzuIj78icN3R4X
	 tsRYUtIOykbKSqkBEadRPAIF5TWzgSl/UjiHuYRXQ+rSEw6i5DvI54VQnw/iwZetj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399106;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ITrzKtclfIfl5zX4+1+Bctx+VFwz5c4/FmQFSDgV8SY=;
	b=a4bQ8I/kpYQbBOLBborKl4BHtm/QsJRXvIGKeCmsQQkwSPF0wDYYy12ArvEBqAprOoVW
	 XAbU51uzfw0A7fx07vXXuCTcxR3G/IZZzk34LaDLhDIOUr28hXTWSmGwOZF6aJWC95/xy
	 jNTqSi8lalDgEnBAUY2h6P8+ggThZbWbT8biANgea2UXwUvNS5n9d5AnIvLqax2MRHA4w
	 59uQ1GXK/sT5IwQeqUI/avjZsnwdwz+e06rOcAM8tEWg//b2jeiK4UkS4obVQcW1JNEUK
	 xfKIQ7kRhMCBrVpCbPu3kTcNWTNZ+boogUl/kbugYcAfHK/Kl4i1ZSq1YEjz+j2yzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kwsypIZU;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30905606A332;
	Fri,  4 Dec 2026 15:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30905606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kwsypIZU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796399094; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ITrzKtclfIfl5zX4+1+Bctx+VFwz5c4/FmQFSDgV8SY=;
	b=kwsypIZUB09DM0uWZ9gGLCX4HJQ53p9TFP2DANEh0dPB6LeqEbMfMzTN7z5Sz6Pu+7B7tJ8oIkIO+AisdZ+Z/bWD6TjIj4Vdl9IvCWk5mPPB3ShAdfndlyRYQrULO/d6TrkyQ1MgVMnCDCPemFkzvHzecxXmbxv9XQSIZKB+54U=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04549905|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00983952-0.00372105-0.986439;FP=3311335940794098405|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kGpnOng_1796399093;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGpnOng_1796399093 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 23:44:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] mtd: mtdpart: use parent_size consistently in the bounds check
Date: Fri,  4 Dec 2026 23:44:47 +0800
Message-ID: <20261204154447.49925-1-fangxy@xiaopeng.com>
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

Link: https://lore.kernel.org/linux-mtd/20261203080547.15619-1-fangxy@xiaopeng.com/
Fixes: 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: v7.4-rc5 (fe6ff8d5d675); the condition is unchanged since
9e3307a16953.

Changes since v1:
- Reworked the commit message following Miquel's review: the primary
  point is the mixed size domains left by 9e3307a16953, the overflow
  is a secondary observation, impact wording downgraded.
- Fixes tag now points at 9e3307a16953 instead of the initial import.

Boundary analysis: the preceding check guarantees
child->part.offset < parent_size, so parent_size - child->part.offset
cannot underflow.

Testing: built and booted v7.4-rc5 with and without the patch on a
debug-only harness (fake MLC master, 256 KiB eraseblock, two pairing
groups); a sub-partition of an slc-mode parent partition keeps its
requested size with the fix in place and is resized by the truncation
path without it.

 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe77e..1b396f3bd928 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -143,7 +143,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 			part->name);
 		goto out_register;
 	}
-	if (child->part.offset + child->part.size > parent->size) {
+	if (child->part.size > parent_size - child->part.offset) {
 		child->part.size = parent_size - child->part.offset;
 		printk(KERN_WARNING"mtd: partition \"%s\" extends beyond the end of device \"%s\" -- size truncated to %#llx\n",
 			part->name, parent->name, child->part.size);
-- 
2.50.1

