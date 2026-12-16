Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417116;
	b=T8DLcXYjTMBq++psK5aAYxy8m0dRKqtLyLlc5FwKHPu6GbHJE5AtyUFCR/qgKb5DT/kA
	 pNxumH6J1tNX+sMj0cg5IJWaKzc5VTzHYdKdzzeFI6mYN7zdnVHsyQzvYFGp+Bt33UCcZ
	 hWPKI693xG3E2/OOIYN/hb2TevC7fmq0KhKH2dJ5jzy45k/0IZumMsyQ8QOM7v98s2IQu
	 VCloQqBC6EUE4YoNITwe6jsaNTrmPxQXoV4EEIs4FMupQWzCsTNHFkD3GkClzSEG8+Oob
	 suqJVJchu111LgMJuLW29jxb82wLyfvoi94JdTfuJmz88G4g0kmoTrFzhV4aNloDC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=djCDWgFVQnzn4OGV7JSXTLooFvX7bKhlX3w1UOuoiLw=;
	b=tuyJg5NT9oi/TdnngvU6yEsYhmBoCJQiVlQ6zJjy39zE/g+r0K5jwft5/jg4NKBTmoYg
	 ziaeaAR6PwLyLDWzvg4GNrmEAjVo3w+9zbthV+CxExjz7o1oRS/t6kY+sIzZAudscmsik
	 S69WWHSC79fwmlWY5mfkKWJEtBeSqRQGb/lJ7ZKc0hqGWzJRGCeVP2Qe/PMaEEaCECyvv
	 Oe34t2Hivw6PV5I6K4KqgCIqNH3tz4aUVmg+51rkUV4I7gWvPZOr7RmKr/Q/zQuTS3BOU
	 zLrMIRSwC9IQxjKBWlp33uAoWnzLweHqok34AtYagfjNPMic+LvfAin5fLKpG00F7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=0pMVpDkk;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D9C606A338;
	Wed, 16 Dec 2026 10:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D9C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=0pMVpDkk
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jq9Ff2dKwz4x69g;
	Wed, 16 Dec 2026 18:31:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797417110;
	bh=I20+Z3wQed+hsFOKwEnYvF/iNwf7d+/8AjYV0VCJwM0=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=0pMVpDkkTGhsE5KHJLiYZPbw/2Gb3vPdjvsPc4QANv1TgZCSvvJVUgHjmO0iC+G2Y
	 EoRQKvnR8Y6UFsBbafNRGHyy3cjY7WTcDKhhjMxyVo2z6jgG03ojvN9jS6kgEEmxwt
	 bLQz6n9j4jdmnGgg7fKz3qukmq5NHKcBi1srYaQ9QJX0pM8e/fd3vWDIw9uKQHDP/u
	 xaqWsB1hYR/Tf7ykalYjJYxIzIe2akT8mz11R8a7tFll5BxtAroRke7qgxVXlAQq1m
	 P2YdX/cjmw5MV9RpsfltcLYHbbERQfgxqYLQdlxvk1hgs8UqAd0JVsgQQ1M58hGnke
	 2mERpCgLABIEg==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BGAVj9q071870;
	Wed, 16 Dec 2026 18:31:45 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:31:46 +0800 (CST)
X-Zmail-TransId: 2af96b226892574-038b9
X-Mailer: Zmail v1.0
Message-ID: <20261216183146939pxLTd6fSrbHZJnerwBWqb@zte.com.cn>
In-Reply-To: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
References: 20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn
Date: Wed, 16 Dec 2026 18:31:46 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDIvM10gbXRkOiBtdGRzd2FwOiBhY2NvdW50IGZvciB0aGUgc3dhcCBoZWFkZXIgcGFnZSB3aGVuIGRpc2NhcmRpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BGAVj9q071870
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 18:31:50 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B226896.001/4jq9Ff2dKwz4x69g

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
