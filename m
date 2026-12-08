Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750614;
	b=mdpm+EXJyzX5JzSGhfv4xeE1rpkURRowRUKa/mUKScbxzVhsCYlQcP0GMZzDuEhR+y2c
	 UZ70scTCbn5lV1kS4wlQTx8Y+yCQEfcreCB5ATQqEVZfqPEkTIKRJbzJWJ1aHSBfEU0LS
	 zI8G4GsXmwXQdTZfWJYcrHQho0c4bgpuC2IckxNWCTV4pfZKC9PFjqpviRrZTqIxR/Vcy
	 9ivJr+OsGF6uPA459n48s2K7p2+cdDTpmNAHs9oz+DDnXZ5FUdEJCExSHa6xs4CX/c3FR
	 XPaBhMlE8ovdO5G5RpBNiE3YhFB16kEXNK9EMK0QuGpJ1xGT+TOxWACndzN6iieIomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1Em/MUkf7SOoneEdP+lZJ5So+2PDR3xmsnCd6gGbfPk=;
	b=TOEPh/ShG3TLV9/voJOxR/cSbQFIB+y8X3mBo1C5AC7gzxhD6i5rk17t4PL1I/Dd6vEh
	 xKZETcfLJBM7zFOzBU4TLS8verEH+MMXtupY74R8T9/zwwlcVcEWIK9ag/7da0Ou45khH
	 RJ16n70uNpnelx7Hw/vMulmhWtTHuVW7F0GOgLMn4F8yvIDzmH078AAy0ZehA0aEKyNKQ
	 alImVJo6vNCJvjQuZHghv0bXOVxRSxD64mbcGXLDxmAKFgkJuGGUdgpUGlLe5/gdzbeqq
	 H453yaO5lr7teH2R7K116XxiJPVLnLdsnRnkA1P4OgEJsnkG+OLBl9OwIV3eI9Xe9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEzDVAAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476FE606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEzDVAAk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F631F00936;
	Tue,  8 Dec 2026 17:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750613;
	bh=1Em/MUkf7SOoneEdP+lZJ5So+2PDR3xmsnCd6gGbfPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OEzDVAAkYXDeb5esKJ/P2YlC1XtP95YB8l7UtiFqrLjW0Qt1m2Gl/POAiBJ3CNwlw
	 yi/6OUjULCTuJIoWW8YpcrOng6hyLac/NAw3/BUt1pf2xtuDBKhj0c1YfX7Ag5bzwa
	 NbY9UsJkOc6r/4fhAWNb+AymTyxps4DBZjDkbDy+6Q6PyytHDhoqgFXrWoqxx3Rc2C
	 GNwmXeaIei10OmW2YqhjqhKfxZFvVf3AiZGqzCA9oBwJXwFEpzuocR2h3j20g+peXE
	 AEhNTTZu8cE8QRBFZmkaGsmqKSuPDR1iWaKbpg8UNx7ulAv6mmrWp0wF+yrrDEnwN7
	 0s2w/8hU0KN6A==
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
Subject: [PATCH 6.12.y] mm/migrate_device: fix use-after-free of the anon rmap
Date: Tue,  8 Dec 2026 12:23:31 -0500
Message-ID: <20261208172310.3143936-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120742-clerk-dangle-1b77@gregkh>
References: <2026120742-clerk-dangle-1b77@gregkh>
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
[ sashal: Placed anon_vma pinning at the existing lock sites in migrate_device_range() and migrate_device_coherent_folio() because the PFN-lock helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 002e49b2ebd98..311c51e8ce2f7 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -169,6 +169,7 @@ static inline int migrate_misplaced_folio(struct folio *folio,
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d655f3c0f3e76..ab47aa593a8a3 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -426,6 +426,8 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, 0);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(folio));
 
 		src_pfns[i] = 0;
 		folio_unlock(folio);
@@ -850,6 +852,8 @@ void migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, 0);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(src));
 		folio_unlock(src);
 		folio_put(src);
 
@@ -918,6 +922,16 @@ int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 		}
 
 		src_pfns[i] = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+		/* Keep the anon rmap alive until migration entries are removed. */
+		if (folio_test_anon(folio) && !folio_test_ksm(folio)) {
+			if (!folio_get_anon_vma(folio)) {
+				src_pfns[i] = 0;
+				folio_unlock(folio);
+				folio_put(folio);
+				continue;
+			}
+			src_pfns[i] |= MIGRATE_PFN_ANON_RMAP;
+		}
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -940,6 +954,14 @@ int migrate_device_coherent_folio(struct folio *folio)
 
 	folio_lock(folio);
 	src_pfn = migrate_pfn(folio_pfn(folio)) | MIGRATE_PFN_MIGRATE;
+	if (folio_test_anon(folio) && !folio_test_ksm(folio)) {
+		if (!folio_get_anon_vma(folio)) {
+			folio_unlock(folio);
+			folio_put(folio);
+			return -EBUSY;
+		}
+		src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0

