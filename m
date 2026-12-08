Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753550;
	b=3MCopfwRuxJEpl8nfSZxDj1aXkSQ76Lnrc0sII4AdbXHV4mkIQjjeGbpuWuMESQWOj49
	 iOkNWbzoVk/VdJGv59TpKcB/BRFnRKKU6sFz85tDazqNF26Anfrv7EH2VsyE+Pb7dWd8G
	 aDbtXJRwLQdFwwH8rE0kmJOjqoPW2BYmlrw+4qUBMBMDCe8cpizkLelZ6RLC+tzs4C5Lg
	 /ung1qdPhMqJBl7XIDAK5UxhjL6otT1Y9H3hOh47eosXIxdH+PjfVw6enbUnXqx0mz3Wh
	 DEy27XsffHIYK5FiT4PMYSpe37mPBAWGP/HwXgzwdOnFKBYXFhQ+7/1AQwsJTbOeGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753550;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=wNCUuPfks5CZI4t46T9jybDCzvYAQGO495LdBTrYMc8=;
	b=tqOQKwv/bpKRRmP/9x9e3FYP/dVTAX/HxJ/kEi9YVWMH4wM76W7lxxm2U+Qka4G1toT6
	 BC7qq4eUvBzxXp1j3dyIOQKFy2nzJ1kBFkUmhXBd8VRdunUwzxzYVrfQpbOcjS6rvvxcQ
	 mhCoZURzD3fK913uPuaW81aMeMB3p7zITZPnXzw3MRARGBf9mACSVGxEZB84iPkxm6mK5
	 Bndoujmn1hFI5XTpgU6fymHeQTyOXKFoPUVDrUTN+raQTvqPI7EreR4fJJT4Uw4VRcfsR
	 vOAFGl3XxxAZevg3QVj3iQjJOPLEp9in4SE47ALSj9s+SqM4NuWEiJyf+LEMZwBODCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUcqq+Jj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E63A606A334;
	Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUcqq+Jj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E7B1F00A06;
	Tue,  8 Dec 2026 18:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753550;
	bh=wNCUuPfks5CZI4t46T9jybDCzvYAQGO495LdBTrYMc8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XUcqq+JjtvmPJ9WxUfzgq9SFUkFTnBS1PhjNIgqeRcD2fHzFvsNfpc/cp6YwuWNff
	 eTwbmMal/Ze2nzcZRpsnvExgsNnlugJrx22YlHadbdVwaf6nqpd5jaoW2/VbNHoPjm
	 DEvG4Ut8KU598ZUOjPCCSF2tYnyQ5IbeG2zWarUlOFBphyVvB83QolehDof/PNMpdt
	 97wkKnlL4bM6oEruJgHESdmKMlUrpB4tJZ5oDvFqzw9Oh7Qk7iC28rSNxEsmq4HwtN
	 F3XpPXZYEiaFqmRO06B1oPOCLsL4vwW9ARn2E90pavkzdxtcpLRWgOfQZ/IkPDr1Mo
	 +NV9xVXobx00w==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:03 +0100
Subject: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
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
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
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

With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
vm.movable_gigantic_pages sysctl enabled,
alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
PF_MEMALLOC_PIN during zone selection when faulting in a gigantic HugeTLB
mapping under FOLL_LONGTERM.

This can lead to allocation from ZONE_MOVABLE and later fail
folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
but alloc_migrate_hugetlb_folio() does not support gigantic hstates, so
the pin can fail with -ENOMEM, even if contiguous pinnable memory is
available in ZONE_NORMAL.

Fix this by applying current_gfp_context() before gfp_zone().

Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages sysctl")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
Cc: <stable@vger.kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 79c236636ca7..b4db0bf7792e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7566,11 +7566,11 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 	struct zoneref *z;
 	bool skip_hugetlb = true;
 	bool skipped_hugetlb = false;
+	enum zone_type highest_zoneidx = gfp_zone(current_gfp_context(gfp_mask));
 
 retry:
 	zonelist = node_zonelist(nid, gfp_mask);
-	for_each_zone_zonelist_nodemask(zone, z, zonelist,
-					gfp_zone(gfp_mask), nodemask) {
+	for_each_zone_zonelist_nodemask(zone, z, zonelist, highest_zoneidx, nodemask) {
 		spin_lock_irqsave(&zone->lock, flags);
 
 		pfn = ALIGN(zone->zone_start_pfn, nr_pages);

-- 
2.56.1

