Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221534;
	b=vEdn/sUrpOH3m25wFgALODQ4QytNyaP0vlJSCNa3sCarayEGLrQebAt6kIYnQvvC5GxB
	 TLAxUMhrCOw6B+pYadfQ3jrOcBUocbjbtsL/ZeYl3EHnfVh/9SdUhZAu0qaaLdboZcnD0
	 qv+vDKx1amrU7M7gEaZiWSFLzCyA3xnK4ukWvaHq1+JFHS31v3y2zYcVQSFQRYVynVetw
	 UhjtabOEKw6RNeSYJtrNXUwg1n5kpVi3iNhkoMcceVzhWbaNGDJ21GK+aJBa86ox/dGZn
	 lpQALuXNfa2BGZ38L9O423hvKm/UQtTERLKKnmImCOwbOdQiE9Ji4kPzJx8qOQcdTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221534;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UFbBw0OYXmL+UnWUZefR/a+ViBxnVAymuYvwu7jKQT4=;
	b=qrL1twvWO+zwHomTYuu+r6UUgrOeS6Bgup5bo6gKRYPRJWsM6ovxAQCc8UaguBy6We55
	 HsZPcIQIxO0LxLaNI9PkP/S9rbPtYJpsrnJXLu84uGOy3Imc9GbOn3NVLrQU8TRKOvqy6
	 gRmUcG283TYK5QzTLmYJEgWSd5kuxgPdm/S5+KYngbrWaTm9Bjoi7bdsOgaCH2GS5R5Gh
	 rGADGzxPzUxj5nh6gEwgLBoglYEZfMRaI7z3beKbY4MVViJmqrKg88qUO+R5QtoRDtFay
	 5XEhVxc3lYCL/bavHqTOsxkHV5xVusf70FNFFRICrlAY3iLc3M/8GgkzAi20k23bRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OYmqxTzS;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94173606A331
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94173606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OYmqxTzS
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=40iLxNTHHqWq/4jWoVnVt3MCsf2agEpk7UFklAEHqrE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221531; v=1; x=1796826331;
 b=OYmqxTzSYvWH61y6LhW8B/63f7BFCmIbsTBBUPrwThQg7St2CzJoIx9bDbhMvLhyNMOiG+5y
 qx9DfpLMI1xSwux+aCoGh0uMlY0HpvG5kvToI74T+H6Mu/Fla9IQNSnKHP+rS3xOOZ5fcDpZ4JL
 eat1WmVu0SqwdqqhaMSvVE0E=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 147ad8aed80b9d9f;
	Wed, 02 Dec 2026 14:25:26 +0000
X-Mizu-Trace-ID: 147ad8aed80b9d9f
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio migration
Date: Wed,  2 Dec 2026 06:24:36 -0800
Message-ID: <20261202142513.2951661-2-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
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

Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
migrated dirty dropbehind folio is cleaned without decrementing
WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
kick asks the flusher for that many more pages. Copy the flag along with
PG_dirty, before the new folio becomes visible.

With RWF_DONTCACHE writes and compaction running for five minutes, 1313
to 1709 pages leaked, all of them migrated.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379f9..81a8e46778610f 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 		folio_clear_dirty(folio);
 		folio_set_dirty(newfolio);
 	}
+	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
+	if (folio_test_dropbehind(folio))
+		folio_set_dropbehind(newfolio);
 
 	if (folio_test_swapcache(folio))
 		__swap_cache_replace_folio(ci, folio, newfolio);
-- 
2.53.1-Meta

