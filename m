Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667894;
	b=1cORisRYh7fCQoN4PJsB6Xnawar+Uil83zbNq9HkL6fhSoYWA5Fkre/6bKe0EzLwEp98
	 2H6K469QRDgS2OSX3GY5TUvRIEgXzJZSN3YEOHcZz5ZSOqJLWfPp2svChtsVgTwkUMOOV
	 qFKQ++qSTanRRdFXXwOpJlNPfbjh39Lsx5NIK+kMqiNZtExNqGpL9AqNrgiMxdMDnQz5a
	 A9FRycI/9cnR4m2WUeF03vsZeSYPDsLCk/5C2SnHE9UkyRXUyqVUpq5mCwh4Use8Lh3KF
	 J3/kopt3W7Jejxi4msF6L6glERT8svC0LtQc39+OIeLXqosf9qgqRs0bJmr9hha+NLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667894;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kYXt5ael6U1Vse9Uvdts8Ij+RhE/xzqUvlhTtpM/7j0=;
	b=VR7+Jxyz7NHcIknizUuZluxNH55bhWGs9ufxYJ+v/fjvIUX41BTBAR+E/WOgYyBAdB2h
	 8OcK+Up3INKm0p4VoKg4di+ZhogKZZiXUMEs6p0atp4UHa/EafSwnmGvmZ4rWp21Zny1q
	 FHLZHfJSMIccrQPWObUwSU79aTEurGq+GIq/7NKT/zndFalgIrmPjFaO+V9f5Zm3bA2D8
	 c6gAEGBB4RLfqCxSizAw+uzzTnDunNjZDTNQY0mfBl4nrFhGAKzO/xHyVlDyXPOvhcuFB
	 hMnVFWZKr2X/KLa0T3PZAJoX0/axRJzV1V3cfTNtKjuELhBb7O5WdbVL8oQhXKcYtEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co5deZhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F9E606A686;
	Mon,  7 Dec 2026 18:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co5deZhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659EF1F00A07;
	Mon,  7 Dec 2026 18:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667894;
	bh=kYXt5ael6U1Vse9Uvdts8Ij+RhE/xzqUvlhTtpM/7j0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Co5deZhT9S4wgz55jsJX4+2lnsqAR5DZdQ1O6IJEV1jEaoZOlZgjGiRdYRjHna0jY
	 zuxhtzqeeMGlrYHy5lPNZsPkVbwtaVdFbfyoN15Fjh8N5vAcnobHQ440pcvgoVkC5G
	 KYJ9GwWsR5H4hXt8vE8dAkHhLbxIJkQOgc0LrKLWxg8jR35ioF0hBbuDuftjM1DuyT
	 DwU86abUvJkkbdkrxKOujQOkiRvldYQm0evCE5UNCtjKps+JGULwTziLSiqzm38OT7
	 QBVW4QS+FVBQky7N+zNT9olX6tOyH1er8J+swqwX7hwKAe4DF88xHxvEuPXxtyeDAc
	 z4GivuBjJ8W4g==
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfauth.ams.internal (Postfix) with ESMTP id 28D9C1980050;
	Mon,  7 Dec 2026 13:24:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 13:24:50 -0500
X-ME-Sender: <xms:8PkWa8whcrFiW805tps_4eGjaZi2ImpQz7KASouTGa8yqJh8L-N-4Q>
    <xme:8PkWa3VCYegPP7lvJCgZzYQCaBQ5quJpworlx6POpXSsU2pGIr9_920IiON0X8arX
    d_x8Ipx9vEVRwZH-mg9ZFwKZv6_9xl4tH8f3MUxiCnUqNx35oi3Fw>
X-ME-Received: <xmr:8PkWa2CLxBYsaNrXhESU5iJrWgH1BXuiomkc0OLG4JtPGHynrejw2jyVago>
X-ME-Proxy-Cause: dmFkZTGHLteeIfMdQaOEoRs1djUYLTc5Wiw4rifZlpmbfK9/fzuD57n9HaglYHqkxM/c8v
    BE97eU7pXO6hUs04m1ho2X2OcpxfsR6T3ntnscoe2V3JOCp/7g5NPQXGUXO65QOb6sp6An
    4gPY+kqiuFZpy1VHPL6/gITGTAXYf8x0xe/kHxFCfKU2JR9DsUFpErQEMa70078WUEJq0e
    85Ng++L103Dhxy15Ps89B3GewD0iYLxP7qljZnekSsfxY9vW9YfIYSFonxc4CWf3P5lXBW
    zKypAcSpcE4ddrQCX/prMZ01C5i0ung7dXIN09Bkd6iAcvMQaEI8bn7Np90LeSWCufEQkJ
    WcVBwPL7ghHdzth/02R70GcP9Z0gIAIbBR7DyOcFP8IFG/XGLlAbV9HWDRd8cUNHxfk29o
    R6hGky+CesqIuAsMmFULLjQBlCyDir/ZXe1xzwpmPr8MsIo4Fhs98PxbwI1wtTUcyDyy0m
    VeLcr/XHuA6M9gErJ0n8mdF9XQ3SsYPsoe66b4S7tLntYDm4AGejURhk93mbVZOLReNf1L
    HyjByXW8zj7n7bUEKmx/AKM4q2DdGIRP7CkDMDgPSyLn89zfFuoaM/M3/jlL2atlMIzDAP
    RxE0N6q7663Vdhld+8/GAA5DUsqYr8yIHwT7S/nRi05fL0qquEjOf4PP6wiA
X-ME-Proxy: <xmx:8PkWaw5Mds3ztNRDTCo07PrPVbPoID98vflhHYOp7SHgSBEb5i7T8A>
    <xmx:8PkWa6sDVYMP2rUAOa4B2o20AqvNuapTnkvuSQjpJbCY-Q858eB-vg>
    <xmx:8PkWawzj85Xl3yWt28n-e7XsnwuB4Ogsbgmzsw5ptp6AL8QYAnK2CQ>
    <xmx:8PkWa6Z4E0mVEfYsYpGZOylOT8Pi9A9vY-quaTChv0JLPDqUtTqssg>
    <xmx:8PkWa34qc3MdmVsSWVrAFGHVLRVJ7UgwkmhlzmtSMeNAIvuuiCYGBSfR>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:47 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>
Subject: [PATCH 1/4] mm: page_alloc: do not capture HIGHATOMIC pages
Date: Mon,  7 Dec 2026 10:24:36 -0800
Message-ID: <20261207182441.2810512-2-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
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

From: Qi Wu <shijing.wuqi@linux.alibaba.com>

compaction_capture() filters CMA and isolated pages but not
MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
nr_free_highatomic watermark accounting: a plain blocking allocation
can consume a page reserved for atomic allocations. HIGHATOMIC pages
reach the hook through PCP drains, which re-read the pageblock type
before calling __free_one_page().

The gap has existed since capture was introduced; commit 7e8756d7ad22
("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
widened it by sending non-movable order-0 allocations through direct
compaction when defrag_mode is enabled.

Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
and the allocation falls back to get_page_from_freelist(), where the
reserve checks apply.

Found and drafted with AI assistance (Qoder). Reproduced on 7.3.7 with
defrag_mode: order-0 GFP_KERNEL allocations in direct compaction captured
18 HIGHATOMIC pages, freed from a hardirq timer, in 300 seconds. None are
captured with HIGHATOMIC refused.

Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
Cc: stable@vger.kernel.org
Reviewed-by: Dev Jain <dev.jain@arm.com>
Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
[kas: replace "build-tested only" with Qi's reproduction]
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 02ea9361dd6d..0d637b993df0 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	    is_migrate_isolate(migratetype))
 		return false;
 
+	/* HIGHATOMIC pages are reserved for atomic allocations. */
+	if (migratetype == MIGRATE_HIGHATOMIC)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.
-- 
2.54.0

