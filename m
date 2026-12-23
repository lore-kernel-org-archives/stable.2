Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041132;
	b=m9qc2ItqZJmhSfYGoVGjHldyi58FxI9LhmEnbiKdtPsXZIn/2jSEbYxkrAeh+JgBC0+D
	 RM3gbMUUs/fAvyvvoulRaRAn780isiSOM25xG+h1EynH6eCz5mmYdaZhZPwejOig2Z5uz
	 LIrfMLERMMc66EYPdxW+BRkJ8jMvMVEXqYOwTQ6NhsYbXYIlWRaYK0Awm0J10yTPQn6Rb
	 7mPIJ8S0qQwdcyYAF4M/J0P+K+mnaU+ihLYwrxiNOeaE2mr8ioKo+i7QAhEbWAAMIoip3
	 bSSSo4Orbl7CYcEh+LlTPGgEaeTFbWrmjAlKEuDlMA7Rw7VzLSkr1jqgareYF15Pqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=RONz7MZC9ygzoOxZ11HpftCVcSuaC5FE0SZa37bzWDI=;
	b=ePCWUYuSWI2mcmb0gYxZgVF64OltehnDXzsKgs8bl6GBERFUCbT0O1lYAd8fqFQxq15J
	 iJMYVEy5x8C6Z74zM7Vh4LCYk5CpC0CTB48QgnfdA8kvs/fhYZUIGHm8OFvu0pnfyV8EP
	 kBaYrXP5kboAmIIiYgzY1T0UUv0wG+Fe7cP4P8cCebkBG5OPenRmkIzvci+w5fwkPzieV
	 9jQysXhi+b8aqWq6xKx6FdJvbXUrwrZgVRxeSnfwSFFxkO9K5BWNQ/QBdBGBqX0SsIFpD
	 AF1kp0dkFuSb6EGf+/gnr8kbpaZF+6nn9L8nSKBKCskUR285JuqX3V0Sm4x59mFTczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=zcRouMJg;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ABA606A31A;
	Wed, 23 Dec 2026 15:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ABA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=zcRouMJg
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvc225vspz8Xrnw;
	Wed, 23 Dec 2026 23:52:10 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798041130;
	bh=uzRmoMVXXy4kVx4MYSZ+NHHROc0DbEcnxd0b7Y2imBE=;
	h=Date:From:To:Cc:Subject;
	b=zcRouMJgT5Wu79XPBGONQxJ2qGduMZpjJBuoJ53oiW5zFqxB8Oay7Ou8Z3g2CVimI
	 iyH5+aWpIBCpWUl1KXdaBe1rlv6Euqh4FziybBKtH2y/5MEm7rYuF24b4iVdIZ7hBD
	 kmnja5n6/xN7Volhp/oDzGmnlxwSp3x837aWtL3XrmK/clLEVZcZusmDgx4xCmsgl9
	 YQjK17k87QMP0NbDUEKO3icZc89PdM9Kd9L1iluw84uIUiIEP6rzKcmOZoY/5UgD27
	 cCoQkblo+4QOQYlJ8D/K6C7HWHY/HT4IGojbnC43Ah0OTEykVGcRSHMjN+cAI9lfMd
	 rFPMF1i3MObuA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BNFq2R8052687;
	Wed, 23 Dec 2026 23:52:02 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 23:52:05 +0800 (CST)
X-Zmail-TransId: 2afb6b2bee2513a-c0ef3
X-Mailer: Zmail v1.0
Message-ID: <20261223235205681sArzjuKNlWF3kjYjSOrc7@zte.com.cn>
Date: Wed, 23 Dec 2026 23:52:05 +0800 (CST)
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
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <aambrozewicz@nvidia.com>
Subject: =?UTF-8?B?W1BBVENIIFJFU0VORF0gbXRkOiBtdGRzd2FwOiBhY2NvdW50IGZvciB0aGUgc3dhcCBoZWFkZXIgcGFnZSB3aGVuIGRpc2NhcmRpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BNFq2R8052687
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 23 Dec 2026 23:52:10 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2BEE2A.000/4jvc225vspz8Xrnw

From: Shao Mingyin <shao.mingyin@zte.com.cn>

When the "header" module parameter is set, mtdswap_writesect() and
mtdswap_readsect() reserve block device page 0 for the emulated swap
header and shift every other page down by one before indexing
d->page_data[]:

	if (header) {
		if (unlikely(page == 0))
			...
		page--;
	}

mtdswap_discard() does not do that.  A discard of block device page N
therefore releases the page_data[] slot of page N+1 and leaves page N
mapped, so the discarded page is not discarded and the following page's
data is silently dropped.  Discarding the header page itself frees the
first real page.

Apply the same header shift in mtdswap_discard().  A discard range that
starts at page 0 drops the header page from its range instead, since the
header has no backing page.

Fixes: a32159024620 ("mtd: Add mtdswap block driver")
Cc: stable@vger.kernel.org # v2.6.39+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
This is a standalone resend of 2/3 of the original series [1], as
requested; there were no review comments on this patch.  No code or
commit message changes.

[1] https://lore.kernel.org/all/20261216183146939pxLTd6fSrbHZJnerwBWqb@zte.com.cn/

Re-checked against mtd/next d9b68b042560 and linux-next next-20261221
(742bc5bf1c12): drivers/mtd/mtdswap.c is unchanged (blob
92e38ece8931) and the patch applies cleanly.

Tested on next-20261204 (29beb21c21ad) in an x86_64 QEMU guest with a
256 KiB RAM MTD device (four 64 KiB eraseblocks) and mtdswap.header=1.
It writes page 1=0xa1 and page 2=0x55, discards the header page at
offset 0 (reading page 1), then discards page 2 at offset 8192.

                               unpatched             patched
  page 1 after header discard  0x00 (lost)           0xa1
  page 2 after page 2 discard  0x55 (not discarded)  0x00

Scope: no swap allocator; RAM MTD is not real flash.

 drivers/mtd/mtdswap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 92e38ece8931..b9921489e26e 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1148,6 +1148,14 @@ static int mtdswap_discard(struct mtd_blktrans_dev *dev, unsigned long first,
 
 	d->discard_count++;
 
+	if (header) {
+		/* Skip the emulated header page, as reads and writes do. */
+		if (first)
+			first--;
+		else if (nr_pages)
+			nr_pages--;
+	}
+
 	for (page = first; page < first + nr_pages; page++) {
 		mapped = d->page_data[page];
 		if (mapped <= BLOCK_MAX) {
-- 
2.43.0
