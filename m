Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705026;
	b=kXDNl6bsUlHH9EhtdfluZAXnukTISyDRMuj3GGE6+f+n6QmKnZ4wtrk/rDaJ/wSLOqq7
	 8nI3E2X6BaQqpbggbF/jW1luZaw6sUy6BsqAudzBOad0pLfbn8oPkb2bAcA7CrnTnYrjA
	 UPbu8bPI7kVzo+JwH05psYc3u3CA64bDVtY1uX35/k/YL/EkOLHsl1G65TDMZ2twD6ltp
	 cbriwsAOmdZ2zg/aO7MR+33gCFM4yqu8DILK9vTDjQLbhXzyBBiyNRDZ4Q+Ah/ok1z1L+
	 APeWzNdv3MQDJOIwVKwWFNYmWhi4DE9uHcLTodt1o+DGHDoS4F6s9P1zm7cNSRzcVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705026;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZLOkXu2Lqy1wHYPPif8EXI6LcUITT0Em+eTymT/9ztw=;
	b=pUQtlbAngsCFZ7bNKgUW3nMi3XXjSI5kLi6KPMWxoJYhdJno8yD8dzoqy7WeLo/0iNHS
	 qBxs0ZK4TRU+hiRH8vLAd/OfjeTxJvv2QZ8kBj/NbKZTEX2UNAC5a1QgD4eKRyiojp5wz
	 1ivNmJ+h9FHQ4ZjtoHTuoPz6HsDB+0zqBdn2GiQPv7uKMp3HLd8dLbaZq9LpPfgNczixA
	 M/ZsNYY2kF95GIK8Euda/gBS8BOKeFhUx1Qnd1nYLinhduaUD3zWjAUZNQvg1QGMx8AUM
	 x+fDIWH4TM31WBgML8VqFD2HN4bQxGXsueYLYW3YNWYyrjbImjNye6nM/pSn94Jp59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oj6LGiIW;
	arc=none smtp.remote-ip=95.215.58.157
Received: from mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB88606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oj6LGiIW
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eI7lmJB2wky9K7owq/y8PcNqEmGKiRB+l8ho2JKxXgI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796705022; v=1; x=1797309822;
 b=Oj6LGiIW3DEataNjprdYKfau3pk4q7BFp1irZPb5azz0Ro0oS1dPYR5RJQGVX/p9+xE0EKjb
 0E7v+mYvjByNyPRAEZrkfg68vlilYzBMTSkZ+7G6vXElajs+E3nQCDuMPXz49foP9mKVaG2sP+g
 tiNUGOhR/0hKcAdzVXnSjA9A=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce3f16722970af87;
	Tue, 08 Dec 2026 04:43:42 +0000
X-Mizu-Trace-ID: ce3f16722970af87
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 08 Dec 2026 12:43:05 +0800
Subject: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPMoLSrRAu1sSYiQyuC6O5ZL
 d/i/wsiBsIITXZBwIMi+SWhyDOwo14GZNQng+CiKgSXzPnAnJ5nb/WGrFZOYCmV4aaH1KwBHZ3
 fr+1+x91MaLd3Avf9AFzvGaVxAAAA
X-Change-ID: 20261208-for-fallocate-79f2e389b0bd
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, 
 Mike Kravetz <mike.kravetz@oracle.com>, 
 Hillf Danton <hillf.zj@alibaba-inc.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, 
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705018; l=1295;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=vNvjJvUKsc2TCWtWFsSW93UofJw118icPh/kYhpNGSc=;
 b=6hOGw5ScnS51F+tDksnZO4JqihTEBEr1mPKOxCaQSXjaFRLh69Fg8kBKhUnCfS90UevP8DwXz
 lPXAPlX6TmWCZXyvi1NchGPdG53WPrtL1prMdudjgDN3eNLuVguXspX
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
breaks out of the allocation loop: the post-loop metadata update still
runs, so i_size is grown to offset + len and ctime is bumped even though
that part of the range was never allocated. Faulting in the unbacked
range afterwards can fail with SIGBUS under memory pressure while the
file claims to be allocated.

Take the error path instead, leaving the metadata update to the case
where the loop ran to completion.

Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Cc: stable@vger.kernel.org
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 6d31af57b74e..90e5c304e542 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -788,7 +788,7 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (signal_pending(current)) {
 			error = -EINTR;
-			break;
+			goto out;
 		}
 
 		pseudo_vma.vm_pgoff = index << huge_page_order(h);

---
base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
change-id: 20261208-for-fallocate-79f2e389b0bd

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

