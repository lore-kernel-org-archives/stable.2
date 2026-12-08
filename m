Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750875;
	b=jQ+migPuGVKdp1xOLCuepiC4nfuH0QUFBeJAL2z0khS1ZdwYxZCxl73Jp2VrvBUgs8T4
	 HDWbNDNfIw+vx1lzqqlpk97zHDiOc/NSofoFz3cZ1diQQu87QKhUTZ2bjKyslaAhYGFcE
	 8irdgLAM1wtoOUwwO+sYHsPlnAr5pke6qGiALxcog1XJ6YXitBS6uEPcK8MiSNgK/x77E
	 5SPdqj2q/Vei3ndYVkvjF/IkZs173hjC0FZr8HhhbtGfr4rj2sT/+Z5q8DfQCObqPOFXU
	 VuhAr3b5OP9Q+NXsqHV904hHZ70J6Lb97C1KD99ZlzasHY5nghwpRlS7MP2xtzJEA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YDcLx3nL+2liMqY4h/qB8EXIB2JT5BTyTeXXmPENpUo=;
	b=Fx4XLSru88LPHaxd6e+cuHfNvGVcSMgEn10Dp1Zjjwc389Vz9g5xPjktmKo6m16KOR0K
	 IjfkJwzmgoZNXWj7PPzD0hZY5JcVZFNnnxZIUhNg1jRpKtbNhvP6CFAH6GFPg9msJl8FQ
	 LzGYibQfbJlQK4J77T9z+/EnSTHUuOlk7ce1De7BfF2rpkyyvPrKoj5odWWwzlet2n6XN
	 G6+afDR8bCAwXRKn87s9FXyxnwlkQ/ALS9DSzQwTUqCiiBreqiXAp7cbOCZP4YHbnN+iC
	 LRHjvm4lqFaEpcrZfbZActg+jEYRliDYYeh8StJLrmeg0n71ECPGHr91FGgD025beBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD71ML9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D91606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD71ML9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8B01F0092B;
	Tue,  8 Dec 2026 17:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750875;
	bh=YDcLx3nL+2liMqY4h/qB8EXIB2JT5BTyTeXXmPENpUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LD71ML9lA2WNML4ZfLCiqdBCV3j4qoVbncI+zrawEvgVXG62vNXy+8nKKOF9NtMLX
	 J80ZYavazX17MMCI1JmtekEHRgSbKJrl5L3pFo1joxEFPXf3gSe4aOGXlIaTPdmMMb
	 k0rEiBayBQmCYp/HZMoFX2Bj6Q561Exb74VgzEmMuo9cTsW81E6QA3kafH61gSUCLm
	 iyM/1L5Np29JIoOhvJgLZTyME1DinRWUfCI09+JCZernpwpamIunx7pyHNKvrRrx5Q
	 +bJHp17686kqi25br93OXNRVQLmzTOmAAL1anH6Ps50h+uqWQzeSh4Jt0yeY9aOlLT
	 S5OnPiMdFb9TA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/migrate_device: fix use-after-free of the anon rmap
Date: Tue,  8 Dec 2026 12:27:53 -0500
Message-ID: <20261208172729.3160655-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120743-valium-small-e8fe@gregkh>
References: <2026120743-valium-small-e8fe@gregkh>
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

From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>

[ Upstream commit 11990871862e699dd41f16a77cd5bcefe33883db ]

A munmap() of anonymous memory can result in a use-after-free of the
anonymous rmap if a concurrent device memory migration occurs and the
migration runs without the mmap_lock held.

This can occur for a long-term pin of device-coherent memory, or a driver
evicting its device memory by PFN.

Consider:

    eviction                        munmap()
    ========                        ========
    migrate_device_range()
      migrate_device_unmap()
        try_to_migrate()
                                    zap the migration entry
                                    unlink_anon_vmas()
                                      last VMA: free the anon_vma
    migrate_device_finalize()
      remove_migration_ptes()
        /* locks and walks the freed anon_vma */

If munmap() runs before try_to_migrate() instead, the folio is no longer
mapped and gets no migration entry. The walk still runs, and follows the
stale folio->mapping to the freed anon_vma.

Resolve this by pinning the anon rmap of each folio which possesses one in
migrate_device_range(), migrate_device_pfns() and
migrate_device_coherent_folio() before its PTEs are replaced, and
unpinning it once the walk is done.

A folio which is no longer mapped cannot be pinned and has no migration
entries to remove, so skip it rather than migrating it.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: e778406b40db ("mm/migrate_device.c: add migrate_device_range()")
Cc: stable@vger.kernel.org
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-9-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Moved anon_vma pinning from the shared PFN-locking helper into migrate_device_range() and migrate_device_coherent_page(), where pages are locked directly. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 711dd9412561f..b9abfcb71318e 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -162,6 +162,7 @@ static inline int migrate_misplaced_page(struct page *page,
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 1ec278a529b40..93c289d9c5b18 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -421,6 +421,8 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(folio));
 
 		src_pfns[i] = 0;
 		folio_unlock(folio);
@@ -849,6 +851,8 @@ void migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(src));
 		folio_unlock(src);
 		folio_put(src);
 
@@ -916,6 +920,16 @@ int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 		}
 
 		src_pfns[i] = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+		/* Keep the anon_vma alive until remove_migration_ptes(). */
+		if (PageAnon(page) && !PageKsm(page)) {
+			if (!folio_get_anon_vma(page_folio(page))) {
+				unlock_page(page);
+				put_page(page);
+				src_pfns[i] = 0;
+				continue;
+			}
+			src_pfns[i] |= MIGRATE_PFN_ANON_RMAP;
+		}
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -938,6 +952,14 @@ int migrate_device_coherent_page(struct page *page)
 
 	lock_page(page);
 	src_pfn = migrate_pfn(page_to_pfn(page)) | MIGRATE_PFN_MIGRATE;
+	if (PageAnon(page) && !PageKsm(page)) {
+		if (!folio_get_anon_vma(page_folio(page))) {
+			unlock_page(page);
+			put_page(page);
+			return -EBUSY;
+		}
+		src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0

