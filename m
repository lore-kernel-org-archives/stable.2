Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365139;
	b=C1EjmVm0MUIq8vITH2dpEeKJyZrQn/1mORClgg/de06WC8TN6JVsBWE3kfQv8ZTYXZMQ
	 RWjaiuQPAJDokot3z2GY69a5l5SfItPC1eg55LIAsidTUBsnaST+wqQr5s+dXGwxPi+dr
	 whatfh2sOtugChUr1TG+pLZZxRiv4ncRxJa90gNcWhMa9J4sPVhf8zAgWUM7IokhxPQOn
	 C15RCVluG1fkAfwR/nIPmhK7PNdMXbdTHW5LIYEADNqQNrHP9r0Z4AJnl3SCAM4XcaysK
	 2JlQzemOmk8iUVssZxLlr9XJSXdfIfxKxSdkTpNXBRgnQs9w78zYbLI2N0sFIfgHjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365139;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lWeUh01r1sruRpmOKuEPH074bnHnY+ALFTXT6TeFU/Q=;
	b=BfOE8YR9tC6Sw3lYNRsucfG6m+hNfDc/P8vfj6XnXGnBLlY3XH8y/E2oFJ8YlcIv0DnS
	 nYxK5JyxH2NYvOOLxarXHEqczSq6KZN6Wrg4QslhJU4zb//oAuwJureTLA0twb9CBtjye
	 b+NIQ9d1YHrciAow0CK2QkKb1sFHBPRMzsyaQdVUdoYi9ta95shfmX4eGSgKdvy4eB6ZA
	 WZx8y6K1lkGwAlnYJALOClK5c15bSa9OIeVXR2BALdmBnzqX39h66LoHAWRUBUW8kpHht
	 VfAuy73FqI8ZGBjLVF5mTTuKEtpvQi6lopNbkccq430YA1e6uj9XbrTjCeLkezFtc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B7peBRqn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A2E606A31A;
	Sun, 27 Dec 2026 09:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B7peBRqn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lW
	eUh01r1sruRpmOKuEPH074bnHnY+ALFTXT6TeFU/Q=; b=B7peBRqn/IE/US3suX
	6/XYaWZdt6ygvAi+4kQg3gzyLrHevl+o4flWgy9rnJw5NPMlqQBk0yxmsUh1tnRi
	8ZllRUuE52T9boffBFY9YOx8e9mcXGCyLa5NIEOoiW1iJgJUiO2aocmgbJDiNHUb
	QTTj4dL5qg/VgQRRTetS6SsTs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXX+aa3zBriLdIRA--.34621S2;
	Sun, 27 Dec 2026 17:51:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Sun, 27 Dec 2026 17:51:20 +0800
Message-ID: <20261227095120.1925434-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDXX+aa3zBriLdIRA--.34621S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1DJr1ktw18Xr1kAF43ZFb_yoW5Wrykp3
	yktFySyr18tF4fAr1DJanxZw15Ww1qya4ftFWkJasxZFn7Wr4Y9a45GFy5tFykKas3Jr47
	XFWqga1fuF48Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCFAXUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RsFVWsw35vBJwAA3f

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

Treat *offp >= vol->used_bytes as EOF (returning 0) in both
vol_cdev_read() and vol_cdev_direct_write(), and clamp with
count > vol->used_bytes - *offp so the subtraction cannot underflow.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64. QEMU KASAN and lockdep A/B tested
with nandsim and UBI_VOL_PROP_DIRECT_WRITE: unpatched pread64() and
pwrite64() past vol->used_bytes hit KASAN slab-out-of-bounds in
ubi_eba_read_leb() and ubi_eba_write_leb(), respectively; patched
pread64() and pwrite64() returned 0 with 0 KASAN/lockdep warnings
while in-bounds 2048-byte pwrite64()/pread64() matched. Not tested on
real hardware.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/mtd/ubi/cdev.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005ef376b..69cda29c8694 100644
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
@@ -264,13 +264,16 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
 	if (vol->vol_type == UBI_STATIC_VOLUME)
 		return -EROFS;
 
+	if (*offp >= vol->used_bytes || count == 0)
+		return 0;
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

