Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219267;
	b=DtQedHynuJ0L3YTvC0od58x1IRqpSiKmKRL9VcAcoHxytgKaVSul7/ziQXtMqUsjmFoT
	 Nm8Z0IIsUKY05dRLcFeDSsL1bbZfLI3/8ywufLCMBc6t77v41ZzQIID9aTF8L/671i1EK
	 Hjn+u/nHDY+oVAXFU+IJEBjS4fCVR+1dNzEf2hJ0s1ldsKC2ts6AxFL1FztK42sj1tufx
	 2gDuUEVgncf9mz2pSdzzGFtC+hESGbNultnd5hEnJ8OdTNy4gljwcF+U1mwEPTBSozPfg
	 +EsvvtZMtmwxlt1nhqQD5jf3gXgTh+0FYNkh4xIXEew1ZiqunHaeumTqwrDOl5D2yaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=95VIbZHyLuwANTgBguKt2axDyRHmGau28YR2WFurTgM=;
	b=oBKqCGY72bN+A0jwZ5+Y0Y8LhhTHkj10/28BBR5ORE1v2y+IQiIgR2WsnPLJ/C/tBUeZ
	 nhrak3KgoNlpy2g8BLMxqf1jBvUTSpbRYUnF8HulsujnD2HB/SOvXtxkg0SHuakCXmBjI
	 xA6uehgH2yxclRFw4HPEwi7LZqFs1dfN4djcIpiXTTIMyELobeZuqMhrzu85A8tkeCvoL
	 z5NcEA77OehYcDzW32gxaPZu1I+CosymFa6Vhb6Fd/j6waTerquwlyJ3oRf7EFoGa3ZOM
	 gdnptKOPCnkf2NqMjOCtbhmuAO6R7O6V9fZF9AMZdtB/D63SVYiiFv1AHZKzSvH1aiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiWRyFOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24603606A322;
	Wed,  2 Dec 2026 13:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiWRyFOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4981F000C1;
	Wed,  2 Dec 2026 13:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219267;
	bh=95VIbZHyLuwANTgBguKt2axDyRHmGau28YR2WFurTgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiWRyFOnSTcfdQ1L00JP5Tn0J4P2sWhNSFRZaAH9lINypD3Z7m9my6utrmdxIoJHc
	 l/qA5Su0Ksr0JuYxJbOP8RMDVpJkI/vqVkp6ZQob5Y0nmeXQ+aTLuGC1dcPU4djCYR
	 MSNdsDcQ1mSOdLKlWkt4/d8Xmx+yULbpeDbLncEs4wWP6p+RX2olVQ9RFgLXEpEsH1
	 R4+d7j0yARHGN+G9T8a55A4uKyavq7eIRgvZkReh+amCLZU4yKejic0cZDSATPF2Yd
	 VvAB0zbhluD6tNqKuOq6zelF1z2H7NztAegUgrsnzs0TbFh7fR+IMDqbdCBwdzNL3J
	 tE725pCL7WvMw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	Zhang Peng <zippermonkey@icloud.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Mel Gorman <mgorman@suse.de>,
	Sasha Levin <sasha.levin@oracle.com>,
	Ingo Molnar <mingo@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	Hugh Dickins <hughd@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: fixes for stale TLB entries due to delayed/batched TLB flushes
Date: Wed,  2 Dec 2026 14:47:30 +0100
Message-ID: <179621924204.4848.13404106535733158639.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Tue, 01 Dec 2026 17:25:04 +0100, David Hildenbrand (Arm) wrote:
> These are the two remaining fixes from v1, whereby we fix two stale TLB
> issues with TTU_BATCH_FLUSH during reclaim.
> 
> Patch #1: Don't defer TLB flushes when unmapping lazyfree folios. Handles
>           mapping a new anon folio after reclaim discarded a lazyfree folio
>           (do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY,
>           UFFDIO_MOVE).
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: for-next-fixes

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/2] mm/rmap: don't defer TLB flushes when unmapping lazyfree folios
      https://git.kernel.org/mm/core/c/1bde274f
[2/2] mm/vmscan: unlock unmapped folios only after the deferred TLB flush
      https://git.kernel.org/mm/core/c/aa304dfe

-- 
Cheers,

David
