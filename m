Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753537;
	b=MnF05/nOWtHdfFKkuRhlpeLvy0XjBMYujUlHOhPKU8OtcCjt7uXrk2MoBMwVpxMTY+Vf
	 v5PBcRvvOLThpq9EaG2KWZbP2frebcHQ2UNnLwoY+8Wm2e5SBuzpmXFjMJDIkUzPZ8Kmr
	 slD0xWMWQDPNiSEobZ1HCmLYdCHJKnkE/5esCTa26Y11dSC51DwMogzF1TcxmDlFZ4LE3
	 1w076AaXO/K5N52VT0e97eYd7fzCJysUuSm8OeE1bvdDayUlgFlETASHavzVenhxrbyvk
	 ID1EDMJo6gOLpwjBL5bDYLBt1WYvQz2BCIkjwIbGwyD5Zzxf72/x1mYYvI0sG9kRwUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753537;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=OJMQt+oA8L2THGnCU4xz9+Sz0ckXXjyn8hcWczBSPfA=;
	b=p/gemN0pLvNUkawChHIi9s6ykA2485rGzdtes/o+ovcAu+Bf9bPoYfrB0CwGNYf1hGni
	 2eiqZ4LXel5MCEz4scKer0QLJkBi9SKb3wcfSkfSwDuqp4LLNibz4BCbjOdscjKbeb325
	 UNjxUFBLjtuc+JFf1DS/sxzeHrJYvt49MCM5MWo6r3+VrhP60eI5U+sDiTaeNYnP3wM02
	 ehYs6O0ymSSpGvFvPRYJ8zuzzjjErhrvdL66HDGptoTVJTxssr8LYDsnYda6BCAgB4SVc
	 22gSgOQOGICQTx/mZxdzIy1n9+OF+ai+novbP8cOmph/+K3XpYmMsP/pdwQprYB/owQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3l1EPvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A710606A31D;
	Tue,  8 Dec 2026 18:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3l1EPvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842961F0092B;
	Tue,  8 Dec 2026 18:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753537;
	bh=OJMQt+oA8L2THGnCU4xz9+Sz0ckXXjyn8hcWczBSPfA=;
	h=From:Subject:Date:To:Cc;
	b=k3l1EPvPIXgbDx88Qc/30PrdWlHDKIhKr+zts/VAKH2C6QChtTzSn5Y0ec7g0FIWd
	 wLupnnPQQ5KoQdtjag1De3p5bXFmvK2lWRa9VG0c4BBckm8BYoFgtd3bHluWC+5wOd
	 0jQxZ4tUrr89Ma+WJM6fB6u0RYrJuEP2sHkVfdt/sCvcQFby82AccGP8eF9dLRTlFQ
	 zUPQLaObc+PylWTCkkHHnnfrSKikq6aJfkia0ak/seOnjBg+zFYupGfTjRrH6S8ao8
	 KiLTy53DzPysOAL/H2GsST08kHXhKzUyXLgIbLRkdVFHMsO9ITlPPh/4+z8QgscOyV
	 ZIjlDoYwogOvA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH 0/4] page allocator sashiko fixes
Date: Tue, 08 Dec 2026 19:12:00 +0100
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAHFIGGsC/yXMUQrCMBCE4auUfXahTbERryIiazJtV0tTsipC6
 d2N+vgx/LOSISuMjtVKGS81TXNBs6sojDIPYI3F5GrXNa4+8CIDLjJNKbCJjXpP3OsbxtJ6eN+
 1sd9HKvmS8RtKfTr/bc/rDeHx/aNt+wDGnStdfAAAAA==
X-Change-ID: 20261208-page_alloc-sashiko-fixes-a37e7763df5d
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

This fixes a bunch of sashiko-flagged bugs. The first one is actually
not a real bug, but worth doing anyway.

The last is a RFC because hugetlb (and longerm pins) isn't my expertise.
The changelog mostly paraphrases claude output and while it looks
plausible to me, I can be missing some basic knowledge like "yeah we
don't pin gigantic hugetlbfs folios anyway because xyz".

I'm including it in the series because it relies on the previous fix.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Vlastimil Babka (SUSE) (4):
      mm, page_alloc: use ac.highest_zoneidx in bulk alloc watermark check
      mm, page_alloc: honour defrag_mode in the bulk allocation
      mm, page_alloc: honour PF_MEMALLOC_PIN in alloc_contig_frozen_pages()
      [RFC] mm, hugetlb: prevent allocating hugetlb_cma folio when pinning

 mm/hugetlb.c    |  9 ++++++---
 mm/page_alloc.c | 11 ++++++-----
 2 files changed, 12 insertions(+), 8 deletions(-)
---
base-commit: 3806131a4d9532557d7c57c8e5368967f07bbf22
change-id: 20261208-page_alloc-sashiko-fixes-a37e7763df5d

