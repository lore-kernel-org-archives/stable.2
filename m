Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382758;
	b=HgosYQKnnpuHVlX87+hynJy4GzVyvuCO9B2Jk1AyWx1lvCHgsnq7Uza0L4gshH7V4G9K
	 DyhxBNntAWOMRXM93a0jqQ9Mvj4zIBVF9Ol9nNNwMrQ5uWp3ybTfAf/Kv/DdnFLNNoIyK
	 UPyo9Pg83vcnemlZu18pBNccXaMrEST9dkx6IPv0orBkA9h2uhFTe62qK2SwCJ9mL8AgI
	 s+BIWeQNq0im2xwnleM8jAQHIPkGBIImNX2qq0vWjiVzO0H3dqrs6RpKNfxP+4TvCXGxg
	 VKS0G+FHgVfoTSGIPIhYCmEFVgCWQFJcqYgrYIjLtd2LSjfPi91Fn3WbftBSh2+cM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382758;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BpkzR08ytvknv4SsJZiYQPlizSaZUhmjwwBcpwpqjJc=;
	b=H8nysl6VzsnN/pcOGDQzsMg1U842ToaYPeVBpkgDiuQYCxbZULepxoCptejYFniN3Sgh
	 g+GtGWyl1+qZ2DXkMA4AQbezt55chtj26hClRtuA8GdVZGS/izWX6EY6xNcGU0S+5TbzE
	 IgkgWU/Te8HmR7W/bvJAtxfbejdu1ZDsUR1hpMG42Wvt1e0B8zCvhr6rCVlkKiO3mQUoj
	 FpwOl/XMCczzxbJqPXQ6YpJemFq3WYQ+rhehKeo4DTDvHwJfqNjFOQoBByNeM3VEo2dVC
	 XL4lEs2oiojZ/yz4BThBxJSQ53xN8WbLUoeH4Y+xYgv2ud9j3COKj3aep63G2iXEmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OjkOkim3;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9998D606A31A;
	Sun, 27 Dec 2026 14:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9998D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OjkOkim3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Bp
	kzR08ytvknv4SsJZiYQPlizSaZUhmjwwBcpwpqjJc=; b=OjkOkim32PM1baDSN7
	CWokXyeYiEUILMI366bnvxkHxOb5qRhx/1xrf9Kq9fptwNXwB7o/G/0zIAYIVtx7
	hbNwSS8T9v78p+93+4q2NmSCC5n1hvfPJ61/C7EqZS+v6LG5wxJyIYfPA4oaG/Tn
	qf8kufUyaAnImZdNBt7G0zWyk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3P+FxJDFrLCGdRg--.38900S2;
	Sun, 27 Dec 2026 22:45:06 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Sun, 27 Dec 2026 22:45:04 +0800
Message-ID: <20261227144504.2042860-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P+FxJDFrLCGdRg--.38900S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw4ftF4UWF4fuFg_yoW5AF1fp3
	ykJFySyr18tF47ArnrGanxZw17Ww4qy3WftFWkJ3ZxZFnF9r4Y9a45KFy5tFy8Kas3Ar4U
	XFWqgF4fuF4UZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UXYFZUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hNMnGsxJHOTSgAA35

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
and blkdev_write_iter(). Clamp with count > vol->used_bytes - *offp so
the subtraction cannot underflow.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and tested in QEMU with KASAN and
lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE; not tested on real
hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
  non-zero writes at or past vol->used_bytes, while keeping return 0
  for count == 0 (reported by Sashiko AI review).
- v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com

 drivers/mtd/ubi/cdev.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..0be308e6d8df 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -189,13 +189,13 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
 		ubi_err(vol->ubi, "damaged volume, update marker is set");
 		return -EBADF;
 	}
-	if (*offp == vol->used_bytes || count == 0)
+	if (*offp >= vol->used_bytes || count == 0)
 		return 0;
 
 	if (vol->corrupted)
 		dbg_gen("read from corrupted volume %d", vol->vol_id);
 
-	if (*offp + count > vol->used_bytes)
+	if (count > vol->used_bytes - *offp)
 		count_save = count = vol->used_bytes - *offp;
 
 	tbuf_size = vol->usable_leb_size;
@@ -264,13 +264,18 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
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
 		return -EINVAL;
 	}
 
-	if (*offp + count > vol->used_bytes)
+	if (count > vol->used_bytes - *offp)
 		count_save = count = vol->used_bytes - *offp;
 
 	/* We can write only in fractions of the minimum I/O unit */
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

