Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674598;
	b=xLpejbm9rWNYhJY5FoKGFhL1PhxK7pp6xop9TM/1Z7SH0WJUJ/LJkDM+liPUkppaD9NG
	 /DAGaT7YRH1n8EY4MU69oW6k2Yu3VBXdSLX40M8NltftmdaVdVPSqzmmcr8mw6ILj+EZM
	 rZjmQ3KFiJozrTdAwQtmp4sBFTmeJVa2mGCBPIiQnEi4Ixi0EQqptB3yrErsKq2/2vJlD
	 qDumJ6oHAUWqa3WbVsl51OrZj1oKlNQKQrtb+3xQCHtdN/1O3estkP9ZJE/Q7cLpJkk+5
	 Tlmkc68qf/l5kzLY9W1w8uBNPUp9sHiYnBfgZu6E2IjL2m7XVguXUAPG6KhusylTWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674598;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O1XbmnvQ6fIOOtkDnKER8iFpLv6bFkg0sE5/fwANhtw=;
	b=a0XyNy9X0ZrMosIrt1ORmYC13ciWE/OwsdJTbl0805RkKD9QHPl7YVdiR24i+zC5ov+C
	 TRRLeaPxLHHJ3kw1T+Us1FBdmrgtpwZK43iSd9EBd46TcwJtgmEkDMxMB533A3zq7EK+k
	 HwjXd4t6Mtjb2NstXK5AKkwuEiKbhddlTKqdeSOWK8Z0AsYs5Z+N/EaMB++/bKIH9Z3K9
	 c08QOTKsS6lNTBsYhQwdIR6nRRPCNyoHF2ZqAwyC83WmDQ3tVIgN7HmR6royfS/nCakO7
	 yFoaTHMsxID53NtcMEkYBypIrE5GeEYhcdcXqW7+ejmC9FMdUtDClfq2BRGp5bNDWyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ7xH7ZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80A3606A31C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 20:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ7xH7ZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DD61F00936;
	Mon,  7 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674598;
	bh=O1XbmnvQ6fIOOtkDnKER8iFpLv6bFkg0sE5/fwANhtw=;
	h=From:Date:Subject:To:Cc;
	b=gQ7xH7ZF01yNJgusfhqD78cH/gMeRd8FV5uAqhSGSVeT1fnb/qD9pbPAoGCXR5LS5
	 M69iSV842fpIaz8pZa18IyZxlkq73BJST3KKK43QpON+Bv67AoVNTDT7E9uR0gznMe
	 VX+5LYCHW3nA5koJxWVy4Qeyda9Xk6rUMUyIFqxGdwEMH018RdBH5U7ZhLnS+YgVkw
	 ceyf2f9s2Lqn8gH4m4FcjYG+vFDkwDpWAPR+D0+dOv8cKk/J2Z1u4jQGdy3nr7YuDk
	 El0rZwqgNYwM8/ahRdpvleyZCK9VPVtuFCEtdNUTK/jcdXoJCglioutC8za2Eyci8g
	 MyxVOxj/S0t5Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:16:27 +0000
Subject: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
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
Message-Id: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoK2yuVxE/ahc1sFZJwAnFu
 w/2DvAaGquwYYSGyqeY7BUj+A4wb6muTPLGCBhcePjgnrTIRUVq3pXpk3Rlsq1wIfumg/o8zP1
 rmJN3GTvAQ3mR69+P033/ANVg6uhuAAAA
X-Change-ID: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, ljs@kernel.org, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4490; i=ljs@kernel.org;
 h=from:subject:message-id; bh=z6vLvMyHIDBUk2O8gXyXF0EVWWkLTdfhHLJWZFP5DR4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFRZSZb9zL/n7707J1LJnTuG5fNZ0Sb1zju9xLpqdWc
 f3J1f/sO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjARm3xGhkPcX8y3mfpmXfzK
 v5/VvFSKa3WW2W2n9tSdP3hVFHjFVzMyzJg698OkXwe17LYcFTtqln4hYZFAdi+P0m/uphuWH7M
 esgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

A swapped out large shmem folio is stored in the page cache as a single
multi-index entry, which however contains the swap entry of its first page
only.

mincore_page() as a result incorrectly looks up this entry for every page
in the folio's range and checks the swap cache for the first entry only,
thus misreporting residency.

This is an issue as the swap cache may contain only some of the folio's
pages if it is partially swapped in.

For instance, madvise(..., MADV_WILLNEED) could read in only the first page
of a folio, after which mincore() reports the entire range as resident.

Fix this by introducing shmem_swap_entry() and using it in mincore_page().

This function looks up the entry and its order under the i_pages lock and
offsets the swap entry to that of the page at the specified index.

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/shmem_fs.h |  1 +
 mm/mincore.c             |  5 ++++-
 mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..fecdc466a614 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
 #endif
 extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 						pgoff_t start, pgoff_t end);
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
 
 /* Flag allocation requirements to shmem_get_folio */
 enum sgp_type {
diff --git a/mm/mincore.c b/mm/mincore.c
index 0fe50f8a7e62..1e4e8ab3bc57 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
 		return 0;
 
 	if (xa_is_value(folio)) {
+		softleaf_t entry;
+
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(radix_to_swp_entry(folio), true);
+		entry = shmem_swap_entry(mapping, index);
+		return mincore_swap(entry, true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);
diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..cf2ac194df49 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
 	return nr_pages;
 }
 
+/* Get raw softleaf entry at specified index, and the order of the entry. */
+static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
+		pgoff_t index, int *order)
+{
+	softleaf_t softleaf = softleaf_mk_none();
+	XA_STATE(xas, &mapping->i_pages, index);
+	void *entry;
+
+	*order = 0;
+
+	xas_lock_irq(&xas);
+	entry = xas_load(&xas);
+	if (xa_is_value(entry)) {
+		softleaf = radix_to_swp_entry(entry);
+		*order = xas_get_order(&xas);
+	}
+	xas_unlock_irq(&xas);
+
+	return softleaf;
+}
+
+/**
+ * shmem_swap_entry() - Look up the softleaf entry backing a page of a
+ * swapped out shmem mapping.
+ * @mapping: The shmem mapping.
+ * @index: The page offset within @mapping.
+ *
+ * Large swapped-out folios comprise single entries in the mapping spanning the
+ * folio's range, so account for this by offsetting into the entry as necessary.
+ *
+ * Return: The swap entry of the page at @index, a swapin-error marker if one is
+ * present there, or an empty entry if it is not swapped out.
+ */
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
+{
+	int order;
+	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
+	const unsigned long nr_pages = 1UL << order;
+	pgoff_t offset;
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	/* The entry is that of the first page in the range, so offset it. */
+	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
+	return swp_entry(swp_type(entry), offset);
+}
+
 /*
  * Determine (in bytes) how many of the shmem object's pages mapped by the
  * given offsets are swapped out.

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-fix-mincore-large-shmem-swap-3c8b398ba10c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

