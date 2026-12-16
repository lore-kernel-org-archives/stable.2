Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417121;
	b=AaVfEVOxLExGjFdYVrO4+YCK5wt7RvkttpaJt9jW/Mof0ZkA6a0uJ8jgGNa8ndtyOB/a
	 uuB3gjaI+kW+DYn2N7qWJyel+Jyb4IJHp4/Bn9XRMib0EpaK36ss6j2DiLnaseFOLuyyZ
	 RM00J75qzxBlgfV1vZS26NtXpvd/xZrLZuA6Ia70sdgu9kgxj87oFMYTzP8eSUvI5SNqY
	 JjrisUwnM1fl8ApMTGjJneJuHx7kgdM12AxWhzpoaX8xrgZJAstZggdZ4jnSvh+eKQpSb
	 K+VmjHUqH0uy8qY+Wnrj30ZC+Y5lEpnr+ubs4WNRQPrehkCE7xHbQ3DCyqFUpeWxOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=3Ctn4Qj95Jm6CsxLmMUvdvP/Gwh7n+dSqTcCn0QAJ8Q=;
	b=llS5l8Zz0V7OfhieAd78ZZO0sdKVpzeRNGBHbxTrianziPo5kr40gZKX5SCGQsuC3tHW
	 SKXcoKWDo6jYrPl7pAjdWa7PnjHuu1UK6u42Ctw5Ur2xXPw28nW+ROH0BW5fefuHx/bin
	 nEPN2yaYaixjV0eDUsnZITnrTkkOavnWLlETCKnJ3FJADbzCQlV68KfieHa3wM0EOKATv
	 YPM+Yx0GgbO7DXoQG9knYQBwdMDVjHDfLEhbCuEfYuB3snZ4lbwv8DcKW6bGArDgyicir
	 9M6nxCC3a+/BHUfxPuFlDHz4ge2/qY6GvKqclLV3qz9RHhIj2T8fo7v/72xxLQ+ksxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=P8DfsVrU;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278C5606A321;
	Wed, 16 Dec 2026 10:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=P8DfsVrU
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jq9Fk0qySz5PkGm;
	Wed, 16 Dec 2026 18:31:54 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797417114;
	bh=p7aE5FEuvYrBDdwAV5ASDcvSm3vtJ0XwEk06XNy1ujU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=P8DfsVrUQMmuw0lChoTt9VE8wbm+WAHGBObiM+inS8xabsxEZ5RxBylMIVtyCGo2F
	 9PS5d7RHcrrEbjLYzCuzvq7+eDIOZyaUcq9KvAxULIlx8RjWHok8UYzYFUf1wiyJWu
	 wV1ydGIfQpBEe4CkI12TO7DLT49/00mZXm8H5eAf06xCF9cD45OAtjb2+D0BW02KCY
	 VMeqxKqjSdbVQ3UwfQabvBLJq6VMIKWlCBuMts/ZSrMHRymSr3fw/sc79YhRsPlKEZ
	 BFyqlZM/gpMNrJ5SP0cynSU+sQs/8bFQX8whUqS5NSlqCvBVKClvNUu2+9H0fMivEK
	 +sliZ7SAWgs1g==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BGAVkxp071881;
	Wed, 16 Dec 2026 18:31:46 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:31:49 +0800 (CST)
X-Zmail-TransId: 2afb6b22689564e-f09a5
X-Mailer: Zmail v1.0
Message-ID: <20261216183149244I9tatt68fs37GTJZ1UINo@zte.com.cn>
In-Reply-To: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
References: 20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn
Date: Wed, 16 Dec 2026 18:31:49 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDMvM10gbXRkOiByYXduYW5kOiBwcm9wYWdhdGUgcmF3IHBhZ2UgcmVhZCBmYWlsdXJlcyBpbiBuYW5kX3JlYWRfcGFnZV9zd2VjYygp?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BGAVkxp071881
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 18:31:54 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B22689A.001/4jq9Fk0qySz5PkGm

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nand_read_page_swecc() calls chip->ecc.read_page_raw() and ignores its
return value.  Since commit 25f815f66a14 ("mtd: nand: force drivers to
explicitly send READ/PROG commands") the raw page read can fail, for
example when the controller's exec_op() reports a bus error, but the
software ECC path treats the failure as success: it computes the ECC over
whatever the destination buffer and chip->oob_poi hold.

A partial page read uses the bounce buffer as its destination, so both
still hold the previous page read through this path.  That page and its
OOB are self-consistent, the ECC check passes, and the caller is handed
the previous page's data with no error.  The page cache and the upper
layers therefore see a successful read of the wrong page.

Return the error and let nand_do_read_ops() fail the read instead of
using stale data.

Fixes: 25f815f66a14 ("mtd: nand: force drivers to explicitly send READ/PROG commands")
Cc: stable@vger.kernel.org # v4.16+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on next-20261204 (29beb21c21ad) in an x86_64 QEMU guest with
nandsim (512-byte pages, 16 KiB eraseblocks, software Hamming ECC).
A test-only hook makes page 2's raw read return -EIO and drops
NAND_SUBPAGE_READ to force the bounce-buffer path; reads at offsets
513 and 1025 use page 1 and page 2 respectively.

                          unpatched              patched
  read page 2 after -EIO  0xaa (page 1 data, 0)  -EIO

Scope: no real NAND part or read-retry paths.

 drivers/mtd/nand/raw/nand_base.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 58dbcb004a62..a905d11d33ce 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2956,7 +2956,9 @@ static int nand_read_page_swecc(struct nand_chip *chip, uint8_t *buf,
 	uint8_t *ecc_code = chip->ecc.code_buf;
 	unsigned int max_bitflips = 0;
 
-	chip->ecc.read_page_raw(chip, buf, 1, page);
+	ret = chip->ecc.read_page_raw(chip, buf, 1, page);
+	if (ret < 0)
+		return ret;
 
 	for (i = 0; eccsteps; eccsteps--, i += eccbytes, p += eccsize)
 		chip->ecc.calculate(chip, p, &ecc_calc[i]);
-- 
2.43.0
