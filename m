Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750369;
	b=2aeoQ+B8smcMqd5PpfNVOX3PQ+ip5uW6dKiF8XT147c7cmmauKCYQBTsgcTj41VUhsoD
	 ExJqinBoCQK/toftPZA3p2nn9rvzsoniy9gwa6UzYtl2ds5OmbgdumiDWjM2r1JBHNEZP
	 tTpKqr7cDmwXXg2xY/FKO+j0M58tl9w5FnIicjlnz7iOdqnWx/pS3eiUIpojOjxYVmn1C
	 R/NxOPMGiTSfEEzfOhM+MVFLTXg0O/VVqmZTG4AscTihkIMmGKzI+WrgG2DCBUb/PseYI
	 s9JxP0n4anoNzwAEB983pnP6GFnpGdaiTYS10c3gkWkaMBlxO82zJEOpeWf8f1ST7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=owiDn3QVidlR1nc4Td3jodMUivuxZ0zD6G6rRhYgafQ=;
	b=XCrqDeOw76OLvsGMn+CFLwGykvM68FAZneJj2vX1aNejoKc+7WISNiQyhZTokpzpgVxb
	 iOrbPZ3p+xcpK1sn6/H7HXOx3BK7k3PBQvOaolPg8lGIkdmIoMtL9aF/46P4zRhYkBGUM
	 vOfx/W8drRcWkAexEzJBSL3lyEw1XBApBuo0KnBQbcxQmNkEaZPLdMlk03AGCFljbqII2
	 LdRKhiV2bbuo7P8mrMyRUSwNtqLvfNGGk8YYT+8WEknFk3mzd4BIWLcKxv/pcdd38nJ3G
	 E8fwV0KtZbQ4vTcNMaEYs2vSlKUNzlwGODi86cPrLWSDN0uJbcWZxidnorw0EUf840g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Oq/dPGhF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619AD606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq/dPGhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA1B1F0092B;
	Tue,  8 Dec 2026 17:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750368;
	bh=owiDn3QVidlR1nc4Td3jodMUivuxZ0zD6G6rRhYgafQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oq/dPGhFeDt9NV9iV7be2NVhdffLKvKwQ/j8EBmYUJEb6vW+4fvw7bQWcPKu2NCiq
	 FCw2/RCLJFumhFnfE2ikoOkovGgSvNKxKgeWnEPfwmhg+spK8YgcfJxiF8P57io6JZ
	 UtCFt8c0RSx2vZd6tBwOxB4nuTdXjblOvgZAYmADsp6S9sKVMc6NM0meYMI2hbeClE
	 lU7guQIhy6Bzn4yfAV36OYFmvHi/VK4B8bJBol9aFsetHaBxB+l9cmmhfRJ57928OP
	 zRPlUYyt0ofbzfE1waAx8GgUFQJD7u3RynO+TUpOgbdAJ+QrDCizc5Hsa3AWb5muP7
	 NZH4GgIih7ApQ==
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
Subject: [PATCH 6.18.y] mm/migrate_device: fix use-after-free of the anon rmap
Date: Tue,  8 Dec 2026 12:19:26 -0500
Message-ID: <20261208171906.3112967-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120739-jawless-flagship-8349@gregkh>
References: <2026120739-jawless-flagship-8349@gregkh>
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
[ sashal: Omitted two unpin calls because the per-PFN loops lack early exits for compound folios that extend past the end of the range. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 37 ++++++++++++++++++++++++++++++++++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 4ce64a3e77f49..ce216856a3710 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -135,6 +135,7 @@ static inline int migrate_misplaced_folio(struct folio *folio, int node)
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 6ae954ec01108..7aced86e8a160 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -370,6 +370,27 @@ static bool migrate_vma_check_page(struct page *page, struct page *fault_page)
 	return true;
 }
 
+/*
+ * Pin the anonymous rmap if present to allow migration entries to be safely
+ * removed. Returns true if the pin succeeded or no pin is required, and false
+ * if the folio is no longer mapped.
+ */
+static bool pin_anon_rmap(struct folio *folio, unsigned long *src_pfn)
+{
+	if (!folio_test_anon(folio) || folio_test_ksm(folio))
+		return true;
+	if (!folio_get_anon_vma(folio)) /* Pin the anon rmap. */
+		return false;
+	*src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	return true;
+}
+
+static void unpin_anon_rmap(struct folio *folio, unsigned long src_pfn)
+{
+	if (src_pfn & MIGRATE_PFN_ANON_RMAP)
+		put_anon_vma(folio_anon_vma(folio)); /* Unpin the anon rmap. */
+}
+
 /*
  * Unmaps pages for migration. Returns number of source pfns marked as
  * migrating.
@@ -442,6 +463,7 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, 0);
+		unpin_anon_rmap(folio, src_pfns[i]);
 
 		src_pfns[i] = 0;
 		if (fault_folio != folio)
@@ -865,6 +887,7 @@ static void __migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, 0);
+		unpin_anon_rmap(src, src_pfns[i]);
 		if (fault_folio != src)
 			folio_unlock(src);
 		folio_put(src);
@@ -914,6 +937,7 @@ EXPORT_SYMBOL(migrate_vma_finalize);
 
 static unsigned long migrate_device_pfn_lock(unsigned long pfn)
 {
+	unsigned long src_pfn = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
 	struct folio *folio;
 
 	folio = folio_get_nontail_page(pfn_to_page(pfn));
@@ -925,7 +949,13 @@ static unsigned long migrate_device_pfn_lock(unsigned long pfn)
 		return 0;
 	}
 
-	return migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+	if (!pin_anon_rmap(folio, &src_pfn)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return 0;
+	}
+
+	return src_pfn;
 }
 
 /**
@@ -996,6 +1026,11 @@ int migrate_device_coherent_folio(struct folio *folio)
 
 	folio_lock(folio);
 	src_pfn = migrate_pfn(folio_pfn(folio)) | MIGRATE_PFN_MIGRATE;
+	if (!pin_anon_rmap(folio, &src_pfn)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return -EBUSY;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0

