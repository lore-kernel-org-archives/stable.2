Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323067;
	b=quvXpYYEN8lqKKXS9WzCao3vwc6J9V8DG5ZW4Gd9ydQVHCft35LVy5MAJi8JtyJtFnXl
	 38p4ewFQHKY1ps+IJD/krdIbd5VhHSlGCRnzESApdG4n/lEvv+tbFqWJCNs8m4csXtNs4
	 kIunqmrMFCP3ks5FstsVLIqE7fBjYtNw4UbEYWvvPMDSKjf2ihRaE4J6qyPy6+Xi773sL
	 r7C6EvyVMKff+ZB4QByU7C/ShWnzCyTgN/U72jLec6vVnLCH9XuD7Dz95XmM7jpPvZ0xq
	 XaTzBOonIwmnqVr1nMEBvzjj74SPmKtR0krPp+Bw0en4QCK9X/xIhazjJ0Cxrl+IkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UDgIOdcaBkS+Nivyvn8W7a+nBHPzfWOXk+fHCYYet2g=;
	b=cpwuTylWFcHBimHv3IOh0Ik00bfHjr9c72DhblSd9n50KIayYUkpVXkEwxbwhmN7i7PX
	 AnSc7QuV2pcr8+0vc9NQiMuwSaw2q5C7uAL56JxAIfCFT3E8cAUFuu57SEpEYcA7J23Z2
	 uYQgsp+ZDDP+1Nu+rZHf5bGex4tSEVp+9d9f9ZUK7OJfcKX68bQeQwgiRMIfzNgpXN0Fm
	 BgDgJm5gMNZf+RNUg+ayOE1yC9ZbqYwwraEG1HB1nj6CVk7t+KsSIiJ9UBcNUWtHUgbiX
	 MqyhU0tAzUwEz5nuLlBZivo8HGqfj1lvZb0+R2KWjG3IjubtjoI1S4y+nNAEzZfLwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWiXcRGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1601B606A322;
	Thu,  3 Dec 2026 18:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWiXcRGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F44E1F000C1;
	Thu,  3 Dec 2026 18:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323066;
	bh=UDgIOdcaBkS+Nivyvn8W7a+nBHPzfWOXk+fHCYYet2g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mWiXcRGWyJnO1K/0K/PB/yutGIe+u0LDOfUYZsg8G59GobIlcYcazEeZ8dur5QcHt
	 UFZxoi9385/hkMxAxr3uOrlwCPOFUFHZY9V7Qsf4VFX4B3mE43GxOKwPjA/tnfXbjF
	 HU7eXX/Z8fEMRhntM5XqySu6/Oo8N+m7NYOAWYSZbXRpNEyyMSTeyOC7dzPAuofLoJ
	 0YtdrRH7Mxd41t0B3NytvTBNCL/vJCsmrOc/EpehHmxgtHj5D/7R+ZNlvZWkFgvbnN
	 fO76RwfXvDEld4Hjqm0FvzMtgjnhmTIL8XhxlPcF5Nq0P30sBYHtJbnAUpf9AITaEH
	 B1eunPZzIj5/Q==
Date: Thu, 3 Dec 2026 18:37:34 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, Zhang Peng <zippermonkey@icloud.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
Message-ID: <axG2wcIK_oMR31bR@pazuzu>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-2-994d587aec8e@kernel.org>
 <axB7IBBaEEbsMrgl@gremlin>
 <e22f00be-8914-4b42-8377-07bba44a5fd5@kernel.org>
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
In-Reply-To: <e22f00be-8914-4b42-8377-07bba44a5fd5@kernel.org>

On Wed, Dec 02, 2026 at 10:35:59PM +0100, David Hildenbrand (Arm) wrote:
> > I think the rest of it needs to be chopped up to be really reviewable, or at
> > least it's late here so :)
>
> This is not really the material you're supposed to review after a long day :) .
>
> If Kairui, Zi and others that are familiar with this code give it their
> blessing, it should be good enough as a fix.

I think in general I need to significantly cut my mm review load + focus on
vma/rmap only really, so I will leave this to you guys.

--
Cheers, Lorenzo
