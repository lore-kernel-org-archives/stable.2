Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359149;
	b=0JO1dm1fc/LdLZ3nEkbs732q4NZDoyTMysVERODwSKyULc9JJ6I1nAgXD+ds0XhR42pj
	 VtyAv2i4X4pc9FSLnaE7RX4VK/xRVs8drEoAZGUWnak8U+4j/xbBy09X8t8y8/vdh92xH
	 Tc3mqNzMgdk5MS4Pef3/yZnKNU8fXg2Ksg+tmCxAMs0UIZN4+Ogy/+enFCOZpI/yYatqL
	 tmDwCPJ3Rp9zkVVl8jEEQ5GiER01beb4A3ex62FkoqyB7BiuKmBsvViPbYqbwZ7O1VDev
	 iIJtqRyXHPvjUWaZSjqOY7Lkyk1PoNUY1xA4w5NLjZVN6Ni3XOjpkIzsDcB3N82vK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=84qSSQmI/gdNe/BSt8EBC4I7AJubm21HL6YUc8n6gx0=;
	b=LHTh4stupm3OSbkU715XWcNSsE17ilLsJvwDe7HFoqC+q3DFRA06Qi6/fRBCo5avrkNX
	 W4oeK/HtzHpfzsCUxUBNBTxDTgZePjbPdn50mD69dPWgcrwuTnVAiFHlB4zmFb4VwOTvW
	 30chxI2IdzzciXP1Zl88D9O9aBJBfm2o/7PxK/CvlYYtL/+GlAYnZqeVJ+u+0XEg6v4HM
	 2rS0yG+RgXJK3Ex3F+WYHVl0Gc84VSEYPIK3L8tLZPz8nxV6PCMCSh82CpFNbN0iB7a4C
	 RJ68BzMy4g6ZHMaWsFXbCaFO+b2Z1wNWTqOvvWlo3gjvy3jomHBDRGYq/wR9kLkVHRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nauy+sGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E71B606A687
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nauy+sGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7E91F0092C;
	Fri,  4 Dec 2026 04:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359149;
	bh=84qSSQmI/gdNe/BSt8EBC4I7AJubm21HL6YUc8n6gx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nauy+sGZARfUoeq5gm+2BG87gGfTdlCf7G8e/bn4LOGMPRjxgcs8ZCapNRboWaffd
	 WmQstdKMAGrFxzRd6BnVefYkq9wO680NXPfTQ5cax2R4FyxvbX0YdLr1j4Er4PNOPL
	 wmDJdoo2NU5sQ34q3oFoS9uWgjIWmwZZWmRFNrMDhVeYkwC7wDU9EfpyoOrFI2hfsW
	 3dFudjZIe7HKuACoN3e3E7N6/SXmBfuaouxxtO7C1mauFFPU6NHtCeV1NwmX3aFcAn
	 Kp6+eWhB+Nt1zgEml7UefIftEhRS8YXFPQqs9/YUQnPDYQ3/1EeUNIYmpcHIuDsrMq
	 3SYnrPD5Sb0SQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Dave Hansen <dave.hansen@intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Alistair Popple <apopple@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] riscv/mm: fix hotplug page-table destructor handling
Date: Thu,  3 Dec 2026 23:39:04 -0500
Message-ID: <20261204043838.2615265-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204043838.2615265-1-sashal@kernel.org>
References: <2026120259-helium-feminize-79c5@gregkh>
 <20261204043838.2615265-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Muchun Song <muchun.song@linux.dev>

[ Upstream commit 352fca06aa692848a9b95f43740b4939f495ca4b ]

RISC-V uses the same memory-hotplug teardown code for linear-map and
vmemmap page tables. Late linear-map allocations run page-table
constructors, while vmemmap and early allocations may not.

free_pte_table() unconditionally calls pagetable_dtor(), corrupting
NR_PAGETABLE accounting for constructor-free tables. free_pmd_table()
avoids that for vmemmap using is_vmemmap, but mapping type is not a
reliable proxy for constructor state. In particular, it becomes invalid
once runtime vmemmap tables use the normal pgalloc helpers.

Introduce free_pgtable_page() to select free_reserved_page() for reserved
pages and pagetable_free() otherwise. The latter runs the destructor only
when PageTable() is set, handling both constructor-backed and
constructor-free tables.

Link: https://lore.kernel.org/20261023063428.3658761-3-songmuchun@bytedance.com
Fixes: c75a74f4ba19 ("riscv: mm: Add memory hotplugging support")
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Kevin Brodsky <kevin.brodsky@arm.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Björn Töpel <bjorn@rivosinc.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/mm/init.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 6e61e999a6973..0366783e7e7ea 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -1597,10 +1597,17 @@ struct execmem_info __init *execmem_arch_setup(void)
 #endif /* CONFIG_EXECMEM */
 
 #ifdef CONFIG_MEMORY_HOTPLUG
+static void __meminit free_pgtable_page(struct page *page)
+{
+	if (PageReserved(page))
+		free_reserved_page(page);
+	else
+		pagetable_free(page_ptdesc(page));
+}
+
 static void __meminit free_pte_table(pte_t *pte_start, pmd_t *pmd)
 {
 	struct page *page = pmd_page(*pmd);
-	struct ptdesc *ptdesc = page_ptdesc(page);
 	pte_t *pte;
 	int i;
 
@@ -1610,18 +1617,13 @@ static void __meminit free_pte_table(pte_t *pte_start, pmd_t *pmd)
 			return;
 	}
 
-	pagetable_dtor(ptdesc);
-	if (PageReserved(page))
-		free_reserved_page(page);
-	else
-		pagetable_free(ptdesc);
+	free_pgtable_page(page);
 	pmd_clear(pmd);
 }
 
-static void __meminit free_pmd_table(pmd_t *pmd_start, pud_t *pud, bool is_vmemmap)
+static void __meminit free_pmd_table(pmd_t *pmd_start, pud_t *pud)
 {
 	struct page *page = pud_page(*pud);
-	struct ptdesc *ptdesc = page_ptdesc(page);
 	pmd_t *pmd;
 	int i;
 
@@ -1631,12 +1633,7 @@ static void __meminit free_pmd_table(pmd_t *pmd_start, pud_t *pud, bool is_vmemm
 			return;
 	}
 
-	if (!is_vmemmap)
-		pagetable_dtor(ptdesc);
-	if (PageReserved(page))
-		free_reserved_page(page);
-	else
-		pagetable_free(ptdesc);
+	free_pgtable_page(page);
 	pud_clear(pud);
 }
 
@@ -1756,7 +1753,7 @@ static void __meminit remove_pud_mapping(pud_t *pud_base, unsigned long addr, un
 		remove_pmd_mapping(pmd_base, addr, next, is_vmemmap, altmap);
 
 		if (pgtable_l4_enabled())
-			free_pmd_table(pmd_base, pudp, is_vmemmap);
+			free_pmd_table(pmd_base, pudp);
 	}
 }
 
-- 
2.53.0

