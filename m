Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136660;
	b=DYKy3AExh40g+lExRKKz0KI4xp5gieVfMzjt+CyFa9BCF35Pfo9OpvToDDR0hcQVc7/2
	 iyUQgOSWgyvQ2TcwsteNR28Uy/rPGNNqNBnckOYSr5lj0tcpRIoaxNz0yyb8prZtAgmAS
	 vhhtRekr4M0hLc1zi1V6ixz5IgOQJ58a2VpsPIrsXB7DtVUgMo5lx8rcr0Qv2zYY2w2OW
	 edkRTBEkgGDd7JudyOgnl8Fk9cU9ch3SQ4pMBQ+7Y2lIfJ6ePNfrR/utMOQ/WXqQmzTWl
	 XTmN3zjIVMP+uDpi69DdEVq3+K5Mil+V068+WgbLN3cAm1KS3rCkdlQG3NOExqW/Iaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=DumejcszTkYTk4iWYTMTIoJgbWzzDg1sO5dUbk0kH68=;
	b=ExqZTCKlo/6Iezzl8f128XaKqo+hlC35MIohqrqzA9pAYuod/3csYTLdiBODxfJH7Mlp
	 gWfAeg4zRCsFIj/wjmOPirNWMRXcxoUxUrwq9Lq/o5xmOZoym8uvq5U8mGtn3FsEuUHzB
	 6ul4/1yPzAVnqHYFEOBzfASo3BZNdlfRBsXRQwbJpsr0zEIG9A+/TuSGNPMrD/ENQZJ0n
	 nG33N3aP5CHZenrqE1gIvsSU9SwQiGMucfO/3KA7k+rSa6Lx+rUU25TBnXV9DHSiZfoLr
	 pp8WHxSbM21+5noxfiEtZSCA2e5A7HZ6Co+oe1INfTqlkqURzCbIaMMpctBOIEVD0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZC8JQvip;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A166C606A31A;
	Tue,  1 Dec 2026 14:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A166C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=ZC8JQvip
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jf3jQ6knBz8Xrrh;
	Tue, 01 Dec 2026 22:50:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796136650;
	bh=emuaTUG8ptnwVHc+Bon9PImJuxe2BGbdY5f2rTvES8I=;
	h=Date:From:To:Cc:Subject;
	b=ZC8JQvipG1F3wFi9oIVSayC6HRD8r7/ukc02MmEWTAx1NBbN8UWvgE+z69Ku8Vi1/
	 pj1+xzOjO3YyLPQsgBOCtnWN/Rv7t8MJc4tR6XlXmaY85fhw7f4Cbw/iv070unx99+
	 i1TKZdSv2mwJBcH9f8EBtNrF/ZLrCUhYOs2oq4Opjk0PN2tsEwU9CmiyuIJXcEqnP8
	 ClwaZqoPxx1xPj+pE2mzLbKOn7No2Nw/DuOVM24D9+mZTMqP8G+TtUh5KgcIIf5Vnr
	 V/R6shhnETSIKMVdcV0abPcQnI2gQJwWI+olC3BMFHNR1U1n7nannXsLFa01G6JCtK
	 jrE7NuwBGrihA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B1EoheL054991;
	Tue, 1 Dec 2026 22:50:43 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 1 Dec 2026 22:50:46 +0800 (CST)
X-Zmail-TransId: 2afc6b0edec6ce5-477df
X-Mailer: Zmail v1.0
Message-ID: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
Date: Tue, 1 Dec 2026 22:50:46 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBtdGQ6IHBhcnNlcnM6IHRwbGlua19zYWZlbG9hZGVyOiBwcmV2ZW50IG91dC1vZi1ib3VuZHMgdGFibGUgcmVhZHM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B1EoheL054991
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 01 Dec 2026 22:50:51 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0EDECA.001/4jf3jQ6knBz8Xrrh

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The SafeLoader parser starts scanning the partition table at offset 4.
The read helper allocates size + 1 bytes and writes a NUL at buf[size],
but the scan does not check its starting offset against the table length.

If size is less than 4, the first sscanf() starts past the buffer. If
the last entry is followed directly by the NUL instead of a newline, the
bytes + 1 step skips the NUL and can put the next sscanf() past the
buffer. Both cases can cause a KASAN slab-out-of-bounds report in
vsscanf().

Return the table length from the read helper and check offset < size
before calling sscanf(). The parser still accepts a final entry without
a trailing newline.

Fixes: 00a3588084be ("mtd: parsers: add TP-Link SafeLoader partitions table parser")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on next-20261130 (QEMU/TCG aarch64 virt guest) with a test-only
hook (not part of this patch) that registers a RAM-backed MTD device whose
image holds a crafted safeloader table; the hook only feeds data to the
parser.  The parser is architecture-independent and was built on arm64 by
relaxing its Kconfig dependency in the test tree only.

A table whose last entry has no trailing newline advances the scan to
offset == size + 1, and a table shorter than
TPLINK_SAFELOADER_DATA_OFFSET starts the scan past the allocation.  With
KASAN the guest reports a slab-out-of-bounds read of size 1 in vsscanf()
called from mtd_parser_tplink_safeloader_parse():

  table                    unpatched                            patched
  no final newline (85)    0 bytes past the 86-byte allocation  2 partitions
  two-byte table (2)       1 byte past the 3-byte allocation    0 partitions

Kernel next-20261130 (253f86660c1f); arm64 defconfig with CONFIG_MTD=y,
CONFIG_MTD_PARSER_TPLINK_SAFELOADER=y and CONFIG_KASAN=y; built with
aarch64-linux-gnu-gcc 13.3.0 and run on QEMU 8.2.2 (TCG).

 drivers/mtd/parsers/tplink_safeloader.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/parsers/tplink_safeloader.c b/drivers/mtd/parsers/tplink_safeloader.c
index b770f41ef874..cd4c66623d9b 100644
--- a/drivers/mtd/parsers/tplink_safeloader.c
+++ b/drivers/mtd/parsers/tplink_safeloader.c
@@ -18,7 +18,8 @@ struct safeloader_cmn_header {
 	uint32_t unused;
 } __packed;
 
-static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd)
+static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd,
+						     size_t *table_size)
 {
 	struct safeloader_cmn_header hdr;
 	struct device_node *np;
@@ -61,6 +62,8 @@ static void *mtd_parser_tplink_safeloader_read_table(struct mtd_info *mtd)
 
 	of_node_put(np);
 
+	*table_size = size;
+
 	return buf;
 
 err_kfree:
@@ -78,6 +81,7 @@ static int mtd_parser_tplink_safeloader_parse(struct mtd_info *mtd,
 	char name[65];
 	size_t offset;
 	size_t bytes;
+	size_t size;
 	char *buf;
 	int idx;
 	int err;
@@ -88,14 +92,14 @@ static int mtd_parser_tplink_safeloader_parse(struct mtd_info *mtd,
 		goto err_out;
 	}
 
-	buf = mtd_parser_tplink_safeloader_read_table(mtd);
+	buf = mtd_parser_tplink_safeloader_read_table(mtd, &size);
 	if (!buf) {
 		err = -ENOENT;
 		goto err_free_parts;
 	}
 
 	for (idx = 0, offset = TPLINK_SAFELOADER_DATA_OFFSET;
-	     idx < TPLINK_SAFELOADER_MAX_PARTS &&
+	     idx < TPLINK_SAFELOADER_MAX_PARTS && offset < size &&
 	     sscanf(buf + offset, "partition %64s base 0x%llx size 0x%llx%zn\n",
 		    name, &parts[idx].offset, &parts[idx].size, &bytes) == 3;
 	     idx++, offset += bytes + 1) {

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.43.0
