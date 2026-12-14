Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261440;
	b=K3jkKGaJuAEmHfUGbhXTOyUa+SyReVtLV1uIB7IAR9Kxe8ZNNrnYzuK+A4VV86XUvgou
	 M7vcQxYOmRfW2lvD6O5n1eZkpI2t/tYCFkVKgjNiYaIGG1k71puUdhsj1yz9EQdlMLaDB
	 zgqnO1X5TAmUa/+OezFleC3cQg3r00myfX2+Rbx3qNEUomdWmlBMAzuV/Ceuf2sya9qvw
	 MuST3FoKsYYMBVvsmEoiWMZrgd1BVhOZg12y03VSOF2nPg+7uEPTLKKUPVOrmoeXUr/XM
	 Pnl5y7gQDF/6y9G5WxAkvEwlWpEebmXY/RoRpwANjA5UopRk7KF/5D3gNQ42BuBzd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9mI0yYo/CI7rw+s4jfy0yLoQL4Rn/29d5YOPw7U3ehM=;
	b=e/kpoSb0Dcf/ElTFMz+N8EBrZOQHyzIcG68cW29gHOEKL70Qf2zzC9Gt0JMci0pieo8H
	 7hMwPWAcMc1Vn/aGMQDLE9D806Pt4REqvfM8kO4MqaAwZTMQuJMBsXMIbvv2x556FhtnC
	 /6lpKgIVyieWNpBwsXVypptbY08gz+JAe9wKNWKmJFGoltnTfi3ztK+NJJV1RizFZ7Ajr
	 Bw4FPbk5VQtt/nS+WAVxMI/sd3hvzomkgIEsfMDdCkhaq32Qot7f85kpiPUf9N86DGQc/
	 3Jt7mTIFPdk3ihGTSPVfWQwtxiOtf51NpGukYxUyQDT+IBJzbDLRYvL7zedff6isSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X62h44wA;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA4B606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X62h44wA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=9mI0yYo/CI7rw+s4jfy0yLoQL4Rn/29d5YOPw7U3ehM=; b=X62h44wA17VzTKhZKWeiyaIOKF
	PEHlJ69hwZMzQn7Fyn1FWVMrQAgfQ2h6MdAB10c11b85mMezEABsswvNFb08ekfCFgRYsQXfcQqD4
	p7UjFDufo0TzISAqpDCuz1Yx6iERE/AojcQ+5ohY1riXFNME/w2Q4/s+mcoM9lHNx0oZuHPcCGKDm
	5+ND/N0qds2sh4ZiVBrb13X+laJSeugRGdJO6ofRkyLJC10pBl6C8ABIn2IggtJCzcjQLlUQnOIcY
	IQQWxr4oW8hd4d6edn0RDq0hemDdkBw2wWLbCA0Mnfrr1gui4GPpvhSYWXZTJUIGDnyFgIZemHiqD
	g5yGtxng==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nj-000000080eH-1AMO;
	Mon, 14 Dec 2026 15:17:19 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: stable@vger.kernel.org
Cc: maple-tree@lists.infradead.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 6.1.y 1/3] Revert "maple_tree: fix 32 bit mas_next testing"
Date: Mon, 14 Dec 2026 10:17:08 -0500
Message-ID: <20261214151710.1765458-2-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151710.1765458-1-liam@infradead.org>
References: <20261214151710.1765458-1-liam@infradead.org>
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

This reverts commit 4eed29e8a8fd241b3eefd901721db3af7796e74a which is
commit 7a93c71a6714ca1a9c03d70432dac104b0cfb815 upstream.

The test expects mas_next() to stop after the last entry when it runs
off the end of the tree, which is how mas_next() behaves since
ca80f610045d ("maple_tree: try harder to keep active node after
mas_next()").  That change is not in 6.1, where mas_next() still sets
the index to ULONG_MAX, so next_prev_test() has failed since 6.1.43.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index ab9d4461abc9d..e9f57e0e310ea 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1872,16 +1872,13 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 						   725};
 	static const unsigned long level2_32[] = { 1747, 2000, 1750, 1755,
 						   1760, 1765};
-	unsigned long last_index;
 
 	if (MAPLE_32BIT) {
 		nr_entries = 500;
 		level2 = level2_32;
-		last_index = 0x138e;
 	} else {
 		nr_entries = 200;
 		level2 = level2_64;
-		last_index = 0x7d6;
 	}
 
 	for (i = 0; i <= nr_entries; i++)
@@ -1988,7 +1985,7 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 
 	val = mas_next(&mas, ULONG_MAX);
 	MT_BUG_ON(mt, val != NULL);
-	MT_BUG_ON(mt, mas.index != last_index);
+	MT_BUG_ON(mt, mas.index != ULONG_MAX);
 	MT_BUG_ON(mt, mas.last != ULONG_MAX);
 
 	val = mas_prev(&mas, 0);
-- 
2.47.3

