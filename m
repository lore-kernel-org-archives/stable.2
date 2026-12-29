Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533199;
	b=SNGKC5YLABP9XQj9nOZv2HHLOixCtEii5WK6B043PHZx5c09Gblts5ylwUsi3eWj/LaF
	 FCJdaLGI6dYpGdy6R/4ETXIvikIXfnydJxKuz/mttKUmuXXKBkiFkOQfOiLDLddJoIdl1
	 ZWUEs5iO7ad5EWu3WmCc7RkDj9QovjuhLDsfx7hKR4vLH4C72GjJTV5/bz6G/wmkl9D3w
	 26eWzQAbzghCevBQLNbPk6XQv/LvT19IcDfL8RJn3UAofaQLr1gnGWRHIJPzWrV4CNFFW
	 EXGcb0jOw2pwm2N1Q1Qg0nmIyiMDy1UOcXC6VmcwjszakjM0flnbmxl2QmDcJOFJIFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533199;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w6sfzUej40pcIYwULvhdh05HScAC7SyVlPSBZLWBovk=;
	b=viJyo2NS6GdcRt/O5jksSagapzZqZBQRvVfov/gG1qRUISoWERLbITVE//SkeOGCxHiH
	 g5fYwx1AfPOPHPOn7L0CG4G1tOBzignQBLvH4G4Zhs71T3gt3K2RB2lN/EKVnJE6MlpMQ
	 QuuWJiYWUpoaDg3f/d8hkpwJPCGssYsEcaIMhT4hs2Aw7Lp8A99l8RJ6TCeT//3cBvqcT
	 GT0plJwqwVaH6KfqEG/VqvFT7fL6u8NBeS4recA8H1raOgqI92UZFIWI7kQ3by7Mrp862
	 k3wwFZ/JLQHcbGEE1zV39SNqefUOdPdeBSkL0i32/tb76kB2MI/w/jgtJ1crJ81BUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtT7wxDn;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98351606A31F;
	Tue, 29 Dec 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98351606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtT7wxDn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w6
	sfzUej40pcIYwULvhdh05HScAC7SyVlPSBZLWBovk=; b=RtT7wxDnVp9mPIft7n
	bvlTYV5jtf0cwmBf9t1s/3A7oKxE5fXX/u2kh2KfXS6fYum+qVXiz0oN+qd5ZaqE
	rKXVlGUymfwhFOEhNxU2IxMOdA77eCRgisMonhXhPRPh5MyaCWHf/poxCxEbq8gN
	MSxGyA8mRwbJ8jMK9pC143Y94=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAX0wohcDNrza0GNw--.40628S2;
	Tue, 29 Dec 2026 16:32:34 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Tue, 29 Dec 2026 16:32:31 +0800
Message-ID: <20261229083231.2224698-1-zihengw03@163.com>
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
X-CM-TRANSID:PSgvCgAX0wohcDNrza0GNw--.40628S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw4ftF4UAF4fZrb_yoW5WFykpF
	WkKFySyr18t3WxArnrGanxZ34UX3yDJasagFW8JasrZF13Wr4Y9345KFy5tF95Gas3Cr4j
	qFWqgr4fuFWUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCYLPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QTMHWszcCRWCgAA3o

vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
can pass *offp > vol->used_bytes. The following clamp then underflows
count because count is size_t:

	if (*offp + count > vol->used_bytes)
		count = vol->used_bytes - *offp;

The oversized read or write walks past the volume, and
ubi_eba_read_leb()/ubi_eba_write_leb() index
vol->eba_tbl->entries[lnum] with an out-of-range lnum.

Treat *offp >= vol->used_bytes as EOF (returning 0) in vol_cdev_read().
In vol_cdev_direct_write(), return 0 for count == 0 and -ENOSPC for
non-zero writes when *offp >= vol->used_bytes, matching mtdchar_write()
and blkdev_write_iter().

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; earlier v2 was tested in QEMU with
KASAN and lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE prior to
dropping the redundant clamp rewrite; not tested on real hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Drop the two redundant '*offp + count > vol->used_bytes' clamp
  rewrites and the corresponding commit-message sentence to keep the
  change minimal (rw_verify_area() already guards '(loff_t)(pos + count)
  < 0' on the VFS path), as suggested by Zhihao Cheng.
- v2: https://lore.kernel.org/r/20261227144504.2042860-1-zihengw03@163.com

v1 -> v2:
- In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
  non-zero writes at or past vol->used_bytes, while keeping return 0
  for count == 0 (reported by Sashiko AI review).
- v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com

 drivers/mtd/ubi/cdev.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..df949a163b86 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -189,7 +189,7 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
 		ubi_err(vol->ubi, "damaged volume, update marker is set");
 		return -EBADF;
 	}
-	if (*offp == vol->used_bytes || count == 0)
+	if (*offp >= vol->used_bytes || count == 0)
 		return 0;
 
 	if (vol->corrupted)
@@ -264,6 +264,11 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
 	if (vol->vol_type == UBI_STATIC_VOLUME)
 		return -EROFS;
 
+	if (count == 0)
+		return 0;
+	if (*offp >= vol->used_bytes)
+		return -ENOSPC;
+
 	lnum = div_u64_rem(*offp, vol->usable_leb_size, &off);
 	if (off & (ubi->min_io_size - 1)) {
 		ubi_err(ubi, "unaligned position");
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

