Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876182;
	b=mo2UGnEBd8XtpkRc880oDdbca4VXyI0vSSayj2tYLsjBccm+q74rkVAk0Xbmm4bfP5YF
	 hUCG1o5pw5NqM0DX5lnXK0EGlsB9pmTZXp7QFBOKijeoHoXAfnOPARbM+YYcsW5Ppkpmc
	 V0ljR8RClCCu8Km+EPhVsrGJsaExmcdSD/hQ6dA7KX5Ekft1hVejXWCLglQmfPduQf43O
	 MuALH6RPYr6fH6027Y80Hrb93N6psHkw04ISzOFsYp4ROppV773xOO/K+7eDMmHft+vUp
	 r7iXS2s/wtrO+7PAzjcDG8FFWEVEtAFJHzN5ZUYSzcFBzZmGvZ4KeYT5a/YthEa98tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876182;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=u96eCr4yy7DbpMm6d4Yje9FZb+w7qOFu2j5YwL/FwjE=;
	b=3ndmgI2N5AhKxd7UGt8w47DLYOAGGYF9Oz2wlA/l+wZeJTcbpFLhgUoWUU9lUbdhDfvR
	 CZwMjVooIAwpNUQxGj338p52edyg7MsHZNqzcYdreWp+xM5HCQijGyHymJHEM0UGq0dAO
	 YxxFgL5eq4ts98tdscEk0TbIGAJdfqlNmtCQQSjIV0NnGuuBtl8vxWPiHfxXjBbjEh9gw
	 4ZwdeQCBvnvgSyutavjQISjNNZaleKBAFBkAs3URRUNQdi998pYWmNtErq2BTpcjptV7n
	 w+Nt4BSYCTvq0hoABrBIhVdg4YVo+cZu/yYW0RncAbo1Y13htBlPc8hshtxSnOhQQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogwBm1eQ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9F606A31F;
	Sat,  2 Jan 2027 07:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogwBm1eQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=u9
	6eCr4yy7DbpMm6d4Yje9FZb+w7qOFu2j5YwL/FwjE=; b=ogwBm1eQHFBggU8kmq
	I83+vePjlhB7LaPhDu1f4XjOSKZBUzWmd5SlGoN+YQLFU/WHIhH8v+hn6pPsnKJU
	8Z26RWxZYCpEKSihNnFtrVUn1SEHU3+bCVja8eL9bmmx5kNWIrtIcfU3ANpnowuu
	vsJyra1LpTLcBHZ1fTsxVaw2g=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD338PwqzhrV38DSA--.11302S2;
	Sat, 02 Jan 2027 15:49:05 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: kees@kernel.org,
	tony.luck@intel.com,
	gpiccoli@igalia.com
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] pstore/zone: validate kmsg record length before header subtraction
Date: Sat,  2 Jan 2027 15:49:04 +0800
Message-ID: <20270102074904.3219222-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD338PwqzhrV38DSA--.11302S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF43XF4rXFyrZw13Ar4fKrg_yoW5Jw4rpF
	W2ka45GF4kJ3Z7Z34DuF4fu34UArZ5Xa4jga4jyw1Sva1Ygr1vqryvqFyagFy5tr95WryI
	vFs0gFn8ZFyDtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnqXdUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hEQYGs4q-ElZgAA3F

psz_kmsg_recover_meta() accepts any non-zero datalen up to
zone->buffer_size, and psz_kmsg_read() subtracts
sizeof(struct psz_kmsg_header) without checking that buffer_datalen()
is larger than the header.

A corrupted or crafted kmsg record with valid magic and datalen smaller
than sizeof(struct psz_kmsg_header) makes size negative. For compressed
records kmalloc() receives a wrapped huge size; for uncompressed records
krealloc(buf, hlen + size, GFP_KERNEL) can shrink the buffer below hlen
and psz_zone_read_buffer() then copies past record->buf + hlen,
causing a heap buffer overflow.

When datalen equals sizeof(struct psz_kmsg_header) on a compressed
record, subtracting the header leaves size == 0, causing psz_kmsg_read()
to return 0 instead of -ENOMSG. That makes pstore_get_backend_records()
stop scanning early and skip all remaining kmsg, ftrace, pmsg, and
console records on every scan.

Check size <= (ssize_t)sizeof(struct psz_kmsg_header) before reading
the header and clear and skip invalid records with -ENOMSG.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; v1 was tested in QEMU with a
pstore_blk short-header image (WARNING at ___kmalloc_large_node before
vs. clean after, KASAN + PROVE_LOCKING). Not tested on real hardware.

Fixes: d26c3321fe18 ("pstore/zone: Introduce common layer to manage storage zones")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Change '<' to '<=' so zero-payload compressed records
  (datalen == sizeof(struct psz_kmsg_header)) are cleared and skipped
  with -ENOMSG instead of returning 0 and hiding subsequent records
  (reported by Sashiko AI review).
v1: https://lore.kernel.org/r/20270101131910.3169408-1-zihengw03@163.com

 fs/pstore/zone.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/pstore/zone.c b/fs/pstore/zone.c
index a3b003f..8d29362 100644
--- a/fs/pstore/zone.c
+++ b/fs/pstore/zone.c
@@ -963,7 +963,8 @@ static ssize_t psz_kmsg_read(struct pstore_zone *zone,
 
 	size = buffer_datalen(zone);
 	/* Clear and skip this kmsg dump record if it has no valid header */
-	if (psz_kmsg_read_hdr(zone, record)) {
+	if (size <= (ssize_t)sizeof(struct psz_kmsg_header) ||
+	    psz_kmsg_read_hdr(zone, record)) {
 		atomic_set(&zone->buffer->datalen, 0);
 		atomic_set(&zone->dirty, 0);
 		return -ENOMSG;
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

