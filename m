Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673548;
	b=mOPmkvX8A44GR/v3tDfuAebzGyFcpMadfdrkXmlV9qBgiBtj9K5vY1KMtVjetKluNwYu
	 O39E0lVvxsmbi+swCErsbHmq/eCFSl6veT7M3fWv2Pr3rboV5iYPIS/uCMHXui8o7oxEB
	 thrzY2etL0XBD5GUcvfMTp8RmSwz8OFttxPcR4S5DNZIMubkH+9BE8RuN9v9H7z0aLePW
	 VBAmNFopoQ5/DGhpJRKO4YTmTVqlTcmZ/pzL8fYrY+651GQqGKQiDSaVu2YuyyDZeQA8n
	 m4nQdUmAoudjuN8hltG3pgUp49zRn8MkgksjG1sxdTwvGbA1di+fuQfgoHr1cZNg5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673548;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQbUnypSeDoCV+1QZVWRecc9tOJc7lBmRLxNFzPIEFE=;
	b=L4MWUvZ41l6SF9b8XVc7Gt98WRfSc5MT/hZSRFAuhrkDAyC2C0tlTt8UuA8zzRQvGLzS
	 +np9jQwO/PF4/W0ycu8Sk1Qd9kpHlAfBih5jodRCYw9yjW7+QcIbgduwM6dzalK+/UMim
	 zqqiH1DF0z/2OqOwHtVZfQmG5mK5tJXvyI2ffTwM9+Yyfep3Ru4yCY4SzWJpU3Hcz72vt
	 tzUVTfKUOThCQN1hlhIqmZhu0xZyCHkXreC2GUFa+dEUh+30YAUiqgRYqoqNhq0JTDDFg
	 qcmztrM8QciUu2jRxXgir4kwC0Y9T3dnlkM37JWYAbG59APVZlL32za5qEXqdcgsyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039AA606A336
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039AA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WFQNFzJHuWenIjWxqbcwJ3i8g5V9kbZkubwLlmtl9o8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673546; v=1; x=1797278346;
 b=bitltblAPzu+tbfUaSXDIFl8UPgwnalIvtvw/KqHPR1PYkdAZH1lHwhnsXVjeQyEYSGYXYXU
 4sCaeI1WEIaCEYvC5qvRgeyctzHHvmB/t+mBCUfnIPs1Fho0o3/7B7fyZ6rxF6yhVV6kj/Ohl1k
 Ff0BmXIdkDjYeJ/uiRxC8IrQ=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d82b1291d4691f18;
	Mon, 07 Dec 2026 19:59:05 +0000
X-Mizu-Trace-ID: d82b1291d4691f18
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
Subject: [PATCH v2 2/3] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Mon,  7 Dec 2026 11:58:06 -0800
Message-ID: <20261207195856.2262491-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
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

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. RWF_DONTCACHE overwrites
hit this with threadirqs on XFS until commit 34ecde3c5606 ("iomap: don't
lose folio dropbehind state for overwrites") and on ext4 until commit
7d7c9c83c822 ("ext4: complete dropbehind writeback in task context"). A
folio marked dropbehind after its bio was submitted would hit it too, as
that bio is not set up to complete in task context.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: fb7d3bc41493 ("mm/filemap: drop streaming/uncached pages when writeback completes")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 2e8ad06bb271fd..fc97c41ed98afe 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1702,9 +1702,10 @@ void folio_end_dropbehind(struct folio *folio)
 	 * but can happen if normal writeback just happens to find dirty folios
 	 * that were created as part of uncached writeback, and that writeback
 	 * would otherwise not need non-IRQ handling. Just skip the
-	 * invalidation in that case.
+	 * invalidation in that case, and also when interrupts are disabled,
+	 * as they are in forced-threaded interrupt handlers.
 	 */
-	if (in_task() && folio_trylock(folio)) {
+	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
 		filemap_end_dropbehind(folio);
 		folio_unlock(folio);
 	}
-- 
2.53.1-Meta

