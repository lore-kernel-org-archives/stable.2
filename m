Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266555;
	b=WyzfL0YYlz1ZPQPAo+KEMqJQKD0B98aCRB6RrJd+zyTXW5Y+TBbZoqtcErrrHVaYYf8B
	 1jRSbvqgqcgoQmG2GIj3hUu+6om+MjOaq5DDfg5VfQDWtJ1wOUsqB2YBOZbDgRfWwSNFv
	 Xu0tni52KKMl1KviTvOWePf28y02OGV5Vv0Q/Ilrz/apXuYD1wMulEklvM/QB9O6m0XLd
	 DaLyjp4PjM11YblHUE+AwpBvG6Bpdrk2Gt1aqPVd1RlekdnXp64Bb9UQyghcjiPOL7pOy
	 CnXWut1EIVwjXnxZptzBWMDPPIOJeY2OkxN5pCV2sY3yyI+nFCePn71ofU7TMsp28rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266555;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ajeXWyCVjoziwpcFb+7SU5Dyljk9Ww+IXVBvdKdopU=;
	b=Xd8ZvW/4YxWfLYyrHJcwnan6LyoYWiySfjf4mq3CCYHYe/IYZUH/pXj8o62M22wVyCgG
	 2xKWMeXxk1K5hTfTJjoqEQImqYSWsSo30fOhsX/6uiZHnHADqRJyk3qJ+RDVeDoT5JtHp
	 cDgkS1FbOqZXdTYREKblZMSM5lEWDdD9KYwKY/Yich7VxT+X2SY/WY6tkUiTqXeMzVjZZ
	 pQrASkbFDMnZILby5WOjFiSqdgEsoh7TBDLn8ugDVR1AH4waKXX01Igl7YtV6yoWLXzMJ
	 foWZssee2XBt1opbCkbsJVMBfnQv8YDmgdqaNiOvnzKhtH82UD6K+609bkpB+yIDJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNTE1Lg6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0006060A2609;
	Mon, 14 Dec 2026 16:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0006060A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNTE1Lg6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCCDE1764;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F2AD53F628;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266554; bh=Hln7CKD/j7+Qy42hW9okXOtDKtnGAykib4Jw82/34u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WNTE1Lg6YLvKGdVJ7DDhhLoB1xWALNYhs3E9gdEtuqerh+iJGzu38sACb3nZAs6b2
	 Si8uity84hRbzZS9gumeXJ6kghmxyFDXiUqeHDblfNPn/TN7Y6+PCkflmgnHL+koaq
	 Bomzms74sTuA1KtAqGm5Hf6IQFuEK0+sOvpk5Thk=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 08/14] arm64: enable TLB flush synchronization for break-before-make
Date: Mon, 14 Dec 2026 16:41:48 +0000
Message-ID: <20261214164156.176202-9-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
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

A PTL serializes updates to a PTE (or PMD/PUD/...), but an mmu_gather
can drop that lock after clearing the entry and before completing the
TLB invalidation. A racing operation that sets a present entry pointing
to different physical memory can leave translations for the old and new
mappings visible together, violating the architecture's
break-before-make (BBM) requirements. (see R_WHZWS, Arm ARM DDI 0487
M.c, D8.17.1).

Select ARCH_NEEDS_TLB_FLUSH_FOR_BBM to request the core-mm checks for
pending flushes in paths that can install present PTEs in a way that
races with mmu_gather TLB invalidations.

For stable backports, apply the preceding MM fixes for all affected
paths present in the target tree before enabling
ARCH_NEEDS_TLB_FLUSH_FOR_BBM on arm64.

Fixes: 58d0ba578bc3 ("arm64: TLB maintenance functionality")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index dc4292f29a7f..b025fed8abab 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -63,6 +63,7 @@ config ARM64
 	select ARCH_HAVE_TRACE_MMIO_ACCESS
 	select ARCH_KEEP_MEMBLOCK
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
+	select ARCH_NEEDS_TLB_FLUSH_FOR_BBM
 	select ARCH_USE_CMPXCHG_LOCKREF
 	select ARCH_USE_GNU_PROPERTY
 	select ARCH_USE_MEMTEST
-- 
2.43.0

