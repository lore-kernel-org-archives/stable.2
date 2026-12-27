Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366257;
	b=ESd4DApzdt4gZvOGTC0MwV/Uuzz51kcF0zJyPaO9iEK59Gh276qmuGDPjmTRVMhWrDcC
	 DBtRLj5T6xonFIvOJSLPWFlrssiAI70/hiZrixaubkj9PcX0MOOWWEFAAUECGBrafut6z
	 EeCBUspPZ8DtBembjeGEZKXAhfvPSU5S+EO1JOgPyFLAsPGRPwwAG1+TmI/bwCgGgONKy
	 D2DuAeekJwAX3wDVGerTrVeUFKWDGloAXcRUx+ESGwL7n8KIpIgs7t3qZXPaI1H0T23/H
	 KbJ0nKGVmpGuIMaHTNyhWGbnkGoB+pcHbwM7FvtLVK45zxQeHZuInf8RY9JhBxvz+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
	b=Bhjqmu5Up5OB92OvMF6sDKKUQe3vDJLhA/BfLRWDiyhyHhd32m5IqNrE2jhDTS+pRMre
	 QEJK8znqQkuOVxfEB2Z6osqXQ5is8DhYfAvjX7lNAEem+RhZQdVi6fc7RoOw6HgAk7aLA
	 ahX3/tAuTMAb1LLprMqPPFKHkuo3g0PMipgg0On9px1kBIM+LRdV21Avlk3y+YuTxi57A
	 /fVh26Fhm6D4YdZL77Dzs2rPJJSN979U+LJ3lhxXaA8MAGNMDb4pMTWznpmIFIKa0H2j0
	 l8T0BbLHIYen4idf9fUEwKsb5En3d+T4VKQbLpcfy6cLOWGsJMPy2qebrfR70whMsrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7gpjHQG;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF3B606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7gpjHQG
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso3017605b3a.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366257; x=1798971057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=o7gpjHQGFBVKCi1e/PUO0kcf9gwRABh8ouumYpUOEJ5g78EtmBKHVwPk36yCDdl0OU
         1yTTywK+MllaQ3ldIQkFP3d5dkwwjf7OgvF78zDUtyXEzYCLtWwnSc/PqLU3M3xmX3je
         VvBZ2Er/7ikkCQKQ+pfdbSRQ1PZ7tsFESmK51+3hV+/9TZiByw/u1VSA/9YdyVoH1sqx
         kDMes6XXhNfOJoVQe6hDBVXW5Td+uoL0LZzcfQqDQ6yCIpkPngFFoyefH08k9Z4oYOBn
         cpOBSXyp+D1Iwov2YGckjrSL+7PAOqQ70bE6DIEErtf3nqtl4rBrhgUglYaC8GZPoTQo
         fOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366257; x=1798971057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3IMUVZsOK0j5QjLEw1e4d5N565hldGO6/8wG5QsEvk=;
        b=Q3EorMrTZ2aw91ewXVMG8qU39I9H8YROSDfqMglobiV3NWC1+Ga20S76Eo2htm2ogf
         jT6Z1HHX3n9Vr6LDzbd1hvvd9bYAtPIB4pF9CV9fD3iKE6T4coR4bdjhNVMOoUWpqMBV
         SLhc8wiHcKmPHayViPJ0MD3O9x4jQfgfFZz40gp5VgUpo5WaXCS77YGfKqEm/z59cWPr
         S33e4XjMnlOnyb6IVjcxdrhb9rEIfTm7C/B+xi9e/+odpkmhETuzXgj/dFvP5/6hVFO4
         +P1BUAFcCGGUgLbSF5HcYTsTPqhpKcpPkHDBCSrYR3nYr2ZDajLbTK1KmA6TCD4L2XNq
         T9Nw==
X-Forwarded-Encrypted: i=1; AL+hErF7sW9VE85vOfqf2MfxVUi9gCdsmJFeM1FTc5udsrYD9ry1jLflntZBpb4pAI0TonR22G91Y30=@vger.kernel.org
X-Gm-Message-State: AB4q+uGffk46xO1eSbxjXyMGyMQGJutjVGqKRXBFrNsnv1sJvHz2DqTO
	aZ/nbS+cFHZwbrUhG8leII+Cw4AY3Bt2gVX7Fcn4rAeRk4BhkJR6HsVt
X-Gm-Gg: AZFdTZeVcGuozP1GB192A7d0AQtZm8DlznkoMJHy5SenjBPTBRohXGio+fEwlrshr5G
	boliekwgptwT7ES7cqECHzIUg9CsUIWCjbaZXzojals8IdYI7Q/pJVLwN34h3G5aRkTLP4BKEPY
	EepQV3bY85EFw18VqgfH/Mq0XRHE1+inrlhFJt1VFCPctScwbivak3T53cDmrxCA0RvKD3TspZU
	TF96ck4I8Gu+ZnE5tbKcvmCmiQn8WD3woGp7xfOkTu2/9u9f5ZESj/JH409x9O+eKt2YtSnnAnm
	XkZYCnE2Ck6Q0eVPieynjkytWh8eCdL6x9Cu7EOYxp+P+r7kS3fFjUgQlr4TvGICBwN9/kWlkBC
	Rlp5W2TFU9QBNkKhK+AH7gbFaoNxFwElNvSxJuWtkh6Ao6Aluh/DCtrTMMvcoktFNH6ufvffkhq
	UybxUQp5h0YVYnAZaDtT3CJPV7dUGSELxGNPXyDolxHnYNO6g1qbLfMXrdZ23eRUmGtqMQ/s4AN
	lOhxa2ufn2lLhvIU7CB+XgJCG91ksQe1e3Rv1vw8q9DOQ509L2Daj1SA0QNBXkBw082ZckYiyto
	NcjUFd5USSvI4GOgyt56nUasrVnKku6nS8N/VsqOD5IGZe5VikmG6E7yzxJCuicG
X-Received: by 2002:a17:90a:510:b0:3bb:ea0f:656e with SMTP id 98e67ed59e1d1-3bbea0f73a3mr7971050a91.39.1798366256569;
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm2773923a91.4.2026.12.27.02.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:10:56 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
Date: Sun, 27 Dec 2026 18:10:45 +0800
Message-ID: <20261227101045.1829312-1-r772577952@gmail.com>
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

When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
folio_flags() verify that callers did not pass a tail page by reading
the low bit of page->compound_info:

	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);

In struct page, compound_info shares the same union word with
folio->lru.next.  Memory reclaim and LRU helpers such as
lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
update folio->lru.next via list_del() and list_add().

Other threads holding a folio reference or lock may access folio flags
without holding lruvec->lru_lock.  They call const_folio_flags() or
folio_flags() and read page->compound_info without synchronization
against concurrent LRU list updates.

For every valid non-tail folio, bit 0 of that word stays clear.  This
race cannot trigger a false assertion or corrupt memory, but the
unmarked read causes many KCSAN data-race reports.

Annotate the page->compound_info reads in const_folio_flags() and
folio_flags() with data_race() to silence KCSAN reports caused by
list_del() or list_add().

Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const_folio_flags()")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes the issue
"KCSAN: data-race in lru_gen_del_folio / mapping_seek_hole_data",
which was found by our modified syzkaller.  The reproducer and kernel
console output are available at:
https://drive.google.com/drive/folders/15BJVHinsNifRrgti88DQRbzxOBBRlaXW?usp=sharing

 include/linux/page-flags.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e23..5a3e2bf256f2 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -342,7 +342,11 @@ static const unsigned long *const_folio_flags(const struct folio *folio,
 {
 	const struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/*
+	 * compound_info shares storage with folio->lru.next, which LRU paths
+	 * update concurrently. Bit 0 stays clear for all non-tail pages.
+	 */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }
@@ -351,7 +355,8 @@ static unsigned long *folio_flags(struct folio *folio, unsigned n)
 {
 	struct page *page = &folio->page;
 
-	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
+	/* See const_folio_flags() for why data_race() is safe here. */
+	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
 	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
 	return &page[n].flags.f;
 }

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0
