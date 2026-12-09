Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808347;
	b=IKW4JjaIQzDWe3yzT32o1u1nflcHJqgQnZj0KYGk3QF8SOrn/YtK4j2OVfC7s/jpsLs+
	 +3pXHbBeCrUJm8CKro6BIoMFEfvbcM571Vbd54rqJ5Dlz/A3KN6P1dUVW96Lo8Yzc43bK
	 m88A8mPU54fP7QoPr/8xLjPB6dGhqV1HihoGWFLPF9QaTkqeQSyJyEZLxAtapiiqO/r0b
	 LQ3luFzDP+YRY3G8xtjhc8CltK+moK9BisIe51jveBk2iWhbZU36Xn30JKCqnoO6lL6bP
	 SRguQozddNHnegVvnmuuKgJ8BaV2YQVToo9iUzeeFF9WOvfxiKoTE7JPaFN7MxysYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808347;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
	b=Idt6wtKo7Gmhta6QtzenPnckP/dq/o3SvzcoRDKM+mEuS+wJ/i1SSTyihUHCTlNYFD1F
	 wdnOJtawsyR1xAX7vKSXAYhmt+bfrtYZyVsLxfAQJaRl7QxG3xFpYKL2FpgMJzAHThjuW
	 IVj78V46D/o7HKxtB4xMe7b83UXL1lXuCOYPOSDFmi+e31ttfii1GMJqqtsHGhJF401g9
	 Fy2MOwnHhzlo9rwC6TQEfj2YWMXl/m0n+J0jbJK7N6CK3AD0L/3H0LGOl+IzwZij+1Ycm
	 TJBYXV4dSR2McuHDJn3Lo7NoEPAoYxCbxbHGbXKGH2nCzaLuS4eukgcM3Eo+Qbu3bMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnP0fjzW;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFE9606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnP0fjzW
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808345; v=1; x=1797413145;
 b=qnP0fjzWw5Fjg9oHVkOPN3bm/PMW+JiEosZ8lz3YPKFy7GwnqZjFRRMBLLJKkBrBWo9NZnWY
 0nG7L7AJt3A6LZ/MrvamLqBlpcx2+5VSUnZ/WF+BODv9ocCzVZSv2FL4FyGZIS5kzMDSI8UD0++
 PCk9/b1ci0bCtL5U8MBmXxi8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9a26bf6d2d43963d;
	Wed, 09 Dec 2026 09:25:21 +0000
X-Mizu-Trace-ID: 9a26bf6d2d43963d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Date: Wed, 9 Dec 2026 17:24:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B1413AE6-4B7E-4670-A565-B7366352D9B3@linux.dev>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 22:50, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. =
When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully =
covers.
>=20
> However, on ARM and PA-RISC, vma_prepare() takes =
flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, =
user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in =
hugetlb_unshare_all_pmds()
> overflow to 0.
>=20
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
>=20
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
>=20
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD =
table
> sharing is not supported.
>=20
> This has medium urgency, as unprivileged user space can stall the =
system
> for a long time on s390x.
>=20
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA =
split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing =
mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

