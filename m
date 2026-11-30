Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021221;
	b=yRBTwRFpBCs0t7zSYOtJEkJdHLTZPlIOrmU6s0Ab2t+u/dRXMWZ5Mh1tgkZfSlmSnaXS
	 NrKZDCR6GROk2y7EajScF7V0WXHgrbIKkd02OCMWPIvJ9NXEZ2JKh08FLIaVb1hff9f8Y
	 Z3xupYmzwNHMeV9PGqQlgFbs5QE7ASQkUQs4iz+4wuE+Mz6GsS6jJaCJn8aTcnctxH/3N
	 1HVyUWIRnBKBVVBK+CniD1OT+cUKf9asWJIvNJdOyu04upxRTko0780fm3sKMMJbLf75m
	 QmlMb0rSTTliBYKu+4U9lWlLFli7gE8KD8E9N9kT6BhHLLcvwBF6nibKXIDoR3CtrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021221;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jL7oU57BsS17ib0Gjw9XKtCuom1jbC2DTFkADZrTSqM=;
	b=qg/mc8q+p0CnZzGdn+mSAmH12XUUkIjGE4yalnCEwMv+DK2RMNZ/wJudu8v21G6o0L/i
	 h8bhUJ6oXfnWto40PtmVnrClv2nkjXqrc3YrEQ5LLWrHdKJ2xRsQOGP4iWVrybiMewJIz
	 zx+OU+DmXoXcshJ6iI2CWvfA3hO96Rh4Vx5S9xJIFHiTscqIOwP9tGEBgusbwOAxa0QJ/
	 +tnDx/Kj0fxweWxcMQoz4SNu4Wd0vuV1LR9vTaiWlMjLxdEZk+lbACGYoH9dvvCBluSUC
	 MHoWcCJRwb18DEwPS/RfB2iQOgZg1eGF7YQ3swdASTHWhFdJei8sHdm16caXyKhf1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cGqbSgjz;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DFA606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cGqbSgjz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796021216; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=jL7oU57BsS17ib0Gjw9XKtCuom1jbC2DTFkADZrTSqM=;
	b=cGqbSgjz+MQ+3LEyDyMmjpTYZBfX0BvjmdBFF+lgwH+qdrbm731CF2wIgrGwykhEhgn15illRDVXU/TN29nZmcV5/hVDv1yh/KLmLayY17goS3bgXLzAM5U7RgH4tGMmBGc2qeGioTuAGBux6HXKFoZFNDjvH87Lrt8pgJD3OeI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=zelin.deng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XFfqhoS_1796021215;
Received: from localhost(mailfrom:zelin.deng@linux.alibaba.com fp:SMTPD_---0XFfqhoS_1796021215 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 14:46:55 +0800
From: Zelin Deng <zelin.deng@linux.alibaba.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	stable@vger.kernel.org,
	Zelin Deng <zelin.deng@linux.alibaba.com>
Subject: [PATCH] mm: vmscan: fix inverted free page check in allow_direct_reclaim()
Date: Mon, 30 Nov 2026 14:46:52 +0800
Message-ID: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

Commit 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in
should_reclaim_retry()") removed the free-page fallback from
zone_reclaimable_pages() and added an explicit check in
allow_direct_reclaim().

Before that change, allow_direct_reclaim() skipped a zone only when it had
neither reclaimable nor free pages. The new check was inverted: it skips a
zone when it has no reclaimable pages but does have free pages. It also
keeps a zone that has neither, adding its watermark without adding any free
pages.

As a result, allow_direct_reclaim() can keep returning false and leave
direct reclaimers throttled even though free pages are available.

Negate the free-page test to restore the previous behavior while keeping
free pages out of zone_reclaimable_pages().

Fixes: 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in should_reclaim_retry()")
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zelin Deng <zelin.deng@linux.alibaba.com>
---
 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 851d813d0937..71f91a8a003b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6858,7 +6858,8 @@ static bool allow_direct_reclaim(pg_data_t *pgdat)
 		return true;
 
 	for_each_managed_zone_pgdat(zone, pgdat, i, ZONE_NORMAL) {
-		if (!zone_reclaimable_pages(zone) && zone_page_state_snapshot(zone, NR_FREE_PAGES))
+		if (!zone_reclaimable_pages(zone) &&
+		    !zone_page_state_snapshot(zone, NR_FREE_PAGES))
 			continue;
 
 		pfmemalloc_reserve += min_wmark_pages(zone);

base-commit: 890dc639d8a33e674caa7ea9993dbd2416660447
-- 
2.43.7

