Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743127;
	b=fOHCIsHXxD5GjHw8T/JSUPHFSUpKl5VqM1PjngXV5BYlXj/O1rDwLjnfiij1CzOywR1A
	 WiYXrvVeEqiAX6DUFzVlyC2xRidXJMuYJDm2daqf4BPoHPOw8t6dHEjZcW1Ls61emeL34
	 nzf49zmKhRAiUlHZRGsPSGJNSEfguEWzKNzRUcPDfManlZu7ckySMJFAQM/1Mh670rQ0F
	 K6wTmWnqK/nd+qkQvsaCtnhro0VxG5TOQ4bonOreDiBV8IfwBvU+SBxG8jhwj5XomsppV
	 mFdxaoOEKxmomfH3viooSsYVCc1BjUGSf3hyzzjhgrxgPpyIOkiLyrkk7BMet+ioIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743127;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vu64disdCwFhp6pCYm2T0A6AJ+DX/7IPxBlHfe8Xg88=;
	b=2Ujcvy7NWq3nzM0e2vwdNtBEz3gydf9ky/TqQxODDbc0QdSq8KOzEJxx//xlB0qKBxfO
	 D9qmt5waUPclP6Xu6iHcK5He5tzuNAbLExt57Z1xllUEbyoT/zJoH21AXY+tE7if2nGuA
	 4/WhW41geJDQH7NJeqHbjYq7m+SGFCXkXmCICK5cf4cFNa6h+qpSrI+0Vz6K7zd1Y7Of3
	 zU9TxCx9+RfrmN3bd9Ex1doJTZGKFlSHf/tICuLB6yJUPcCz/EgHNKnqGY8iGdorlbi2U
	 aOW4M70ZdhtGGkdjbKta6crpQ8IWZOqhUL0aCLmXhlIYmvXu6c7SXrFqmfy135Izsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewZfWcJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED45B606A31D;
	Tue,  8 Dec 2026 15:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewZfWcJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1B61F00936;
	Tue,  8 Dec 2026 15:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743126;
	bh=vu64disdCwFhp6pCYm2T0A6AJ+DX/7IPxBlHfe8Xg88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ewZfWcJfjhAN0rPShd7VfAlx+AVXzTdgjb5oC1sY0+vIrgLBKvWNnN8GBx65RrJya
	 +xw+pcACOalwntglqP1oRvtNAp9+uv/e5CEowlN4IyiD+78T+/VTC87wXQRXp5yDqi
	 aawt0zD657NhAFefYnWJCO9udQoNmxj2z4p+dspVj27TbtqF72Mlkktp7EkrxOaWxD
	 nRlt2DuaO8KUkWl+KRfTJF/DXryAIBUEQCLZQHCYE2RDvUa5fv/dNxqyl0/sNim5n2
	 AeXw5pHkzS/8VFe17jtDC9O8sj1FlGOcZjuLYevNbXy6w7+4m6+GmPl1Y2M1D4S2yh
	 T4HuuBbNtcL1g==
Date: Tue, 8 Dec 2026 15:18:44 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: page_alloc: do not capture HIGHATOMIC pages
Message-ID: <axgfMFkcD_Hmi6lk@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-2-kas@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207182441.2810512-2-kas@kernel.org>

On Mon, Dec 07, 2026 at 10:24:36AM -0800, Kiryl Shutsemau (Meta) wrote:
> From: Qi Wu <shijing.wuqi@linux.alibaba.com>
> 
> compaction_capture() filters CMA and isolated pages but not
> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
> nr_free_highatomic watermark accounting: a plain blocking allocation
> can consume a page reserved for atomic allocations. HIGHATOMIC pages
> reach the hook through PCP drains, which re-read the pageblock type
> before calling __free_one_page().
> 
> The gap has existed since capture was introduced; commit 7e8756d7ad22
> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
> widened it by sending non-movable order-0 allocations through direct
> compaction when defrag_mode is enabled.
> 
> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
> and the allocation falls back to get_page_from_freelist(), where the
> reserve checks apply.
> 
> Found and drafted with AI assistance (Qoder). Reproduced on 7.3.7 with
> defrag_mode: order-0 GFP_KERNEL allocations in direct compaction captured
> 18 HIGHATOMIC pages, freed from a hardirq timer, in 300 seconds. None are
> captured with HIGHATOMIC refused.
> 
> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> Cc: stable@vger.kernel.org
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> [kas: replace "build-tested only" with Qi's reproduction]
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
