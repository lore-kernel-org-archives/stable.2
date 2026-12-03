Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285171;
	b=m5k5qV6q3W12oPE5MUMiy3kH7k2VIpTmAmFYHkI020i4h7iKmUgbrWisJu9hQfGkh/Er
	 rCVxhEtzRG3/yxb5HaFUzpn5uPmivpkt3LCbm35fgboN6jtHntOIUrpy3ZeIT9QZlTN5s
	 i8A7JcUqhCSpS1+8sLZZjqmR7Q/9T1/MvZR/euVrg4nl3bSGvOclCgkr4hXjR65qvuwSo
	 xOczsgWZX6iK5//PZH+Mxsb6ku173G3JklCvyeTnXgYJTDLvw/Zs09oVRMsyC816/Of9Z
	 Qls3w1QMpwP8f9CyMOLmf3tI+p7A4odt/ZA5jBkKzHV3niqoQoZ5AasQresn/Uu4RGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285171;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xIB/3t7Jl6aQU7NtbPhtI7xp8Ga4ilN7ohbOI42oiIo=;
	b=YiVSaFcr1I72yL5gDL25FVghwX1Y8cH4R6jO8hw8VDyGUMY+HEhd/RRTt6jSspwopvPT
	 b7dO6p6srDMnyfjQta6qksiJnL1hDYHrU0dbpgC5Xui49ylZhK2z8s5oFQBRJ3Gv58+sM
	 /XTqG7SYLNEgJUu1q1suOVD6hWwj+8b2hCQVFh+9KSvIjAQsNVIB19iqk21BeoshBlRjH
	 x352T4rSjf5gz8FFfOypoV/OUQnXUhz/0AeAnOA0Aaw/7z7u91AeY9uZWg6QaL64IP5OU
	 n0Yk91rtV94mCa98m3IcJT91bQwYdeJpET57MPuC2/C0ZgbVTbg5EKiufRa5150GykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=MexTafzs;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6E4606A322;
	Thu,  3 Dec 2026 08:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=MexTafzs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796285160; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xIB/3t7Jl6aQU7NtbPhtI7xp8Ga4ilN7ohbOI42oiIo=;
	b=MexTafzsEmFeFQk27owo05JKpVhcgiC9Z1/6vlkXbBIwgyiXG/F6S6crh8Fjy791r8O0uc35ms3KlmzKLOra3f853I6naDS0btbN+Z6ylvMcuYcvrIzIddVr5i9l+VvPt9LorCFsHEtXXG/pT/EUmJ0AT8xQzNxTx7X0nngYe8k=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04616573|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0294717-0.0104052-0.960123;FP=4387749034006422119|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kFaIAZp_1796285159;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kFaIAZp_1796285159 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 16:06:00 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: mtdpart: fix overflow check for partition offset and size
Date: Thu,  3 Dec 2026 16:05:47 +0800
Message-ID: <20261203080547.15619-1-fangxy@xiaopeng.com>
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

allocate_partition() checks whether a partition extends beyond its
parent by adding the partition offset and size.  Both values are u64,
so the addition can overflow and wrap to a value smaller than the
parent size.  This allows an oversized partition to bypass the sanity
check and be registered without truncation, potentially causing
subsequent partitions to be placed at incorrect offsets.

Partition definitions supplied by MTD partition parsers, such as the
mtdparts= command line parser and device tree fixed-partitions, can
provide values that trigger this overflow.

Compare the partition size against the remaining space after its
offset instead.  The preceding check guarantees that the offset is
less than parent_size, so the subtraction cannot underflow.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: v7.4-rc5 (fe6ff8d5d675); the original check is unchanged since
1da177e4c3f4.

Boundary analysis: with parent_size = 0x1000, offset = 0x100, and
size = 0xffffffffffffff80, the original addition wraps to 0x80.  The
original check therefore misses the oversized partition.  The new
check compares size against the remaining space (0xf00) and
correctly truncates the partition.

Testing: static analysis only; no runtime test performed.  The patch
applies cleanly in both directions against v7.4-rc5.

 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe..1b396f3bd 100644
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
2.50.1 (Apple Git-155)

